package main

import (
	"log"
	"tel.naan.co.il/backend/config"
	"tel.naan.co.il/backend/database"
	"tel.naan.co.il/backend/handlers"
	"tel.naan.co.il/backend/middleware"

	"github.com/gin-gonic/gin"
)

func main() {
	// Load configuration
	cfg := config.Load()

	// Initialize database
	db, err := database.InitDB(cfg)
	if err != nil {
		log.Fatal("Failed to connect to database:", err)
	}

	// Set Gin mode
	gin.SetMode(cfg.Server.Mode)

	// Create router
	r := gin.Default()

	// Add middleware
	r.Use(middleware.CORS())
	r.Use(middleware.Logger())

	// API routes
	api := r.Group("/api/v1")
	{
		// Auth routes
		auth := api.Group("/auth")
		{
			auth.POST("/register", handlers.Register)
			auth.POST("/login", handlers.Login)
		}

		// Protected routes
		protected := api.Group("/")
		protected.Use(middleware.AuthMiddleware())
		{
			// User routes
			users := protected.Group("/users")
			{
				users.GET("/", handlers.GetUsers)
				users.GET("/:id", handlers.GetUser)
				users.PUT("/:id", handlers.UpdateUser)
				users.DELETE("/:id", handlers.DeleteUser)
			}

			// Category routes
			categories := protected.Group("/categories")
			{
				categories.GET("/", handlers.GetCategories)
				categories.GET("/:id", handlers.GetCategory)
				categories.POST("/", handlers.CreateCategory)
				categories.PUT("/:id", handlers.UpdateCategory)
				categories.DELETE("/:id", handlers.DeleteCategory)
			}

			// Product routes
			products := protected.Group("/products")
			{
				products.GET("/", handlers.GetProducts)
				products.GET("/:id", handlers.GetProduct)
				products.POST("/", handlers.CreateProduct)
				products.PUT("/:id", handlers.UpdateProduct)
				products.DELETE("/:id", handlers.DeleteProduct)
			}

			// Order routes
			orders := protected.Group("/orders")
			{
				orders.GET("/", handlers.GetOrders)
				orders.GET("/:id", handlers.GetOrder)
				orders.POST("/", handlers.CreateOrder)
				orders.PUT("/:id", handlers.UpdateOrder)
				orders.DELETE("/:id", handlers.DeleteOrder)
			}
		}
	}

	// Health check
	r.GET("/health", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"status": "ok",
			"message": "Tel Naan API is running",
		})
	})

	// Start server
	log.Printf("Server starting on port %s", cfg.Server.Port)
	if err := r.Run(":" + cfg.Server.Port); err != nil {
		log.Fatal("Failed to start server:", err)
	}
}
