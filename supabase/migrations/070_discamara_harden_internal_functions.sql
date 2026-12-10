-- Discâmara: restrict internal trigger RPCs and pin search_path for pure helpers.
alter function public.update_ai_knowledge_documents_updated_at() set search_path = pg_catalog;
alter function public._bcast_cols_for_status(text) set search_path = pg_catalog;
alter function public.update_updated_at_column() set search_path = pg_catalog;
alter function public.update_ai_configs_updated_at() set search_path = pg_catalog;
revoke execute on function public.broadcast_recipient_aggregate_trigger(), public.handle_new_user(), public.notify_conversation_assigned() from public, anon, authenticated;
