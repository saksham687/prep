create table if not exists public.topic_progress (
 user_id uuid not null references auth.users(id) on delete cascade,
 topic_id text not null,
 completed boolean not null default false,
 updated_at timestamptz not null default now(),
 primary key(user_id,topic_id)
);
alter table public.topic_progress enable row level security;
create policy "read own progress" on public.topic_progress for select to authenticated using (auth.uid()=user_id);
create policy "insert own progress" on public.topic_progress for insert to authenticated with check (auth.uid()=user_id);
create policy "update own progress" on public.topic_progress for update to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "delete own progress" on public.topic_progress for delete to authenticated using (auth.uid()=user_id);
