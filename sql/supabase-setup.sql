-- Base vectorial para el RAG de Knowmad (Supabase + pgvector)
-- Ejecutar en Supabase: SQL Editor > New query > pegar > Run

create extension if not exists vector;

create table if not exists documents (
  id bigserial primary key,
  content text,
  metadata jsonb,
  embedding vector(1536)
);

create or replace function match_documents (
  query_embedding vector(1536),
  match_count int default null,
  filter jsonb default '{}'
) returns table (
  id bigint,
  content text,
  metadata jsonb,
  similarity float
)
language plpgsql
as $$
#variable_conflict use_column
begin
  return query
  select
    id,
    content,
    metadata,
    1 - (documents.embedding <=> query_embedding) as similarity
  from documents
  where metadata @> filter
  order by documents.embedding <=> query_embedding
  limit match_count;
end;
$$;

-- Índice para acelerar la búsqueda cuando la base crezca
create index if not exists documents_embedding_idx
  on documents using hnsw (embedding vector_cosine_ops);

-- Para reindexar la base de conocimiento desde cero:
-- truncate table documents;
