-- =====================================================
-- ResolveHub
-- Migration: 001_initial_schema.sql
-- =====================================================

-- UUID generation
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Automatically update updated_at
CREATE OR REPLACE FUNCTION public.update_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;