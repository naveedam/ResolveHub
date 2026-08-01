-- =====================================================
-- ResolveHub
-- Migration: 004_case_parties.sql
-- =====================================================

CREATE TABLE public.case_parties (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    party_id UUID NOT NULL,

    role TEXT NOT NULL
        CHECK (role IN (
            'Borrower',
            'Co-Borrower',
            'Guarantor',
            'Lender',
            'Plaintiff',
            'Defendant',
            'Resolution Professional',
            'Petitioner',
            'Respondent',
            'Other'
        )),

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_case_parties_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_case_parties_party
        FOREIGN KEY (party_id)
        REFERENCES public.parties(id)
        ON DELETE CASCADE,

    CONSTRAINT uq_case_party_role
        UNIQUE (case_id, party_id, role)

);

CREATE INDEX idx_case_parties_case
ON public.case_parties(case_id);

CREATE INDEX idx_case_parties_party
ON public.case_parties(party_id);

CREATE INDEX idx_case_parties_role
ON public.case_parties(role);