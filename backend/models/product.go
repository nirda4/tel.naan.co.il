package models

import (
	"time"

	"gorm.io/gorm"
)

type Product struct {
	ID            uint           `json:"id" gorm:"primaryKey"`
	Name          string         `json:"name" gorm:"not null"`
	Description   string         `json:"description"`
	Price         float64        `json:"price" gorm:"not null"`
	CategoryID    *uint          `json:"category_id"`
	StockQuantity int            `json:"stock_quantity" gorm:"default:0"`
	IsActive      bool           `json:"is_active" gorm:"default:true"`
	CreatedBy     *uint          `json:"created_by"`
	CreatedAt     time.Time      `json:"created_at"`
	UpdatedAt     time.Time      `json:"updated_at"`
	DeletedAt     gorm.DeletedAt `json:"-" gorm:"index"`

	// Relationships
	Category   *Category     `json:"category,omitempty" gorm:"foreignKey:CategoryID"`
	Creator    *User         `json:"creator,omitempty" gorm:"foreignKey:CreatedBy"`
	OrderItems []OrderItem   `json:"order_items,omitempty" gorm:"foreignKey:ProductID"`
}

type ProductCreate struct {
	Name          string  `json:"name" binding:"required,max=200"`
	Description   string  `json:"description"`
	Price         float64 `json:"price" binding:"required,min=0"`
	CategoryID    *uint   `json:"category_id"`
	StockQuantity int     `json:"stock_quantity" binding:"min=0"`
}

type ProductUpdate struct {
	Name          string  `json:"name" binding:"max=200"`
	Description   string  `json:"description"`
	Price         float64 `json:"price" binding:"min=0"`
	CategoryID    *uint   `json:"category_id"`
	StockQuantity int     `json:"stock_quantity" binding:"min=0"`
	IsActive      *bool   `json:"is_active"`
}
