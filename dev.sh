#!/bin/bash

# Development script for Laravel Docker setup
# Usage: ./dev.sh [start|stop|restart|logs|shell]

case "$1" in
    start)
        echo "🚀 Starting development environment..."
        docker compose -f docker-compose.dev.yml up -d --build
        echo "✅ Development environment started!"
        echo "🌐 Application available at: http://localhost:8000"
        ;;
    stop)
        echo "🛑 Stopping development environment..."
        docker compose -f docker-compose.dev.yml down
        echo "✅ Development environment stopped!"
        ;;
    restart)
        echo "🔄 Restarting development environment..."
        docker compose -f docker-compose.dev.yml down
        docker compose -f docker-compose.dev.yml up -d --build
        echo "✅ Development environment restarted!"
        echo "🌐 Application available at: http://localhost:8000"
        ;;
    logs)
        echo "📋 Showing development logs..."
        docker compose -f docker-compose.dev.yml logs -f
        ;;
    shell)
        echo "🐚 Opening shell in development container..."
        docker compose -f docker-compose.dev.yml exec app bash
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|logs|shell}"
        echo ""
        echo "Commands:"
        echo "  start    - Start development environment"
        echo "  stop     - Stop development environment"
        echo "  restart  - Restart development environment"
        echo "  logs     - Show logs"
        echo "  shell    - Open shell in container"
        exit 1
        ;;
esac
