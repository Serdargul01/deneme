-- Taşeron hakediş takip sistemi için başlangıç şeması

CREATE TABLE subcontractors (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  tax_number TEXT,
  contact_name TEXT,
  contact_phone TEXT,
  contact_email TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE contracts (
  id SERIAL PRIMARY KEY,
  subcontractor_id INTEGER NOT NULL REFERENCES subcontractors(id),
  contract_number TEXT NOT NULL,
  title TEXT NOT NULL,
  start_date DATE,
  end_date DATE,
  total_amount NUMERIC(14,2) NOT NULL,
  retention_rate NUMERIC(5,2) DEFAULT 0,
  advance_rate NUMERIC(5,2) DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE work_items (
  id SERIAL PRIMARY KEY,
  contract_id INTEGER NOT NULL REFERENCES contracts(id),
  code TEXT NOT NULL,
  description TEXT NOT NULL,
  unit TEXT NOT NULL,
  quantity NUMERIC(14,3) NOT NULL,
  unit_price NUMERIC(14,2) NOT NULL
);

CREATE TABLE progress_periods (
  id SERIAL PRIMARY KEY,
  contract_id INTEGER NOT NULL REFERENCES contracts(id),
  period_label TEXT NOT NULL,
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  status TEXT NOT NULL DEFAULT 'open',
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE progress_entries (
  id SERIAL PRIMARY KEY,
  period_id INTEGER NOT NULL REFERENCES progress_periods(id),
  work_item_id INTEGER NOT NULL REFERENCES work_items(id),
  quantity_completed NUMERIC(14,3) NOT NULL,
  notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE approvals (
  id SERIAL PRIMARY KEY,
  period_id INTEGER NOT NULL REFERENCES progress_periods(id),
  approver_role TEXT NOT NULL,
  approver_name TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',
  approved_at TIMESTAMP
);

CREATE TABLE payments (
  id SERIAL PRIMARY KEY,
  period_id INTEGER NOT NULL REFERENCES progress_periods(id),
  gross_amount NUMERIC(14,2) NOT NULL,
  retention_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
  advance_deduction NUMERIC(14,2) NOT NULL DEFAULT 0,
  tax_withholding NUMERIC(14,2) NOT NULL DEFAULT 0,
  net_amount NUMERIC(14,2) NOT NULL,
  payment_date DATE
);
