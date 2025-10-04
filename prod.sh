#!/bin/bash

# Production script for Laravel Docker setup
# Usage: ./prod.sh [start|stop|restart|logs|shell]

case "$1" in
    start)
        echo "🚀 Starting production environment..."
        docker compose -f docker-compose.prod.yml up -d --build
        echo "✅ Production environment started!"
        echo "🌐 Application available at: http://localhost"
        ;;
    stop)
        echo "🛑 Stopping production environment..."
        docker compose -f docker-compose.prod.yml down
        echo "✅ Production environment stopped!"
        ;;
    restart)
        echo "🔄 Restarting production environment..."
        docker compose -f docker-compose.prod.yml down
        docker compose -f docker-compose.prod.yml up -d --build
        echo "✅ Production environment restarted!"
        echo "🌐 Application available at: http://localhost"
        ;;
    logs)
        echo "📋 Showing production logs..."
        docker compose -f docker-compose.prod.yml logs -f
        ;;
    shell)
        echo "🐚 Opening shell in production container..."
        docker compose -f docker-compose.prod.yml exec app bash
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|logs|shell}"
        echo ""
        echo "Commands:"
        echo "  start    - Start production environment"
        echo "  stop     - Stop production environment"
        echo "  restart  - Restart production environment"
        echo "  logs     - Show logs"
        echo "  shell    - Open shell in container"
        exit 1
        ;;
esac
