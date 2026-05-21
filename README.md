# Dojo Bushido - Gestão de Karatê SaaS

Sistema de gestão para academias de Karatê desenvolvido com HTML5, Tailwind CSS, Alpine.js e Supabase.

## 🥋 Funcionalidades

- **Landing Page**: Site institucional moderno com foco em conversão para aulas experimentais.
- **Área do Aluno**: Acompanhamento de status de mensalidade e evolução de faixa.
- **Painel Administrativo**: Gestão completa de alunos e controle de pagamentos.
- **Multi-tenancy (SaaS)**: Estrutura pronta para suportar múltiplas academias de forma isolada via Supabase RLS.

## 🛠️ Tecnologias

- **Frontend**: HTML5, Tailwind CSS, Alpine.js
- **Backend/Database**: Supabase (PostgreSQL)
- **Hospedagem**: Vercel

## 🚀 Como Rodar Localmente

1. Clone o repositório.
2. Configure as variáveis no arquivo `supabase-logic.js` com sua URL e Anon Key do Supabase.
3. Execute o script contido em `schema.sql` no SQL Editor do seu projeto Supabase.
4. Utilize o Live Server para abrir o arquivo `index.html`.

## 📄 Licença

Este projeto está sob a licença MIT.