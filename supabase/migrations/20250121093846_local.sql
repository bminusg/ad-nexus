create table "public"."join_templates_formats" (
    "id" uuid not null default gen_random_uuid(),
    "template_id" uuid,
    "format_id" uuid
);


alter table "public"."join_templates_formats" enable row level security;

CREATE UNIQUE INDEX join_template_format_pkey ON public.join_templates_formats USING btree (id);

alter table "public"."join_templates_formats" add constraint "join_template_format_pkey" PRIMARY KEY using index "join_template_format_pkey";

alter table "public"."join_templates_formats" add constraint "join_template_format_format_id_fkey" FOREIGN KEY (format_id) REFERENCES formats(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."join_templates_formats" validate constraint "join_template_format_format_id_fkey";

alter table "public"."join_templates_formats" add constraint "join_template_format_template_id_fkey" FOREIGN KEY (template_id) REFERENCES templates(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."join_templates_formats" validate constraint "join_template_format_template_id_fkey";

grant delete on table "public"."join_templates_formats" to "anon";

grant insert on table "public"."join_templates_formats" to "anon";

grant references on table "public"."join_templates_formats" to "anon";

grant select on table "public"."join_templates_formats" to "anon";

grant trigger on table "public"."join_templates_formats" to "anon";

grant truncate on table "public"."join_templates_formats" to "anon";

grant update on table "public"."join_templates_formats" to "anon";

grant delete on table "public"."join_templates_formats" to "authenticated";

grant insert on table "public"."join_templates_formats" to "authenticated";

grant references on table "public"."join_templates_formats" to "authenticated";

grant select on table "public"."join_templates_formats" to "authenticated";

grant trigger on table "public"."join_templates_formats" to "authenticated";

grant truncate on table "public"."join_templates_formats" to "authenticated";

grant update on table "public"."join_templates_formats" to "authenticated";

grant delete on table "public"."join_templates_formats" to "service_role";

grant insert on table "public"."join_templates_formats" to "service_role";

grant references on table "public"."join_templates_formats" to "service_role";

grant select on table "public"."join_templates_formats" to "service_role";

grant trigger on table "public"."join_templates_formats" to "service_role";

grant truncate on table "public"."join_templates_formats" to "service_role";

grant update on table "public"."join_templates_formats" to "service_role";


