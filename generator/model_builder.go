package generator

import (
	"regexp"
	"strings"
)

// BuildModel 构建模板数据
func BuildModel(name string, fields []Field) Model {
	return Model{
		Name:       name,
		LowerName:  ToSnakeCase(name),
		Fields:     fields,
		StructName: name,
	}
}

func ToSnakeCase(str string) string {
	reg := regexp.MustCompile("([a-z0-9])([A-Z])")
	return strings.ToLower(reg.ReplaceAllString(str, "${1}_${2}"))
}
