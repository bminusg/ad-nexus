create table "public"."feeds" (
    "id" uuid not null default gen_random_uuid(),
    "title" text,
    "description" text,
    "data" json not null default '[]'::json,
    "version" smallint not null default '1'::smallint,
    "template_id" uuid,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "agency_id" uuid
);


alter table "public"."feeds" enable row level security;

alter table "public"."assets" add column "feed_id" uuid;

alter table "public"."templates" drop column "string";

alter table "public"."templates" add column "agency_id" uuid;

alter table "public"."templates" add column "handlebars" text;

CREATE UNIQUE INDEX feeds_pkey ON public.feeds USING btree (id);

alter table "public"."feeds" add constraint "feeds_pkey" PRIMARY KEY using index "feeds_pkey";

alter table "public"."assets" add constraint "assets_feed_id_fkey" FOREIGN KEY (feed_id) REFERENCES feeds(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."assets" validate constraint "assets_feed_id_fkey";

alter table "public"."feeds" add constraint "feeds_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."feeds" validate constraint "feeds_agency_id_fkey";

alter table "public"."feeds" add constraint "feeds_template_id_fkey" FOREIGN KEY (template_id) REFERENCES templates(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."feeds" validate constraint "feeds_template_id_fkey";

alter table "public"."templates" add constraint "templates_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."templates" validate constraint "templates_agency_id_fkey";

grant delete on table "public"."feeds" to "anon";

grant insert on table "public"."feeds" to "anon";

grant references on table "public"."feeds" to "anon";

grant select on table "public"."feeds" to "anon";

grant trigger on table "public"."feeds" to "anon";

grant truncate on table "public"."feeds" to "anon";

grant update on table "public"."feeds" to "anon";

grant delete on table "public"."feeds" to "authenticated";

grant insert on table "public"."feeds" to "authenticated";

grant references on table "public"."feeds" to "authenticated";

grant select on table "public"."feeds" to "authenticated";

grant trigger on table "public"."feeds" to "authenticated";

grant truncate on table "public"."feeds" to "authenticated";

grant update on table "public"."feeds" to "authenticated";

grant delete on table "public"."feeds" to "service_role";

grant insert on table "public"."feeds" to "service_role";

grant references on table "public"."feeds" to "service_role";

grant select on table "public"."feeds" to "service_role";

grant trigger on table "public"."feeds" to "service_role";

grant truncate on table "public"."feeds" to "service_role";

grant update on table "public"."feeds" to "service_role";

create policy "Enable agency scoped read access"
on "public"."feeds"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = feeds.agency_id)))));


create policy "Enable agency scoped read access"
on "public"."templates"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = templates.agency_id)))));



