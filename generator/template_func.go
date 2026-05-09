package generator

import "text/template"

// FuncMap 模板函数
func FuncMap() template.FuncMap {
	return template.FuncMap{
		"DefaultValue": DefaultValue,
	}
}

// DefaultValue 默认值生成
func DefaultValue(t string) string {

	switch t {

	case "string":
		return "''"

	case "int",
		"int64",
		"uint",
		"uint64",
		"float64":
		return "0"

	case "bool":
		return "false"

	default:
		return "null"
	}
}
