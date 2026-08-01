-- =====================================================
-- ResolveHub
-- Cases
-- =====================================================

CREATE TABLE public.cases (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_reference TEXT,

    title TEXT NOT NULL,

    case_type TEXT NOT NULL,

    status TEXT NOT NULL DEFAULT 'Open',

    court_name TEXT,

    filing_date DATE,

    next_hearing_date DATE,

    estimated_liability NUMERIC(18,2),

    summary TEXT,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ

);

CREATE INDEX idx_cases_case_type
ON public.cases(case_type);

CREATE INDEX idx_cases_status
ON public.cases(status);

CREATE INDEX idx_cases_next_hearing
ON public.cases(next_hearing_date);

CREATE TRIGGER trg_cases_updated_at

BEFORE UPDATE

ON public.cases

FOR EACH ROW

EXECUTE FUNCTION public.update_updated_at();