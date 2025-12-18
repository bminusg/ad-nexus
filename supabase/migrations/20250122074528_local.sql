alter table "public"."feeds" drop constraint "feeds_template_id_fkey";

alter table "public"."assets" add column "template_id" uuid;

alter table "public"."feeds" drop column "template_id";

alter table "public"."assets" add constraint "assets_template_id_fkey" FOREIGN KEY (template_id) REFERENCES templates(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."assets" validate constraint "assets_template_id_fkey";


