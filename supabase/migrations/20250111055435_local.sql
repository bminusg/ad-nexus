alter table "public"."assets" drop constraint "assets_size_id_fkey";

alter table "public"."assets" drop column "size_id";

alter table "public"."assets" add column "format_id" uuid;

alter table "public"."assets" add constraint "assets_format_id_fkey" FOREIGN KEY (format_id) REFERENCES formats(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."assets" validate constraint "assets_format_id_fkey";


