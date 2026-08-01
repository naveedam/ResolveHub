# ResolveHub AI Development Instructions

## Project Philosophy

ResolveHub is a Financial Distress Intelligence Platform.

The PostgreSQL database already exists.

The database schema is managed through SQL migrations under `/supabase/migrations`.

The database is the source of truth.

---

## Never do these things

Do NOT create SQL.

Do NOT generate migrations.

Do NOT modify database tables.

Do NOT rename columns.

Do NOT add columns.

Do NOT remove columns.

Do NOT generate RLS policies.

Do NOT create Supabase Storage buckets.

Do NOT create Edge Functions.

Do NOT redesign the backend.

Assume the backend already exists.

---

## Primary Responsibility

Generate frontend code only.

Use:

- React
- TypeScript
- TailwindCSS
- shadcn/ui

Follow existing project conventions.

---

## Backend

If backend functionality is needed:

- Use the existing Supabase client.
- Query existing tables.
- Never change the schema.

---

## Quality Requirements

Every change must successfully pass:

npm install

npm run typecheck

npm run build

before it is considered complete.

---

## Architecture

GitHub is the source of truth.

Supabase owns the database.

The backend is developed manually.

AI assists only with frontend implementation unless explicitly instructed otherwise.