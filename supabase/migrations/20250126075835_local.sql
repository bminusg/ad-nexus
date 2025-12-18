alter table "public"."logs" drop column "entity_id";

alter table "public"."logs" add column "campaign_id" uuid;

alter table "public"."logs" add column "creative_id" uuid;

alter table "public"."logs" add constraint "logs_campaign_id_fkey" FOREIGN KEY (campaign_id) REFERENCES campaigns(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."logs" validate constraint "logs_campaign_id_fkey";

alter table "public"."logs" add constraint "logs_creative_id_fkey" FOREIGN KEY (creative_id) REFERENCES creatives(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."logs" validate constraint "logs_creative_id_fkey";

create policy "Enable agency-scoped read access for authenticated"
on "public"."logs"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = logs.agency_id)))));



