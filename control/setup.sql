-- Run once in a new Supabase project. No public membership access.
create table public.lte_members(id uuid primary key references auth.users(id) on delete cascade,name text not null,role text not null check(role in ('Probezeit','Member','Team','Co-Admin','Admin','Co-Owner','Owner')));
create table public.lte_audit(id bigint generated always as identity primary key, actor uuid not null,target uuid not null,old_role text not null,new_role text not null,created_at timestamptz not null default now());
alter table public.lte_members enable row level security;
alter table public.lte_audit enable row level security;
revoke all on public.lte_members,public.lte_audit from anon,authenticated;
grant select on public.lte_members to authenticated;
create function public.lte_is_member() returns boolean language sql stable security definer set search_path='' as $$select exists(select 1 from public.lte_members where id=auth.uid())$$;
revoke all on function public.lte_is_member() from public;
grant execute on function public.lte_is_member() to authenticated;
create policy member_read on public.lte_members for select to authenticated using(public.lte_is_member());
create function public.change_member_role(target uuid,new_role text) returns void language plpgsql security definer set search_path='' as $$
declare roles text[]:=array['Probezeit','Member','Team','Co-Admin','Admin','Co-Owner','Owner']; actor_role text; previous text;
begin
lock table public.lte_members in share row exclusive mode;
select role into actor_role from public.lte_members where id=auth.uid();
select role into previous from public.lte_members where id=target;
if actor_role is null or previous is null or new_role is null or array_position(roles,new_role) is null or target=auth.uid() or array_position(roles,actor_role)<4 or array_position(roles,previous)>=array_position(roles,actor_role) or array_position(roles,new_role)>=array_position(roles,actor_role) then raise exception 'Keine Berechtigung'; end if;
update public.lte_members set role=new_role where id=target;
insert into public.lte_audit(actor,target,old_role,new_role) values(auth.uid(),target,previous,new_role);
end $$;
revoke all on function public.change_member_role(uuid,text) from public;
grant execute on function public.change_member_role(uuid,text) to authenticated;
-- Bootstrap owner manually using verified auth.users UUID:
-- insert into public.lte_members(id,name,role) values ('VERIFIED_UUID','WuchiTV','Owner');
