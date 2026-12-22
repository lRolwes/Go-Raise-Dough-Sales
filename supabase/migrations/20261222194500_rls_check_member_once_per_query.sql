-- Same access rule as before (active team members only), but wrapped in a subselect so Postgres
-- checks it once per query instead of once per row. With 100k orgs the per-row check hit the 8s timeout.
alter policy team_read    on public.team_members using ((select public.is_team_member()));
alter policy orgs_all     on public.orgs        using ((select public.is_team_member())) with check ((select public.is_team_member()));
alter policy contacts_all on public.contacts    using ((select public.is_team_member())) with check ((select public.is_team_member()));
alter policy acts_all     on public.activities  using ((select public.is_team_member())) with check ((select public.is_team_member()));
alter policy fups_all     on public.follow_ups  using ((select public.is_team_member())) with check ((select public.is_team_member()));
alter policy links_all    on public.org_links   using ((select public.is_team_member())) with check ((select public.is_team_member()));
alter policy drafts_all   on public.drafts      using ((select public.is_team_member())) with check ((select public.is_team_member()));
