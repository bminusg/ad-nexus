alter type "public"."targets" rename to "targets__old_version_to_be_dropped";

create type "public"."targets" as enum ('bb', 'sitebarLeft', 'mrec', 'sb', 'hpa', 'bboost', 'sitebar', 'hia', 'sitebar-left');

create table "public"."templates" (
    "id" uuid not null default gen_random_uuid(),
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "string" text,
    "schema" json
);


alter table "public"."templates" enable row level security;

alter table "public"."assets" alter column target type "public"."targets" using target::text::"public"."targets";

drop type "public"."targets__old_version_to_be_dropped";

CREATE UNIQUE INDEX templates_pkey ON public.templates USING btree (id);

alter table "public"."templates" add constraint "templates_pkey" PRIMARY KEY using index "templates_pkey";

grant delete on table "public"."templates" to "anon";

grant insert on table "public"."templates" to "anon";

grant references on table "public"."templates" to "anon";

grant select on table "public"."templates" to "anon";

grant trigger on table "public"."templates" to "anon";

grant truncate on table "public"."templates" to "anon";

grant update on table "public"."templates" to "anon";

grant delete on table "public"."templates" to "authenticated";

grant insert on table "public"."templates" to "authenticated";

grant references on table "public"."templates" to "authenticated";

grant select on table "public"."templates" to "authenticated";

grant trigger on table "public"."templates" to "authenticated";

grant truncate on table "public"."templates" to "authenticated";

grant update on table "public"."templates" to "authenticated";

grant delete on table "public"."templates" to "service_role";

grant insert on table "public"."templates" to "service_role";

grant references on table "public"."templates" to "service_role";

grant select on table "public"."templates" to "service_role";

grant trigger on table "public"."templates" to "service_role";

grant truncate on table "public"."templates" to "service_role";

grant update on table "public"."templates" to "service_role";

create policy "Enable agency-scoped read access for authenticated"
on "public"."assets"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = assets.agency_id)))));



