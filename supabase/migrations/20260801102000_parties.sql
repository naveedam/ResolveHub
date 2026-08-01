-- =====================================================
-- ResolveHub
-- Migration: 003_parties.sql
-- =====================================================

CREATE TABLE public.parties (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    party_type TEXT NOT NULL
        CHECK (party_type IN (
            'Individual',
            'Company',
            'Bank',
            'NBFC',
            'Government',
            'Trust',
            'NGO',
            'Charity',
            'Court',
            'Other'
        )),

    full_name TEXT NOT NULL,

    registration_number TEXT,

    pan TEXT,

    gstin TEXT,

    email TEXT,

    phone TEXT,

    address_line_1 TEXT,

    address_line_2 TEXT,

    city TEXT,

    district TEXT,

    state TEXT,

    pincode TEXT,

    country TEXT DEFAULT 'India',

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ

);

CREATE INDEX idx_parties_name
ON public.parties(full_name);

CREATE INDEX idx_parties_party_type
ON public.parties(party_type);

CREATE INDEX idx_parties_pan
ON public.parties(pan);

CREATE INDEX idx_parties_gstin
ON public.parties(gstin);

CREATE TRIGGER trg_parties_updated_at
BEFORE UPDATE
ON public.parties
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();