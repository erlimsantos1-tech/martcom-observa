alter table public.execucoes add column if not exists requer_avaliacao boolean not null default false;
create or replace view public.fila_avaliacao with (security_invoker=true) as select e.id,e.execution_id,e.resposta,e.finalizado_em from public.execucoes e where e.requer_avaliacao and e.status='sucesso' and not exists(select 1 from public.avaliacoes a where a.execucao_id=e.id);
revoke all on public.fila_avaliacao from public,anon,authenticated;
grant select on public.fila_avaliacao to service_role;
create or replace function public.registrar_avaliacao(p_execution_id text,p_aprovado boolean,p_justificativa text) returns bigint language plpgsql security invoker set search_path='' as $$
declare v_id bigint; v_result bigint;
begin
if p_aprovado is null or p_justificativa is null or length(btrim(p_justificativa))=0 then raise exception 'Decisao e justificativa obrigatorias'; end if;
select id into v_id from public.execucoes where execution_id=p_execution_id and requer_avaliacao and status='sucesso' for update;
if not found then raise exception 'Execucao nao elegivel'; end if;
insert into public.avaliacoes(execucao_id,aprovado,justificativa) values(v_id,p_aprovado,btrim(p_justificativa)) returning id into v_result;
return v_result;
end $$;
revoke all on function public.registrar_avaliacao(text,boolean,text) from public,anon,authenticated,service_role;
revoke insert,update,delete on public.avaliacoes from service_role;
