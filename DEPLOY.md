# BoraBilhete - Deploy na Hostinger

## URL do Site
https://borabilhete.com.br/

## Instruções de Deploy

### 1. Compactar o Projeto
Compacte a pasta `borabilhete-producao` em um arquivo ZIP.

### 2. Upload na Hostinger
1. Acesse o painel da Hostinger
2. Vá em **Websites** → **Gerenciar**
3. Procure por **Node.js** ou **Aplicações**
4. Faça upload do arquivo ZIP

### 3. Configurar Variáveis de Ambiente
No painel da Hostinger, configure:

```
DATABASE_URL=file:./dev.db
NEXTAUTH_SECRET=sua-chave-secreta-aqui-minimo-32-caracteres
NEXTAUTH_URL=https://borabilhete.com.br
```

### 4. Configurações do Node.js
- **Arquivo de inicialização**: `server.js` (será gerado automaticamente)
- **Versão do Node.js**: 18.x ou 20.x
- **Comando de build**: `npm run build`

### 5. Comandos para Executar
Após o deploy, execute no terminal:

```bash
# Instalar dependências
npm install

# Gerar Prisma Client
npx prisma generate

# Criar banco de dados
npx prisma db push

# Popular dados iniciais
npx prisma db seed

# Build de produção
npm run build
```

### 6. Conta Admin Padrão
- **Email**: admin@borabilhete.com.br
- **Senha**: admin123

**IMPORTANTE**: Altere a senha após o primeiro login!

## Estrutura do Projeto

```
borabilhete-producao/
├── app/                    # Páginas e rotas Next.js
│   ├── admin/             # Painel administrativo
│   ├── api/               # APIs
│   ├── evento/            # Página de evento
│   ├── checkout/          # Checkout
│   └── ...
├── components/            # Componentes React
├── lib/                   # Utilitários
├── prisma/               # Schema e migrations
├── public/               # Arquivos estáticos
├── types/                # Tipos TypeScript
├── next.config.js        # Configuração Next.js
├── package.json          # Dependências
└── README.md             # Documentação
```

## Funcionalidades

- ✅ Cadastro/Login de usuários
- ✅ Busca de eventos
- ✅ Compra de ingressos
- ✅ Pagamento via MercadoPago
- ✅ QR Code para ingressos
- ✅ Check-in de participantes
- ✅ Painel Admin
- ✅ Painel do Organizador

## Suporte

Em caso de dúvidas: suporte@borabilhete.com.br
