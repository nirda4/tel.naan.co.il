# Tel Naan CRUD Application

A full-stack CRUD application built with Go (backend), Flutter (frontend), and PostgreSQL (database).

## Project Structure

```
tel.naan.co.il/
├── backend/           # Go backend API
├── frontend/          # Flutter mobile app
├── database/          # Database scripts and migrations
├── docker-compose.yml # Docker setup for development
└── README.md
```

## Features

- RESTful API with Go and Gin framework
- Flutter mobile application
- PostgreSQL database with proper schema
- Docker containerization
- CRUD operations for entities
- Authentication and authorization
- Modern UI/UX design

## Quick Start

1. **Start the database:**
   ```bash
   docker-compose up -d postgres
   ```

2. **Run the backend:**
   ```bash
   cd backend
   go mod tidy
   go run main.go
   ```

3. **Run the Flutter app:**
   ```bash
   cd frontend
   flutter pub get
   flutter run
   ```

## Technology Stack

- **Backend:** Go, Gin, GORM, PostgreSQL
- **Frontend:** Flutter, Dart
- **Database:** PostgreSQL
- **Containerization:** Docker, Docker Compose

## Development

### Backend (Go)
- RESTful API endpoints
- Database models and migrations
- Authentication middleware
- Input validation
- Error handling

### Frontend (Flutter)
- Material Design UI
- State management with Provider
- HTTP client for API communication
- Form validation
- Responsive design

### Database (PostgreSQL)
- Normalized schema design
- Indexes for performance
- Foreign key constraints
- Migration scripts
