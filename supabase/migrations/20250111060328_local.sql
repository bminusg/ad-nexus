alter table "public"."assets" add column "agency_id" uuid;

alter table "public"."assets" add constraint "assets_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."assets" validate constraint "assets_agency_id_fkey";


