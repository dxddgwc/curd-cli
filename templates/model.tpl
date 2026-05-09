package model

// {{.Name}} 数据模型
type {{.Name}} struct {
	BaseModel

{{- range .Fields }}
	{{ .Name }} {{ .Type }} `gorm:"default:{{ DefaultValue .Type }}" json:"{{ .JSON }}"` // {{ .JSON }}
{{- end }}
}

func ({{.Name}}) TableName() string {
	return "{{.LowerName}}s"
}