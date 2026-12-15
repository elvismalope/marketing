-- Lead-attribution logger schema (PostgreSQL / Supabase)
-- See lead-logger.md for the workflow.

CREATE TABLE leads (
  id              BIGSERIAL PRIMARY KEY,
  ref_code        TEXT UNIQUE NOT NULL,        -- e.g., 'CES-104'
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  source_channel  TEXT NOT NULL,               -- 'web_form' | 'whatsapp_click'
  source_page     TEXT,                        -- e.g., '/appliance-repairs-roodepoort/'
  customer_name   TEXT NOT NULL,
  customer_phone  TEXT NOT NULL,
  suburb          TEXT NOT NULL,
  service_type    TEXT NOT NULL,               -- 'appliance_repair' | 'solar' | 'electrical' | 'gate_motor' | etc.
  notes           TEXT,
  status          TEXT NOT NULL DEFAULT 'New', -- 'New' | 'Quoted' | 'Completed' | 'Review Sent' | 'Lost'
  quoted_amount   NUMERIC(10, 2),
  final_amount    NUMERIC(10, 2),
  partner_fee     NUMERIC(10, 2),
  magic_token     TEXT UNIQUE NOT NULL,        -- random 32-char token for 1-tap status updates
  updated_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE lead_events (
  id              BIGSERIAL PRIMARY KEY,
  lead_id         BIGINT REFERENCES leads(id) ON DELETE CASCADE,
  old_status      TEXT,
  new_status      TEXT NOT NULL,
  note            TEXT,
  created_at      TIMESTAMPTZ DEFAULT NOW()
);
