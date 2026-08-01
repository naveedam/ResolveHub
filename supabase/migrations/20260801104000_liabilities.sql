-- =====================================================
-- ResolveHub
-- Migration: 005_liabilities.sql
-- =====================================================

CREATE TABLE public.liabilities (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    lender_id UUID,

    loan_type TEXT NOT NULL
        CHECK (loan_type IN (
            'Home Loan',
            'Gold Loan',
            'Personal Loan',
            'Business Loan',
            'Education Loan',
            'Vehicle Loan',
            'Credit Card',
            'Agriculture Loan',
            'Trade Credit',
            'Other'
        )),

    account_number TEXT,

    principal_amount NUMERIC(18,2),

    interest_amount NUMERIC(18,2),

    penalty_amount NUMERIC(18,2),

    outstanding_amount NUMERIC(18,2),

    currency_code CHAR(3) DEFAULT 'INR',

    secured BOOLEAN DEFAULT FALSE,

    remarks TEXT,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_liabilities_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_liabilities_lender
        FOREIGN KEY (lender_id)
        REFERENCES public.parties(id)
        ON DELETE SET NULL

);

CREATE INDEX idx_liabilities_case
ON public.liabilities(case_id);

CREATE INDEX idx_liabilities_lender
ON public.liabilities(lender_id);

CREATE INDEX idx_liabilities_type
ON public.liabilities(loan_type);

CREATE TRIGGER trg_liabilities_updated_at
BEFORE UPDATE
ON public.liabilities
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();