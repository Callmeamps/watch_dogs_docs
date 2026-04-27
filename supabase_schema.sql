-- Docs coverage tracking
CREATE TABLE doc_coverage (
  id TEXT PRIMARY KEY,
  symbol TEXT NOT NULL,
  file_path TEXT NOT NULL,
  status TEXT CHECK (status IN ('missing', 'partial', 'complete')),
  coverage_pct INTEGER,
  last_checked TIMESTAMP,
  last_sync_err TEXT,
  UNIQUE(symbol, file_path)
);

-- Code symbols extracted from codebase
CREATE TABLE code_symbols (
  id TEXT PRIMARY KEY,
  symbol TEXT NOT NULL,
  file_path TEXT NOT NULL,
  symbol_type TEXT CHECK (symbol_type IN ('function', 'component', 'hook', 'api', 'event')),
  exported BOOLEAN DEFAULT FALSE
);

-- Sync jobs log
CREATE TABLE sync_log (
  id TEXT PRIMARY KEY,
  started_at TIMESTAMP NOT NULL,
  completed_at TIMESTAMP,
  status TEXT CHECK (status IN ('running', 'success', 'failed')),
  error TEXT
);

-- Alerts on docs gaps
CREATE TABLE alerts (
  id TEXT PRIMARY KEY,
  symbol_id TEXT REFERENCES doc_coverage(id),
  triggered_at TIMESTAMP NOT NULL,
  resolved_at TIMESTAMP,
  resolved_by TEXT,
  notes TEXT
);

-- RLS policies
create policy "Team members can access all coverage data"
  on doc_coverage
  for all
  using (auth.role() = 'authenticated');

create policy "Team members can access all symbols"
  on code_symbols
  for all
  using (auth.role() = 'authenticated');

create policy "Team members can access sync log"
  on sync_log
  for all
  using (auth.role() = 'authenticated');

create policy "Team members can manage alerts"
  on alerts
  for all
  using (auth.role() = 'authenticated');