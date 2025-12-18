alter table "public"."assets" add column "label" character varying;

alter table "public"."creatives" add column "assignee_id" uuid;

alter table "public"."assets" add constraint "assets_label_check" CHECK ((length((label)::text) < 256)) not valid;

alter table "public"."assets" validate constraint "assets_label_check";

alter table "public"."creatives" add constraint "creatives_assignee_id_fkey" FOREIGN KEY (assignee_id) REFERENCES profiles(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."creatives" validate constraint "creatives_assignee_id_fkey";


