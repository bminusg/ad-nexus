alter table "public"."creatives" drop constraint "creatives_asset_id_fkey";

alter table "public"."assets" add column "creative_id" uuid;

alter table "public"."assets" alter column "version" set default '1'::smallint;

alter table "public"."assets" alter column "version" set not null;

alter table "public"."creatives" drop column "asset_id";

alter table "public"."assets" add constraint "assets_creative_id_fkey" FOREIGN KEY (creative_id) REFERENCES creatives(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."assets" validate constraint "assets_creative_id_fkey";


