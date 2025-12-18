alter table "public"."creatives" drop column "device";

alter table "public"."creatives" add column "devices" device[] default ARRAY[]::device[];

alter table "public"."formats" add column "devices" device[] default ARRAY[]::device[];


