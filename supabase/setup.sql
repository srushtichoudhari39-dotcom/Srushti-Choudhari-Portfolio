-- Execute in Supabase SQL Editor
create table if not exists public.admins(user_id uuid primary key references auth.users(id) on delete cascade);
create or replace function public.is_portfolio_admin() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from public.admins where user_id=auth.uid()); $$;
revoke all on function public.is_portfolio_admin() from public; grant execute on function public.is_portfolio_admin() to anon,authenticated;
create table if not exists public.profile(id int primary key check(id=1),full_name text not null default 'Srushti Choudhari',headline text,bio text,about text,avatar_url text);
insert into public.profile(id) values(1) on conflict(id) do nothing;
create table if not exists public.projects(id uuid primary key default gen_random_uuid(),title text not null,category text,description text,technologies text[] default '{}',github_url text,live_url text,image_url text,featured boolean default false,created_at timestamptz default now());
create table if not exists public.certificates(id uuid primary key default gen_random_uuid(),title text not null,issuer text,issue_date text,credential_url text,file_url text,created_at timestamptz default now());
create table if not exists public.skills(id uuid primary key default gen_random_uuid(),name text not null,category text default 'Other');
create table if not exists public.education(id uuid primary key default gen_random_uuid(),degree text not null,institution text,start_year int,end_year int,status text);
create table if not exists public.site_links(id int primary key check(id=1),email text,github text,linkedin text,other text,resume_url text);
insert into public.site_links(id) values(1) on conflict(id) do nothing;
alter table public.admins enable row level security;
do $$ declare t text; begin foreach t in array array['profile','projects','certificates','skills','education','site_links'] loop execute format('alter table public.%I enable row level security',t); end loop; end $$;
create policy "public read profile" on public.profile for select using(true); create policy "admin edit profile" on public.profile for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "public read projects" on public.projects for select using(true); create policy "admin edit projects" on public.projects for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "public read certificates" on public.certificates for select using(true); create policy "admin edit certificates" on public.certificates for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "public read skills" on public.skills for select using(true); create policy "admin edit skills" on public.skills for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "public read education" on public.education for select using(true); create policy "admin edit education" on public.education for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "public read site links" on public.site_links for select using(true); create policy "admin edit site links" on public.site_links for all to authenticated using(public.is_portfolio_admin()) with check(public.is_portfolio_admin());
create policy "admin reads own row" on public.admins for select to authenticated using(user_id=auth.uid());
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('portfolio-media','portfolio-media',true,10485760,array['image/jpeg','image/png','image/webp','application/pdf']) on conflict(id) do update set public=true,file_size_limit=10485760,allowed_mime_types=array['image/jpeg','image/png','image/webp','application/pdf'];
create policy "public reads media" on storage.objects for select using(bucket_id='portfolio-media');
create policy "admin uploads media" on storage.objects for insert to authenticated with check(bucket_id='portfolio-media' and public.is_portfolio_admin());
create policy "admin updates media" on storage.objects for update to authenticated using(bucket_id='portfolio-media' and public.is_portfolio_admin()) with check(bucket_id='portfolio-media' and public.is_portfolio_admin());
create policy "admin deletes media" on storage.objects for delete to authenticated using(bucket_id='portfolio-media' and public.is_portfolio_admin());
-- After first Google login, copy your UUID from Authentication > Users, then:
-- insert into public.admins(user_id) values('YOUR-GOOGLE-USER-UUID');
