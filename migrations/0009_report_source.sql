alter table soup_reports add column if not exists source text not null default '';
alter table soup_reports add column if not exists source_ip text not null default '';
