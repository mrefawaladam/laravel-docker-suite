# Laravel Docker Deployment

Setup Docker untuk Laravel dengan pemisahan environment development dan production.

## 🏗️ Struktur

```
├── docker/
│   ├── dev.Dockerfile      # Development environment
│   ├── prod.Dockerfile     # Production environment dengan FrankenPHP
│   └── caddy/
│       └── Caddyfile       # Caddy config untuk production
├── src/                    # Laravel application
├── docker-compose.dev.yml  # Development compose
├── docker-compose.prod.yml # Production compose
├── dev.sh                  # Development helper script
├── prod.sh                 # Production helper script
└── README.md
```

## 🚀 Development

### Quick Start
```bash
# Start development environment
./dev.sh start

# Access application
open http://localhost:8000
```

### Development Commands
```bash
./dev.sh start     # Start development environment
./dev.sh stop      # Stop development environment
./dev.sh restart   # Restart development environment
./dev.sh logs      # Show logs
./dev.sh shell     # Open shell in container
```

### Manual Commands
```bash
# Start
docker compose -f docker-compose.dev.yml up -d --build

# Stop
docker compose -f docker-compose.dev.yml down

# Logs
docker compose -f docker-compose.dev.yml logs -f
```

## 🏭 Production

### Quick Start
```bash
# Start production environment
./prod.sh start

# Access application
open http://localhost
```

### Production Commands
```bash
./prod.sh start     # Start production environment
./prod.sh stop      # Stop production environment
./prod.sh restart   # Restart production environment
./prod.sh logs      # Show logs
./prod.sh shell     # Open shell in container
```

### Manual Commands
```bash
# Start
docker compose -f docker-compose.prod.yml up -d --build

# Stop
docker compose -f docker-compose.prod.yml down

# Logs
docker compose -f docker-compose.prod.yml logs -f
```

## 🔧 Features

### Development
- ✅ FrankenPHP dengan PHP 8.3
- ✅ Laravel Octane dengan hot reload
- ✅ Volume mounting untuk development
- ✅ Simple setup tanpa Caddy
- ✅ Direct access ke port 8000

### Production
- ✅ FrankenPHP dengan PHP 8.3
- ✅ Laravel Octane untuk performa tinggi
- ✅ Caddy sebagai reverse proxy
- ✅ SSL ready
- ✅ Optimized build dengan multi-stage

## 📝 Notes

- Development menggunakan `php artisan serve` untuk kemudahan debugging
- Production menggunakan FrankenPHP + Octane untuk performa optimal
- Caddy hanya digunakan di production untuk reverse proxy
- Volume mounting di development untuk hot reload
- Production build dioptimasi dengan caching
