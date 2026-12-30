-- TheSummit — Supabase PostgreSQL Schema & Row Level Security
CREATE TABLE IF NOT EXISTS public.trek_plans (
  id text PRIMARY KEY,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  trek_id text NOT NULL,
  trek_name text NOT NULL,
  completed boolean DEFAULT false,
  completed_at timestamptz,
  plan_data jsonb NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE public.trek_plans ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own plans"
  ON public.trek_plans
  FOR ALL
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);
