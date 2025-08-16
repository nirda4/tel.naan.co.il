# Tel Naan CRUD API Documentation

## Base URL
```
http://localhost:8080/api/v1
```

## Authentication
All protected endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

## Endpoints

### Authentication

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "password123",
  "first_name": "John",
  "last_name": "Doe"
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "username": "john_doe",
    "email": "john@example.com",
    "first_name": "John",
    "last_name": "Doe",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00Z",
    "updated_at": "2024-01-01T00:00:00Z"
  }
}
```

#### Login User
```http
POST /auth/login
Content-Type: application/json

{
  "username": "john_doe",
  "password": "password123"
}
```

**Response:**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "username": "john_doe",
    "email": "john@example.com",
    "first_name": "John",
    "last_name": "Doe",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00Z",
    "updated_at": "2024-01-01T00:00:00Z"
  }
}
```

### Users (Protected)

#### Get All Users
```http
GET /users
Authorization: Bearer <token>
```

#### Get User by ID
```http
GET /users/{id}
Authorization: Bearer <token>
```

#### Update User
```http
PUT /users/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
  "first_name": "John Updated",
  "last_name": "Doe Updated",
  "is_active": true
}
```

#### Delete User
```http
DELETE /users/{id}
Authorization: Bearer <token>
```

### Categories (Protected)

#### Get All Categories
```http
GET /categories
Authorization: Bearer <token>
```

#### Get Category by ID
```http
GET /categories/{id}
Authorization: Bearer <token>
```

#### Create Category
```http
POST /categories
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "Electronics",
  "description": "Electronic devices and gadgets"
}
```

#### Update Category
```http
PUT /categories/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "Electronics Updated",
  "description": "Updated description"
}
```

#### Delete Category
```http
DELETE /categories/{id}
Authorization: Bearer <token>
```

### Products (Protected)

#### Get All Products
```http
GET /products
Authorization: Bearer <token>
```

#### Get Product by ID
```http
GET /products/{id}
Authorization: Bearer <token>
```

#### Create Product
```http
POST /products
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "Smartphone X",
  "description": "Latest smartphone with advanced features",
  "price": 999.99,
  "category_id": 1,
  "stock_quantity": 50
}
```

#### Update Product
```http
PUT /products/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "Smartphone X Pro",
  "price": 1099.99,
  "stock_quantity": 45
}
```

#### Delete Product
```http
DELETE /products/{id}
Authorization: Bearer <token>
```

### Orders (Protected)

#### Get All Orders
```http
GET /orders
Authorization: Bearer <token>
```

#### Get Order by ID
```http
GET /orders/{id}
Authorization: Bearer <token>
```

#### Create Order
```http
POST /orders
Authorization: Bearer <token>
Content-Type: application/json

{
  "user_id": 1,
  "order_items": [
    {
      "product_id": 1,
      "quantity": 2
    },
    {
      "product_id": 2,
      "quantity": 1
    }
  ]
}
```

#### Update Order Status
```http
PUT /orders/{id}
Authorization: Bearer <token>
Content-Type: application/json

{
  "status": "completed"
}
```

#### Delete Order
```http
DELETE /orders/{id}
Authorization: Bearer <token>
```

## Error Responses

### Validation Error (400)
```json
{
  "error": "Validation failed: username is required"
}
```

### Unauthorized (401)
```json
{
  "error": "Authorization header required"
}
```

### Not Found (404)
```json
{
  "error": "User not found"
}
```

### Internal Server Error (500)
```json
{
  "error": "Failed to connect to database"
}
```

## Database Schema

### Users Table
- `id` (SERIAL PRIMARY KEY)
- `username` (VARCHAR(50) UNIQUE NOT NULL)
- `email` (VARCHAR(100) UNIQUE NOT NULL)
- `password_hash` (VARCHAR(255) NOT NULL)
- `first_name` (VARCHAR(50))
- `last_name` (VARCHAR(50))
- `is_active` (BOOLEAN DEFAULT true)
- `created_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)
- `updated_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)

### Categories Table
- `id` (SERIAL PRIMARY KEY)
- `name` (VARCHAR(100) NOT NULL)
- `description` (TEXT)
- `created_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)
- `updated_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)

### Products Table
- `id` (SERIAL PRIMARY KEY)
- `name` (VARCHAR(200) NOT NULL)
- `description` (TEXT)
- `price` (DECIMAL(10,2) NOT NULL)
- `category_id` (INTEGER REFERENCES categories(id))
- `stock_quantity` (INTEGER DEFAULT 0)
- `is_active` (BOOLEAN DEFAULT true)
- `created_by` (INTEGER REFERENCES users(id))
- `created_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)
- `updated_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)

### Orders Table
- `id` (SERIAL PRIMARY KEY)
- `user_id` (INTEGER REFERENCES users(id) NOT NULL)
- `total_amount` (DECIMAL(10,2) NOT NULL)
- `status` (VARCHAR(50) DEFAULT 'pending')
- `created_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)
- `updated_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)

### Order Items Table
- `id` (SERIAL PRIMARY KEY)
- `order_id` (INTEGER REFERENCES orders(id) NOT NULL)
- `product_id` (INTEGER REFERENCES products(id) NOT NULL)
- `quantity` (INTEGER NOT NULL)
- `unit_price` (DECIMAL(10,2) NOT NULL)
- `created_at` (TIMESTAMP DEFAULT CURRENT_TIMESTAMP)

## Status Codes

- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `404` - Not Found
- `500` - Internal Server Error
