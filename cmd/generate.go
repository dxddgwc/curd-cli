package cmd

import (
	"fmt"

	"github.com/dxddgwc/crud-cli/generator"
	"github.com/dxddgwc/crud-cli/parser"
	"github.com/spf13/cobra"
)

var model string
var fields string

var generateCmd = &cobra.Command{
	Use:   "generate",
	Short: "生成CRUD代码",
	Run: func(cmd *cobra.Command, args []string) {

		if model == "" {
			fmt.Println("❌ model 不能为空")
			return
		}

		fieldList := parser.ParseFields(fields)

		generator.GenerateAll(model, fieldList)

		fmt.Println("✅ 生成完成:", model)
	},
}

func init() {
	generateCmd.Flags().StringVar(&model, "model", "", "模型名称")
	generateCmd.Flags().StringVar(&fields, "fields", "", "字段定义")

	rootCmd.AddCommand(generateCmd) // ✅ 现在有定义了
}
