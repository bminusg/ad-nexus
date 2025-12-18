create type "public"."device" as enum ('desktop', 'tablet', 'phone');

alter table "public"."assets" drop constraint "assets_creative_id_fkey";

alter table "public"."assets" drop column "creative_id";

alter table "public"."assets" drop column "redirect_url";

alter table "public"."assets" add column "redirect" text;

alter table "public"."assets" add column "size_id" uuid;

alter table "public"."assets" add column "slug" character varying not null;

alter table "public"."assets" add column "target" targets not null;

alter table "public"."assets" alter column "version" drop default;

alter table "public"."assets" alter column "version" set data type smallint using "version"::smallint;

alter table "public"."creatives" add column "asset_id" uuid;

alter table "public"."creatives" add column "device" device default 'desktop'::device;

CREATE UNIQUE INDEX assets_slug_key ON public.assets USING btree (slug);

alter table "public"."assets" add constraint "assets_size_id_fkey" FOREIGN KEY (size_id) REFERENCES sizes(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."assets" validate constraint "assets_size_id_fkey";

alter table "public"."assets" add constraint "assets_slug_check" CHECK ((length((slug)::text) < 256)) not valid;

alter table "public"."assets" validate constraint "assets_slug_check";

alter table "public"."assets" add constraint "assets_slug_key" UNIQUE using index "assets_slug_key";

alter table "public"."creatives" add constraint "creatives_asset_id_fkey" FOREIGN KEY (asset_id) REFERENCES assets(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."creatives" validate constraint "creatives_asset_id_fkey";


