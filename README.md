# Laravel Docker Deployment Suite

A comprehensive, enterprise-ready Docker deployment solution for Laravel applications with seamless development and production environments.

## 🏗️ Architecture

```
├── docker/
│   ├── dev.Dockerfile      # Development environment with FrankenPHP
│   ├── prod.Dockerfile     # Production environment with FrankenPHP + Caddy
│   └── caddy/
│       └── Caddyfile       # Caddy reverse proxy configuration
├── src/                    # Laravel application source code
├── docker-compose.dev.yml  # Development orchestration
├── docker-compose.prod.yml # Production orchestration
├── dev.sh                  # Development automation script
├── prod.sh                 # Production automation script
└── README.md
```

## 🚀 Quick Start

### Development Environment
```bash
# Launch development environment
./dev.sh start

# Access your application
open http://localhost:8000
```

### Production Environment
```bash
# Deploy to production
./prod.sh start

# Access your application
open http://localhost
```

## 🛠️ Development Workflow

### Automated Commands
```bash
./dev.sh start     # Launch development environment
./dev.sh stop      # Shutdown development environment
./dev.sh restart   # Restart development environment
./dev.sh logs      # View real-time logs
./dev.sh shell     # Access container shell
```

### Manual Commands
```bash
# Start development
docker compose -f docker-compose.dev.yml up -d --build

# Stop development
docker compose -f docker-compose.dev.yml down

# View logs
docker compose -f docker-compose.dev.yml logs -f
```

## 🏭 Production Deployment

### Automated Commands
```bash
./prod.sh start     # Deploy production environment
./prod.sh stop      # Shutdown production environment
./prod.sh restart   # Restart production environment
./prod.sh logs      # Monitor production logs
./prod.sh shell     # Access production container
```

### Manual Commands
```bash
# Deploy production
docker compose -f docker-compose.prod.yml up -d --build

# Shutdown production
docker compose -f docker-compose.prod.yml down

# Monitor logs
docker compose -f docker-compose.prod.yml logs -f
```

## ⚡ Performance Features

### Development Environment
- ✅ **FrankenPHP** with PHP 8.3 for superior performance
- ✅ **Laravel Octane** with hot reload for rapid development
- ✅ **Volume mounting** for instant code changes
- ✅ **Streamlined setup** without unnecessary complexity
- ✅ **Direct port access** for easy debugging

### Production Environment
- ✅ **FrankenPHP** with PHP 8.3 for maximum performance
- ✅ **Laravel Octane** for high-traffic handling
- ✅ **Caddy reverse proxy** with automatic SSL
- ✅ **Multi-stage builds** for optimized images
- ✅ **Enterprise-grade** security and reliability

## 🎯 Business Benefits

- **Faster Development**: Hot reload and instant feedback
- **Production Ready**: Enterprise-grade performance and security
- **Cost Effective**: Optimized resource usage
- **Developer Friendly**: Simple commands and clear documentation
- **Scalable**: Easy to scale horizontally
- **Maintainable**: Clean separation of concerns

## 📋 Technical Specifications

- **PHP Version**: 8.3 with FrankenPHP
- **Web Server**: FrankenPHP (dev) / Caddy + FrankenPHP (prod)
- **Container Runtime**: Docker with multi-stage builds
- **Hot Reload**: Enabled for development
- **SSL Support**: Automatic with Caddy
- **Performance**: Optimized for high-traffic applications

## 🔧 Configuration

The setup automatically handles:
- Environment configuration
- Database connections
- Cache optimization
- Security headers
- SSL certificates (production)
- Performance tuning

## 📝 Notes

- Development environment uses FrankenPHP for consistency with production
- Production environment includes Caddy for reverse proxy and SSL
- Volume mounting enables real-time development
- All builds are optimized for production deployment
- Zero-downtime deployments supported

---

**Ready to deploy?** Run `./dev.sh start` to begin development or `./prod.sh start` for production deployment.