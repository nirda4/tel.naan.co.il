@echo off
echo 🚀 Setting up Tel Naan CRUD Application...

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not installed. Please install Docker first.
    pause
    exit /b 1
)

REM Check if Docker Compose is installed
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker Compose is not installed. Please install Docker Compose first.
    pause
    exit /b 1
)

echo 📦 Starting PostgreSQL database...
docker-compose up -d postgres

echo ⏳ Waiting for database to be ready...
timeout /t 10 /nobreak >nul

echo 🔧 Setting up Go backend...
cd backend
go version >nul 2>&1
if not errorlevel 1 (
    echo 📥 Downloading Go dependencies...
    go mod tidy
    
    echo ✅ Go backend setup complete!
) else (
    echo ⚠️  Go is not installed. Please install Go to run the backend.
)
cd ..

echo 📱 Setting up Flutter frontend...
cd frontend
flutter --version >nul 2>&1
if not errorlevel 1 (
    echo 📥 Getting Flutter dependencies...
    flutter pub get
    
    echo ✅ Flutter frontend setup complete!
) else (
    echo ⚠️  Flutter is not installed. Please install Flutter to run the frontend.
)
cd ..

echo.
echo 🎉 Setup complete!
echo.
echo 📋 Next steps:
echo 1. Start the database: docker-compose up -d postgres
echo 2. Run the backend: cd backend ^&^& go run main.go
echo 3. Run the Flutter app: cd frontend ^&^& flutter run
echo.
echo 🌐 Access points:
echo - Backend API: http://localhost:8080
echo - PgAdmin: http://localhost:8080 (admin@tel.naan.co.il / admin123)
echo - Database: localhost:5432
echo.
echo 📚 API Documentation:
echo - Health check: GET http://localhost:8080/health
echo - API base: http://localhost:8080/api/v1
echo.
pause
