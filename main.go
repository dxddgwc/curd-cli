package main

import (
	"github.com/dxddgwc/crud-cli/cmd"
)

// go build -o crud-cli.exe .\main.go
// ./crud-cli generate --model=Course --fields="name:string,teacher_id:uint64,class_id:uint64"

func main() {
	cmd.Execute()

	// r := gin.Default()
	// r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))
}
