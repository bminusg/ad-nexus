drop policy "Enable read access for public" on "public"."brands";

alter table "public"."campaigns" add column "industry_id" uuid;

alter table "public"."campaigns" add constraint "campaigns_industry_id_fkey" FOREIGN KEY (industry_id) REFERENCES industries(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."campaigns" validate constraint "campaigns_industry_id_fkey";

create policy "Enable read access for public"
on "public"."industries"
as permissive
for select
to authenticated
using ((is_public = true));


create policy "Enable read access for public"
on "public"."brands"
as permissive
for select
to authenticated
using ((is_public = true));



