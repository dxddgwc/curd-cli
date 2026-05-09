package dto

// {{.Name}}Request 请求结构
type {{.Name}}Request struct {
{{- range .Fields }}
	{{ .Name }} {{ .Type }} `json:"{{ .JSON }}"` // {{ .JSON }}
{{- end }}
}

// {{.Name}}CreateRequest 创建请求
type {{.Name}}CreateRequest struct {
{{- range .Fields }}
	{{ .Name }} {{ .Type }} `json:"{{ .JSON }}"` // {{ .JSON }}
{{- end }}
}

// {{.Name}}UpdateRequest 更新请求
type {{.Name}}UpdateRequest struct {
	ID           uint32 `json:"id"` // id
{{- range .Fields }}
	{{ .Name }} {{ .Type }} `json:"{{ .JSON }}"` // {{ .JSON }}
{{- end }}
}

// {{.Name}}QueryRequest 查询条件（分页 + 筛选）
type {{.Name}}QueryRequest struct {
	Page     int    `json:"page" form:"page"`           // 页码
	PageSize int    `json:"page_size" form:"page_size"` // 每页大小

{{- range .Fields }}
	{{ .Name }} {{ .Type }} `json:"{{ .JSON }}" form:"{{ .JSON }}"` // 查询条件
{{- end }}
}


// {{.Name}}InfoResponse 响应
type {{.Name}}InfoResponse struct {
	ID           uint32 `json:"id"` // id
{{- range .Fields }}
	{{ .Name }} {{ .Type }} `json:"{{ .JSON }}"` // {{ .JSON }}
{{- end }}
}