create extension if not exists pgcrypto;
create table if not exists public.stories (
 id uuid primary key default gen_random_uuid(),
 name text not null, email text not null, phone text not null,
 title text not null, story text not null, follow_up text,
 consent boolean not null default false,
 status text not null default 'baru' check(status in ('baru','ditinjau','dipilih','ditolak')),
 created_at timestamptz not null default now()
);
create table if not exists public.admins(user_id uuid primary key references auth.users(id) on delete cascade, created_at timestamptz not null default now());
create table if not exists public.site_content(
 id int primary key default 1 check(id=1),
 about text not null default 'SINGGAH DULU adalah ruang untuk cerita yang ingin didengar. Setiap kisah punya makna, setiap suara layak dihargai.',
 banner_title text not null default 'Ada cerita yang hanya ingin didengar.',
 banner_text text not null default 'Singgah sebentar. Ceritakan semuanya. Kami mendengarkan.',
 next_episode text not null default 'Kisi-kisi episode berikutnya segera hadir.',
 updated_at timestamptz not null default now()
);
insert into public.site_content(id) values(1) on conflict(id) do nothing;
alter table public.stories enable row level security; alter table public.admins enable row level security; alter table public.site_content enable row level security;
create policy "public_submit_story" on public.stories for insert to anon,authenticated with check(consent=true and length(trim(name)) between 2 and 100 and length(trim(email)) between 5 and 254 and length(trim(phone)) between 6 and 30 and length(trim(title)) between 3 and 160 and length(trim(story)) between 20 and 12000);
create policy "admin_read_admins" on public.admins for select to authenticated using(user_id=auth.uid());
create policy "admin_read_stories" on public.stories for select to authenticated using(exists(select 1 from public.admins a where a.user_id=auth.uid()));
create policy "admin_update_stories" on public.stories for update to authenticated using(exists(select 1 from public.admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.admins a where a.user_id=auth.uid()));
create policy "public_read_site_content" on public.site_content for select to anon,authenticated using(true);
create policy "admin_update_site_content" on public.site_content for update to authenticated using(exists(select 1 from public.admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.admins a where a.user_id=auth.uid()));
grant usage on schema public to anon,authenticated; grant insert on public.stories to anon,authenticated; grant select,update on public.stories to authenticated; grant select on public.site_content to anon,authenticated; grant update on public.site_content to authenticated; grant select on public.admins to authenticated;
-- Setelah membuat akun admin di Authentication > Users, jalankan:
-- insert into public.admins(user_id) values ('UUID-USER-ADMIN');