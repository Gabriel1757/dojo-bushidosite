CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- TABELA DE ACADEMIAS (TENANTS)
CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  owner_id UUID REFERENCES auth.users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- TABELA DE PERFIS (ALUNOS E ADMINS)
CREATE TABLE profiles (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
  organization_id UUID REFERENCES organizations(id),
  full_name TEXT,
  role TEXT CHECK (role IN ('admin', 'student')) DEFAULT 'student',
  belt TEXT DEFAULT 'Branca',
  payment_status TEXT CHECK (payment_status IN ('paid', 'overdue', 'pending')) DEFAULT 'pending',
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- GATILHO PARA CRIAR PERFIL AUTOMÁTICO NO SIGNUP
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, role)
  VALUES (new.id, new.raw_user_meta_data->>'full_name', 'student');
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();

-- HABILITAR SEGURANÇA POR LINHA (RLS)
ALTER TABLE organizations ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- POLÍTICA: USUÁRIO SÓ VÊ DADOS DA SUA PRÓPRIA ACADEMIA
CREATE POLICY "Users can view their own organization data" 
ON profiles FOR SELECT 
USING (organization_id = (SELECT organization_id FROM profiles WHERE id = auth.uid()));

-- POLÍTICA: ADMIN PODE EDITAR TUDO NA SUA ACADEMIA
CREATE POLICY "Admins can update organization members"
ON profiles FOR UPDATE
USING (
  (SELECT role FROM profiles WHERE id = auth.uid()) = 'admin' AND 
  organization_id = (SELECT organization_id FROM profiles WHERE id = auth.uid())
);