-- Meu Dia: palavras proféticas recebidas.
create table if not exists palavras (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users on delete cascade,
  quem text not null,
  data date not null,
  texto text not null,
  para text,
  local text,
  referencias text,
  status text not null default 'aguardando' check (status in ('aguardando', 'cumprindo', 'cumprida')),
  cumprimento text,
  criado_em timestamptz not null default now()
);
create index if not exists palavras_data on palavras (user_id, data desc);

drop trigger if exists dono on palavras;
create trigger dono before insert on palavras for each row execute function preencher_dono();
alter table palavras enable row level security;
drop policy if exists dono_palavras on palavras;
create policy dono_palavras on palavras for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
