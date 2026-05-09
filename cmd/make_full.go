package cmd

import (
	"fmt"

	"github.com/dxddgwc/crud-cli/generator"
	"github.com/dxddgwc/crud-cli/parser"

	"github.com/spf13/cobra"
)

var fullFields string

var makeFullCmd = &cobra.Command{
	Use:   "make:full [model]",
	Short: "生成完整 CRUD 模块",
	Args:  cobra.ExactArgs(1),

	Run: func(cmd *cobra.Command, args []string) {
		model := args[0]

		fields := parser.ParseFields(fullFields)

		generator.GenerateFull(model, fields)

		fmt.Printf("✅ Module %s created successfully\n", model)
	},
}

func init() {
	makeFullCmd.Flags().StringVarP(
		&fullFields,
		"fields",
		"f",
		"",
		"字段定义",
	)

	makeFullCmd.MarkFlagRequired("fields")

	rootCmd.AddCommand(makeFullCmd)
}
