revoke delete on table "public"."join_templates_formats" from "anon";

revoke insert on table "public"."join_templates_formats" from "anon";

revoke references on table "public"."join_templates_formats" from "anon";

revoke select on table "public"."join_templates_formats" from "anon";

revoke trigger on table "public"."join_templates_formats" from "anon";

revoke truncate on table "public"."join_templates_formats" from "anon";

revoke update on table "public"."join_templates_formats" from "anon";

revoke delete on table "public"."join_templates_formats" from "authenticated";

revoke insert on table "public"."join_templates_formats" from "authenticated";

revoke references on table "public"."join_templates_formats" from "authenticated";

revoke select on table "public"."join_templates_formats" from "authenticated";

revoke trigger on table "public"."join_templates_formats" from "authenticated";

revoke truncate on table "public"."join_templates_formats" from "authenticated";

revoke update on table "public"."join_templates_formats" from "authenticated";

revoke delete on table "public"."join_templates_formats" from "service_role";

revoke insert on table "public"."join_templates_formats" from "service_role";

revoke references on table "public"."join_templates_formats" from "service_role";

revoke select on table "public"."join_templates_formats" from "service_role";

revoke trigger on table "public"."join_templates_formats" from "service_role";

revoke truncate on table "public"."join_templates_formats" from "service_role";

revoke update on table "public"."join_templates_formats" from "service_role";

alter table "public"."join_templates_formats" drop constraint "join_template_format_format_id_fkey";

alter table "public"."join_templates_formats" drop constraint "join_template_format_template_id_fkey";

alter table "public"."join_templates_formats" drop constraint "join_template_format_pkey";

drop index if exists "public"."join_template_format_pkey";

drop table "public"."join_templates_formats";


