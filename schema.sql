-- Schéma pour CoopIvoire

-- 1. Table des membres
CREATE TABLE IF NOT EXISTS members (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  full_name TEXT NOT NULL,
  phone TEXT,
  plot_size DECIMAL,
  crop_type TEXT,
  status TEXT DEFAULT 'Actif',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- 2. Table des cotisations
CREATE TABLE IF NOT EXISTS contributions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  member_id UUID REFERENCES members(id) ON DELETE CASCADE,
  amount DECIMAL NOT NULL,
  payment_date DATE DEFAULT CURRENT_DATE,
  status TEXT DEFAULT 'Payé',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- 3. Table des collectes / pesées
CREATE TABLE IF NOT EXISTS collections (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  member_id UUID REFERENCES members(id) ON DELETE CASCADE,
  crop_type TEXT NOT NULL,
  weight DECIMAL NOT NULL,
  quality TEXT,
  batch_number TEXT,
  plot_origin TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- 4. Table des demandes B2B
CREATE TABLE IF NOT EXISTS b2b_leads (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  crop_type TEXT,
  requested_quantity DECIMAL,
  contact_info TEXT,
  status TEXT DEFAULT 'En attente',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Activer l'accès public pour la démo (RLS à configurer en production)
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE contributions ENABLE ROW LEVEL SECURITY;
ALTER TABLE collections ENABLE ROW LEVEL SECURITY;
ALTER TABLE b2b_leads ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public Access" ON members FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON contributions FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON collections FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON b2b_leads FOR ALL USING (true) WITH CHECK (true);