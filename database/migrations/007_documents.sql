-- =====================================================
-- ResolveHub
-- Migration: 007_documents.sql
-- =====================================================

CREATE TABLE public.documents (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    document_type TEXT NOT NULL,

    document_name TEXT NOT NULL,

    storage_path TEXT,

    file_size BIGINT,

    mime_type TEXT,

    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    processed BOOLEAN NOT NULL DEFAULT FALSE,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_documents_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE

);

CREATE INDEX idx_documents_case
ON public.documents(case_id);

CREATE INDEX idx_documents_type
ON public.documents(document_type);

CREATE TRIGGER trg_documents_updated_at
BEFORE UPDATE
ON public.documents
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();