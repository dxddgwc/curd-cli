package parser

import (
	"strings"

	"github.com/dxddgwc/crud-cli/generator"
)

// ParseFields 解析字段
func ParseFields(input string) []generator.Field {
	var result []generator.Field

	pairs := strings.Split(input, ",")

	for _, p := range pairs {
		parts := strings.Split(p, ":")
		if len(parts) != 2 {
			continue
		}

		name := parts[0]
		typ := parts[1]

		result = append(result, generator.Field{
			Name: strings.Title(name),
			Type: typ,
			JSON: generator.ToSnakeCase(name),
		})
	}

	return result
}
