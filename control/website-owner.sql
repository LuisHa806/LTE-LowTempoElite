-- Run after setup.sql. Bootstrap exactly one verified Hantox auth UUID in SQL editor.
create table public.lte_website_owner(singleton boolean primary key default true check(singleton), user_id uuid not null unique references auth.users(id));
alter table public.lte_website_owner enable row level security;
revoke all on public.lte_website_owner from anon,authenticated;
create function public.lte_is_website_owner() returns boolean language sql stable security definer set search_path='' as $$select exists(select 1 from public.lte_website_owner where user_id=auth.uid())$$;
revoke all on function public.lte_is_website_owner() from public;
grant execute on function public.lte_is_website_owner() to authenticated;
-- Disable the old guild-rank-based role editing endpoint.
revoke execute on function public.change_member_role(uuid,text) from authenticated,anon,public;
create table public.lte_roster(id bigint generated always as identity primary key,name text not null check(char_length(trim(name)) between 1 and 32),role text not null check(role in ('Probezeit','Member','Team','Co-Admin','Admin','Co-Owner','Owner')));
create unique index lte_roster_name_unique on public.lte_roster(lower(name));
alter table public.lte_roster enable row level security;
revoke all on public.lte_roster from anon,authenticated;
grant select on public.lte_roster to anon,authenticated;
grant insert,update,delete on public.lte_roster to authenticated;
create policy roster_read on public.lte_roster for select using(true);
create policy roster_owner_write on public.lte_roster for all to authenticated using(public.lte_is_website_owner()) with check(public.lte_is_website_owner());
-- After verifying Hantox's Discord identity:
-- insert into public.lte_website_owner(user_id) values ('VERIFIED_HANTOX_UUID');
-- Seed the full existing public roster before connecting the public website.
