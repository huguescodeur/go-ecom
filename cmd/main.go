package main

import (
	"github.com/huguescodeur/ecom/cmd/api"
)

func main() {
	// dsn := "postgres://postgres:64062639@localhost/ecom?sslmode=disable"
	// // addr := ":" + "7070"
	// database, err := db.NewSQLStorage(dsn)
	// if err != nil {
	// 	log.Fatal(err)
	// }
	// defer database.Close()

	server := api.NewAPIServer(":7070", nil)
	server.Run()
}
