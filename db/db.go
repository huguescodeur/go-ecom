package db

import (
	"database/sql"
	"fmt"

	_ "github.com/lib/pq"
)

func NewSQLStorage(dsn string) (*sql.DB, error) {
	db, err := sql.Open("postgres", dsn)
	if err != nil {
		return nil, fmt.Errorf("open db error: %w", err)
	}

	if err := db.Ping(); err != nil {
		db.Close()
		return nil, fmt.Errorf("ping error: %w", err)
	}

	fmt.Println("Database connection established")

	return db, nil
}
