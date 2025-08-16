#!/bin/bash

echo "🚀 Setting up Tel Naan CRUD Application..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "📦 Starting PostgreSQL database..."
docker-compose up -d postgres

echo "⏳ Waiting for database to be ready..."
sleep 10

echo "🔧 Setting up Go backend..."
cd backend
if command -v go &> /dev/null; then
    echo "📥 Downloading Go dependencies..."
    go mod tidy
    
    echo "✅ Go backend setup complete!"
else
    echo "⚠️  Go is not installed. Please install Go to run the backend."
fi
cd ..

echo "📱 Setting up Flutter frontend..."
cd frontend
if command -v flutter &> /dev/null; then
    echo "📥 Getting Flutter dependencies..."
    flutter pub get
    
    echo "✅ Flutter frontend setup complete!"
else
    echo "⚠️  Flutter is not installed. Please install Flutter to run the frontend."
fi
cd ..

echo ""
echo "🎉 Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Start the database: docker-compose up -d postgres"
echo "2. Run the backend: cd backend && go run main.go"
echo "3. Run the Flutter app: cd frontend && flutter run"
echo ""
echo "🌐 Access points:"
echo "- Backend API: http://localhost:8080"
echo "- PgAdmin: http://localhost:8080 (admin@tel.naan.co.il / admin123)"
echo "- Database: localhost:5432"
echo ""
echo "📚 API Documentation:"
echo "- Health check: GET http://localhost:8080/health"
echo "- API base: http://localhost:8080/api/v1"
