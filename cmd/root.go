package cmd

import (
	"os"

	"github.com/spf13/cobra"
)

// rootCmd 根命令
var rootCmd = &cobra.Command{
	Use:   "crud-cli",
	Short: "Go CRUD 代码生成工具",
	Long:  "一个用于生成 Go 后端 CRUD 代码的 CLI 工具（类似 Laravel Artisan）",
}

// Execute 执行入口
func Execute() {
	if err := rootCmd.Execute(); err != nil {
		os.Exit(1)
	}
}
