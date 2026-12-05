-- 부계정 전용 테이블. 기존 public.profile은 읽거나 수정하지 않습니다.
begin;
create table if not exists public.profile_alt (
  id integer primary key check (id = 1),
  content jsonb not null default '{}'::jsonb
);
alter table public.profile_alt enable row level security;
revoke all on table public.profile_alt from anon, authenticated;
grant select on table public.profile_alt to anon, authenticated;
grant update (content) on table public.profile_alt to authenticated;
drop policy if exists "alt_public_read" on public.profile_alt;
create policy "alt_public_read" on public.profile_alt for select to anon, authenticated using (id = 1);
drop policy if exists "alt_owner_update" on public.profile_alt;
create policy "alt_owner_update" on public.profile_alt for update to authenticated using (id = 1 and auth.uid() = 'f2309f85-1a09-48b3-ae5a-9e15f3030aba'::uuid) with check (id = 1 and auth.uid() = 'f2309f85-1a09-48b3-ae5a-9e15f3030aba'::uuid);
insert into public.profile_alt (id, content) values (1, '{"nickname":"","bio":"","image":"","info":"","etc":""}'::jsonb) on conflict (id) do nothing;
commit;
