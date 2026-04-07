/** @type {import('next').NextConfig} */
const nextConfig = {
  images: {
    unoptimized: true,
    remotePatterns: [
      {
        protocol: 'https',
        hostname: '**',
      },
    ],
  },
  // Configurar variáveis de ambiente padrão para build
  env: {
    DATABASE_URL: 'file:./dev.db',
  },
}

module.exports = nextConfig
