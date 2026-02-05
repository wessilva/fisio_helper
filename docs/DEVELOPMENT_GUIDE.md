# 📋 FisioHelper - Guia de Desenvolvimento

> Sistema de gestão para fisioterapeuta autônomo

---

## 📌 Visão Geral

O **FisioHelper** é um MVP de sistema de gestão desenvolvido para auxiliar fisioterapeutas autônomos no gerenciamento de:

- 👥 Cadastro de pacientes
- 📅 Agenda de atendimentos
- 💰 Controle financeiro para relatórios de IR

---

## 🛠️ Stack Tecnológica

| Tecnologia | Versão | Propósito |
|------------|--------|-----------|
| **Ruby** | 3.4.1 | Linguagem de programação |
| **Rails** | 8.1.2 | Framework web |
| **PostgreSQL** | 15+ | Banco de dados |
| **Tailwind CSS** | 4.x | Estilização |
| **Hotwire** | - | Interatividade (Turbo + Stimulus) |
| **Solid Queue** | - | Processamento de jobs (Rails 8) |
| **Solid Cache** | - | Cache em banco (Rails 8) |
| **Propshaft** | - | Asset pipeline (Rails 8) |

---

## 📊 Modelagem de Dados

### ERD (Entity Relationship Diagram)

```
┌─────────────────┐         ┌─────────────────────┐
│     Client      │         │    Appointment      │
├─────────────────┤         ├─────────────────────┤
│ id              │────┐    │ id                  │
│ name            │    │    │ client_id (FK)      │◄──┘
│ cpf             │    └───►│ appointment_date    │
│ phone           │         │ price               │
│ contract_type   │         │ paid                │
│ created_at      │         │ created_at          │
│ updated_at      │         │ updated_at          │
└─────────────────┘         └─────────────────────┘
```

### Model: Client (Paciente)

```ruby
# Atributos
- name: string (obrigatório, 3-100 caracteres)
- cpf: string (único, opcional)
- phone: string (10-15 caracteres, opcional)
- contract_type: enum (particular, convenio, cortesia, pacote)

# Associações
- has_many :appointments, dependent: :destroy

# Scopes
- ordered: ordena por nome
- by_contract_type(type): filtra por tipo de contrato
- with_appointments: apenas clientes com atendimentos

# Métodos
- total_appointments: quantidade de atendimentos
- total_paid: total pago pelo cliente
- total_pending: total pendente do cliente
- formatted_cpf: CPF formatado (000.000.000-00)
- formatted_phone: telefone formatado ((00) 00000-0000)
```

### Model: Appointment (Atendimento)

```ruby
# Atributos
- client_id: references (obrigatório)
- appointment_date: datetime (obrigatório)
- price: decimal (obrigatório, >= 0)
- paid: boolean (default: false)

# Associações
- belongs_to :client

# Scopes
- ordered: ordena por data (mais recente primeiro)
- today: atendimentos de hoje
- this_week: atendimentos da semana
- this_month: atendimentos do mês
- paid: apenas pagos
- pending: apenas pendentes
- by_client(client_id): filtra por cliente

# Métodos
- status: retorna :paid ou :pending
- status_label: retorna "Pago" ou "Pendente"
- formatted_price: preço formatado (R$ 0,00)
- formatted_date: data formatada (dd/mm/yyyy às HH:MM)
```

---

## 🎨 Design System

### Cores dos Badges

| Tipo | Background | Texto | Uso |
|------|------------|-------|-----|
| **Pago** | `bg-green-100` | `text-green-800` | Status de pagamento |
| **Pendente** | `bg-yellow-100` | `text-yellow-800` | Status de pagamento |
| **Particular** | `bg-blue-100` | `text-blue-800` | Tipo de contrato |
| **Convênio** | `bg-purple-100` | `text-purple-800` | Tipo de contrato |
| **Cortesia** | `bg-green-100` | `text-green-800` | Tipo de contrato |
| **Pacote** | `bg-orange-100` | `text-orange-800` | Tipo de contrato |

### Componentes UI

- **Cards**: `bg-white rounded-lg shadow-md border border-gray-200 p-4`
- **Botão Primário**: `bg-blue-600 text-white rounded-lg hover:bg-blue-700`
- **Botão Secundário**: `bg-white border border-gray-300 text-gray-700 rounded-lg`
- **Botão Danger**: `bg-red-600 text-white rounded-lg hover:bg-red-700`
- **Input**: `rounded-lg border-gray-300 shadow-sm focus:border-blue-500 focus:ring-blue-500`

---

## 📁 Estrutura do Projeto

