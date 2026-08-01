-- =====================================================
-- ResolveHub
-- Migration: 009_interventions.sql
-- =====================================================

CREATE TABLE public.interventions (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    intervention_type TEXT NOT NULL,

    provider TEXT,

    status TEXT NOT NULL DEFAULT 'Planned',

    amount NUMERIC(18,2),

    intervention_date DATE,

    notes TEXT,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_interventions_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE

);

CREATE INDEX idx_interventions_case
ON public.interventions(case_id);

CREATE INDEX idx_interventions_type
ON public.interventions(intervention_type);

CREATE INDEX idx_interventions_status
ON public.interventions(status);

CREATE TRIGGER trg_interventions_updated_at
BEFORE UPDATE
ON public.interventions
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();