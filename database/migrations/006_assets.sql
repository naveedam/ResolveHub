-- =====================================================
-- ResolveHub
-- Migration: 006_assets.sql
-- =====================================================

CREATE TABLE public.assets (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    case_id UUID NOT NULL,

    asset_type TEXT NOT NULL
        CHECK (asset_type IN (
            'Gold',
            'House',
            'Apartment',
            'Land',
            'Vehicle',
            'Machinery',
            'Inventory',
            'Business',
            'Other'
        )),

    description TEXT,

    estimated_value NUMERIC(18,2),

    currency_code CHAR(3) DEFAULT 'INR',

    pledged BOOLEAN DEFAULT TRUE,

    auction_date DATE,

    auction_status TEXT,

    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    deleted_at TIMESTAMPTZ,

    CONSTRAINT fk_assets_case
        FOREIGN KEY (case_id)
        REFERENCES public.cases(id)
        ON DELETE CASCADE

);

CREATE INDEX idx_assets_case
ON public.assets(case_id);

CREATE INDEX idx_assets_type
ON public.assets(asset_type);

CREATE INDEX idx_assets_auction_date
ON public.assets(auction_date);

CREATE TRIGGER trg_assets_updated_at
BEFORE UPDATE
ON public.assets
FOR EACH ROW
EXECUTE FUNCTION public.update_updated_at();