```
fisio_helper/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   ├── appointments_controller.rb
│   │   └── clients_controller.rb
│   ├── models/
│   │   ├── application_record.rb
│   │   ├── appointment.rb
│   │   └── client.rb
│   ├── views/
│   │   ├── appointments/
│   │   │   ├── _appointment.html.erb    # Card do atendimento
│   │   │   ├── _form.html.erb           # Formulário
│   │   │   ├── index.html.erb           # Lista
│   │   │   ├── show.html.erb            # Detalhes
│   │   │   ├── new.html.erb             # Novo
│   │   │   └── edit.html.erb            # Editar
│   │   ├── clients/
│   │   │   ├── _client.html.erb         # Card do cliente
│   │   │   ├── _form.html.erb           # Formulário
│   │   │   ├── index.html.erb           # Lista
│   │   │   ├── show.html.erb            # Detalhes
│   │   │   ├── new.html.erb             # Novo
│   │   │   └── edit.html.erb            # Editar
│   │   └── layouts/
│   │       └── application.html.erb     # Layout principal
│   └── assets/
│       └── tailwind/
│           └── application.css          # Tailwind entry point
├── config/
│   ├── routes.rb                        # Rotas da aplicação
│   ├── locales/
│   │   ├── en.yml
│   │   └── pt-BR.yml                    # Traduções
│   └── application.rb                   # Configurações
├── db/
│   ├── schema.rb                        # Schema do banco
│   └── migrate/                         # Migrações
└── docs/
    └── DEVELOPMENT_GUIDE.md             # Este arquivo
```

---

## 🚀 Roadmap de Desenvolvimento

### ✅ Fase 1: MVP Básico (Concluído)
- [x] Setup do projeto Rails 8
- [x] Scaffold de Client e Appointment
- [x] Configuração do Tailwind CSS
- [x] Relacionamento has_many/belongs_to
- [x] Enum de contract_type
- [x] Estilização básica com Tailwind

### ✅ Fase 2: Refinamento (Concluído)
- [x] Validações nos Models
- [x] Scopes para queries comuns
- [x] Internacionalização (pt-BR)
- [x] Flash messages traduzidas
- [x] Histórico de atendimentos na página do cliente
- [x] Toggle de pagamento com Turbo Frames
- [ ] Melhorias de UX mobile

### 📋 Fase 3: Dashboard e Relatórios
- [ ] Dashboard na Home
  - [ ] Faturamento total do mês
  - [ ] Atendimentos do dia
  - [ ] Gráfico de faturamento
- [ ] Relatório financeiro para IR
- [ ] Filtros por período
- [ ] Exportação para PDF/Excel

### 🔐 Fase 4: Autenticação e Multi-tenancy
- [ ] Autenticação com Devise
- [ ] Cadastro de fisioterapeuta
- [ ] Isolamento de dados por usuário

### 📱 Fase 5: API Mobile
- [ ] Namespace /api/v1
- [ ] Autenticação JWT
- [ ] Endpoints RESTful
- [ ] Documentação da API

### 🎯 Fase 6: Features Avançadas
- [ ] Notificações por WhatsApp/SMS
- [ ] Agenda com calendário visual
- [ ] Prontuário eletrônico básico
- [ ] Lembretes de atendimento

---

## 🧪 Comandos Úteis

### Desenvolvimento

```bash
# Iniciar servidor de desenvolvimento
bin/dev

# Apenas servidor Rails
rails server

# Console Rails
rails console

# Compilar Tailwind
rails tailwindcss:build

# Watch do Tailwind (dev)
rails tailwindcss:watch
```

### Banco de Dados

```bash
# Criar banco
rails db:create

# Rodar migrações
rails db:migrate

# Resetar banco (CUIDADO!)
rails db:reset

# Seed de dados
rails db:seed
```

### Testes

```bash
# Rodar todos os testes
rails test

# Testes de model
rails test:models

# Testes de controller
rails test:controllers
```

### Geração de Código

```bash
# Scaffold completo
rails generate scaffold NomeModel campo:tipo

# Apenas model
rails generate model NomeModel campo:tipo

# Apenas migration
rails generate migration AddCampoToTabela campo:tipo
```

---

## 📚 Convenções do Projeto

### Nomenclatura

| Tipo | Convenção | Exemplo |
|------|-----------|---------|
| Model | Singular, PascalCase | `Client`, `Appointment` |
| Controller | Plural, PascalCase | `ClientsController` |
| Tabela | Plural, snake_case | `clients`, `appointments` |
| Coluna | Singular, snake_case | `contract_type`, `appointment_date` |
| View | snake_case | `_client.html.erb` |
| Partial | prefixo underscore | `_form.html.erb` |

### Boas Práticas Rails

1. **Fat Model, Skinny Controller**: Lógica de negócio no Model
2. **DRY**: Não repita código, use partials e helpers
3. **Convention over Configuration**: Siga as convenções do Rails
4. **RESTful**: Use os 7 actions padrão (index, show, new, create, edit, update, destroy)

### Commits

Usar conventional commits:

```
feat: adiciona dashboard de faturamento
fix: corrige cálculo de total pendente
refactor: extrai lógica de pagamento para concern
docs: atualiza guia de desenvolvimento
style: ajusta espaçamento dos cards
test: adiciona testes para model Client
```

---

## 🔗 Links Úteis

- [Rails Guides](https://guides.rubyonrails.org/)
- [Rails 8 Release Notes](https://guides.rubyonrails.org/8_0_release_notes.html)
- [Tailwind CSS Docs](https://tailwindcss.com/docs)
- [Hotwire/Turbo](https://turbo.hotwired.dev/)
- [Stimulus](https://stimulus.hotwired.dev/)

---

## 👨‍💻 Autor

Desenvolvido como projeto de aprendizado em Ruby on Rails 8.

---

*Última atualização: 05/02/2026*
