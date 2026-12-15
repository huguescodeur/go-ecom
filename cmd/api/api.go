package api

import (
	"database/sql"
	"fmt"
	"net/http"

	"github.com/huguescodeur/ecom/internal/cart"
	"github.com/huguescodeur/ecom/internal/order"
	"github.com/huguescodeur/ecom/internal/product"
)

type APIServer struct {
	addr string
	db   *sql.DB
}

func NewAPIServer(addr string, db *sql.DB) *APIServer {
	return &APIServer{addr: addr, db: db}
}

func (s *APIServer) Run() {
	//* Injection de dependances
	// Repository
	productRepo := product.NewRepository(s.db)
	cartRepo := cart.NewRepository(s.db)
	orderRepo := order.NewRepository(s.db)

	// Service
	productService := product.NewService(productRepo)
	cartService := cart.NewService(cartRepo)
	orderService := order.NewService(s.db, orderRepo)

	// Handler
	productHandler := product.NewHandler(productService)
	cartHandler := cart.NewHandler(cartService)
	orderHandler := order.NewHandler(orderService)

	//* Routing
	mux := http.NewServeMux()

	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("Go ecom App deploy on EC2"))
	})

	mux.HandleFunc("/users/{id}/orders/", orderHandler.HandlerCheckout)

	mux.HandleFunc("/users/{id}/items/", cartHandler.HandlerItemsCart)
	mux.HandleFunc("/users/{id}/items/{item_id}", cartHandler.HandlerItemsByID)

	mux.HandleFunc("/products", productHandler.HandlerProduct)
	mux.HandleFunc("/products/{id}", productHandler.HandlerProductByID)

	//* Server
	fmt.Printf("Server start on http://localhost%s\n", s.addr)

	http.ListenAndServe(s.addr, mux)
}
