create table if not exists support_requests (
  id bigserial primary key,
  protocol text not null unique,
  requester_name text,
  requester_phone text,
  channel text not null default 'whatsapp',
  subject text,
  message text,
  status text not null default 'open',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists document_requests (
  id bigserial primary key,
  protocol text not null unique,
  requester_name text not null,
  requester_phone text,
  document_type text not null,
  notes text,
  status text not null default 'received',
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

create table if not exists automation_logs (
  id bigserial primary key,
  workflow_name text not null,
  execution_id text,
  status text not null,
  message text,
  created_at timestamptz not null default now()
);

create table if not exists webhook_events (
  id bigserial primary key,
  source text not null,
  event_type text,
  external_id text,
  payload jsonb,
  received_at timestamptz not null default now()
);

create index if not exists idx_support_requests_status
  on support_requests (status);

create index if not exists idx_document_requests_status
  on document_requests (status);

create index if not exists idx_webhook_events_source_received_at
  on webhook_events (source, received_at desc);
