-- =====================================================
-- ResolveHub
-- Migration: 008_events.sql
-- =====================================================

CREATE TABLE public.events (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    event_type TEXT NOT NULL,

    event_date TIMESTAMPTZ NOT NULL,

    title TEXT NOT NULL,

    description TEXT,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_events_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE

);

CREATE INDEX idx_events_case
ON public.events(case_id);

CREATE INDEX idx_events_date
ON public.events(event_date);

CREATE INDEX idx_events_type
ON public.events(event_type);

CREATE TRIGGER trg_events_updated_at
BEFORE UPDATE
ON public.events
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();