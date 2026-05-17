-- Define schema based on technical_spec.md

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT,
  email TEXT UNIQUE NOT NULL,
  phone TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE watchlists (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  owner_user_id UUID REFERENCES users(id),
  title TEXT NOT NULL,
  description TEXT,
  visibility TEXT CHECK (visibility IN ('private', 'shared', 'public')),
  share_token TEXT UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE watch_items (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  watchlist_id UUID REFERENCES watchlists(id),
  source_url TEXT NOT NULL,
  source_type TEXT,
  title TEXT NOT NULL,
  normalized_title TEXT,
  image_url TEXT,
  current_price DECIMAL(10,2),
  target_price DECIMAL(10,2),
  currency TEXT,
  category TEXT,
  status TEXT CHECK (status IN ('active', 'reserved', 'bought', 'removed')),
  last_checked_at TIMESTAMP WITH TIME ZONE,
  last_changed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE price_snapshots (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  watch_item_id UUID REFERENCES watch_items(id),
  price DECIMAL(10,2),
  availability TEXT,
  seller_name TEXT,
  captured_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  watch_item_id UUID REFERENCES watch_items(id),
  user_id UUID REFERENCES users(id),
  channel TEXT,
  event_type TEXT,
  body TEXT,
  delivered_at TIMESTAMP WITH TIME ZONE,
  status TEXT
);

CREATE TABLE reservations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  watch_item_id UUID REFERENCES watch_items(id),
  reserved_by_user_id UUID REFERENCES users(id),
  expires_at TIMESTAMP WITH TIME ZONE,
  status TEXT
);

CREATE TABLE audit_events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  entity_type TEXT,
  entity_id UUID,
  event_type TEXT,
  payload_json JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
