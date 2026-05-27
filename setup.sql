-- ============================================
-- MINERAADS - Tabelas no Supabase
-- Execute este SQL no SQL Editor do Supabase
-- ============================================

CREATE TABLE mineracao_campanhas (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  link TEXT NOT NULL,
  nome TEXT,
  plataforma TEXT DEFAULT 'facebook',
  data_criacao DATE NOT NULL DEFAULT CURRENT_DATE,
  status TEXT DEFAULT 'ativo' CHECK (status IN ('ativo', 'pausado', 'finalizado')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE mineracao_registros (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  campanha_id UUID NOT NULL REFERENCES mineracao_campanhas(id) ON DELETE CASCADE,
  data DATE NOT NULL,
  anuncios_ativos INTEGER NOT NULL DEFAULT 0,
  observacao TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(campanha_id, data)
);

ALTER TABLE mineracao_campanhas ENABLE ROW LEVEL SECURITY;
ALTER TABLE mineracao_registros ENABLE ROW LEVEL SECURITY;

CREATE POLICY "anon_all_campanhas" ON mineracao_campanhas FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "anon_all_registros" ON mineracao_registros FOR ALL USING (true) WITH CHECK (true);
