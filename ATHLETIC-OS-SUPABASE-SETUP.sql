-- ATHLETIC OS cloud-sync migration
-- Run once in Supabase SQL Editor AFTER the original two-table setup.
-- Safe to re-run; adds a stable local session key for idempotent sync.

ALTER TABLE public.workout_sessions
ADD COLUMN IF NOT EXISTS local_key TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS workout_sessions_user_local_key_uidx
ON public.workout_sessions (user_id, local_key);

-- Verify
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'workout_sessions'
  AND column_name = 'local_key';
