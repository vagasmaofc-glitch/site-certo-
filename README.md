# BoraBilhete - Sistema de Ingressos

Sistema completo para venda e gerenciamento de ingressos de eventos.

Site: https://borabilhete.com.br/

## Tecnologias

- **Next.js 14** - Framework React
- **TypeScript** - Tipagem estática
- **Prisma** - ORM para banco de dados
- **NextAuth** - Autenticação
- **Tailwind CSS** - Estilização
- **MercadoPago** - Pagamentos
- **PostgreSQL** - Banco de dados

## Funcionalidades

### Para Usuários
- Cadastro e login
- Busca de eventos
- Compra de ingressos
- Pagamento via MercadoPago
- Visualização de ingressos com QR Code
- Histórico de compras

### Para Organizadores
- Criar e gerenciar eventos
- Gerenciar ingressos
- Visualizar vendas
- Check-in de participantes

### Para Administradores
- Dashboard completo
- Gerenciar usuários
- Gerenciar empresas
- Relatórios financeiros

## Instalação

1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/eventosapp.git
cd eventosapp
```

2. Instale as dependências:
```bash
npm install
```

3. Configure as variáveis de ambiente:
```bash
cp .env.example .env.local
# Edite o arquivo .env.local com suas configurações
```

4. Configure o banco de dados:
```bash
npx prisma db push
npx prisma db seed
```

5. Inicie o servidor de desenvolvimento:
```bash
npm run dev
```

## Deploy na Hostinger

### 1. Preparação

Compile o projeto:
```bash
npm run build
```

### 2. Upload

Envie os seguintes arquivos/pastas para a Hostinger:
- `.next/` (pasta de build)
- `public/` (arquivos estáticos)
- `prisma/` (schema do banco)
- `package.json`
- `next.config.js`
- `server.js` (gerado pelo build)

### 3. Configuração no Painel Hostinger

1. Acesse **Node.js** no painel
2. Configure:
   - **Arquivo de inicialização**: `server.js`
   - **Versão Node.js**: 18.x ou 20.x
   - **Variáveis de ambiente**: configure todas do `.env.local`

### 4. Variáveis de Ambiente Necessárias

```
DATABASE_URL=postgresql://usuario:senha@host:5432/banco
NEXTAUTH_SECRET=sua_chave_secreta_aqui
NEXTAUTH_URL=https://borabilhete.com.br
MERCADOPAGO_ACCESS_TOKEN=seu_token_mp
MERCADOPAGO_PUBLIC_KEY=sua_chave_publica_mp
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=seu_email
EMAIL_PASS=sua_senha_app
```

### 5. Banco de Dados

Configure o banco PostgreSQL na Hostinger e execute:
```bash
npx prisma db push
```

## Estrutura do Projeto

```
eventosapp/
├── app/                    # Páginas e rotas
│   ├── api/               # APIs
│   ├── admin/             # Painel admin
│   ├── evento/            # Página de evento
│   ├── checkout/          # Checkout
│   ├── usuario/           # Área do usuário
│   └── ...
├── components/            # Componentes React
├── lib/                   # Utilitários
├── prisma/               # Schema e migrations
├── public/               # Arquivos estáticos
└── types/                # Tipos TypeScript
```

## Scripts Disponíveis

- `npm run dev` - Desenvolvimento
- `npm run build` - Build de produção
- `npm run start` - Iniciar produção
- `npm run db:push` - Sincronizar banco
- `npm run db:studio` - Studio do Prisma
- `npm run db:seed` - Popular dados iniciais

## Conta Admin Padrão

- **Email**: admin@borabilhete.com.br
- **Senha**: admin123

**IMPORTANTE**: Altere a senha após o primeiro login!

## Suporte

Em caso de dúvidas, entre em contato pelo email: suporte@borabilhete.com.br
