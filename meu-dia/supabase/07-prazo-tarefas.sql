-- Meu Dia: prazo das tarefas. 'dia' = do dia (usa a coluna dia); 'semana' e 'mes' = listas próprias,
-- não viram atrasadas todo dia. Em 'semana'/'mes', a coluna dia guarda quando a tarefa foi colocada.
alter table tarefas add column if not exists periodo text not null default 'dia';
alter table tarefas drop constraint if exists tarefas_periodo_check;
alter table tarefas add constraint tarefas_periodo_check check (periodo in ('dia', 'semana', 'mes'));
