package handler

import (
	"strconv"

	"school/internal/model"
	"school/internal/service"
	"school/pkg/response"

	"github.com/gin-gonic/gin"
)

// {{.Name}}Handler 控制器
type {{.Name}}Handler struct {
	svc *service.{{.Name}}Service
}

func New{{.Name}}Handler(
	svc *service.{{.Name}}Service,
) *{{.Name}}Handler {
	return &{{.Name}}Handler{
		svc: svc,
	}
}

// Create 创建
// @Summary 创建{{.Name}}
// @Tags {{.Name}}
// @Accept json
// @Produce json
// @Param data body model.{{.StructName}} true "{{.Name}}信息"
// @Success 200 {object} response.Response
// @Router /api/{{.LowerName}} [post]
func (h *{{.Name}}Handler) Create(c *gin.Context) {

	var req model.{{.StructName}}

	if err := c.ShouldBindJSON(&req); err != nil {
		response.Error(c, 1001, "参数错误")
		return
	}

	if err := h.svc.Create(&req); err != nil {
		response.Error(c, 1002, "创建失败")
		return
	}

	response.Success(c, req)
}

// List 分页查询
// @Summary {{.Name}}列表
// @Tags {{.Name}}
// @Produce json
// @Param page query int false "页码"
// @Param size query int false "每页数量"
{{- range .Fields }}
// @Param {{ .JSON }} query string false "{{ .Name }}"
{{- end }}
// @Success 200 {object} response.Response
// @Router /api/{{.LowerName}} [get]
func (h *{{.Name}}Handler) List(c *gin.Context) {

	page, _ := strconv.Atoi(c.DefaultQuery("page", "1"))
	size, _ := strconv.Atoi(c.DefaultQuery("size", "10"))

	if page <= 0 {
		page = 1
	}

	if size <= 0 {
		size = 10
	}

	if size > 100 {
		size = 100
	}

	query := make(map[string]interface{})

	// 自动生成字段查询
{{- range .Fields }}
	if v := c.Query("{{ .JSON }}"); v != "" {
		query["{{ .JSON }}"] = v
	}
{{- end }}

	data, err := h.svc.List(query, page, size)
	if err != nil {
		response.Error(c, 1002, "查询失败")
		return
	}

	response.Success(c, data)
}

// Get 详情
// @Summary {{.Name}}详情
// @Tags {{.Name}}
// @Produce json
// @Param id path int true "ID"
// @Success 200 {object} response.Response
// @Router /api/{{.LowerName}}/{id} [get]
func (h *{{.Name}}Handler) Get(c *gin.Context) {

	id, err := strconv.ParseUint(c.Param("id"), 10, 64)
	if err != nil {
		response.Error(c, 1001, "ID错误")
		return
	}

	data, err := h.svc.Get(uint(id))
	if err != nil {
		response.Error(c, 1004, "数据不存在")
		return
	}

	response.Success(c, data)
}

// Update 更新
// @Summary 更新{{.Name}}
// @Tags {{.Name}}
// @Accept json
// @Produce json
// @Param id path int true "ID"
// @Param data body model.{{.StructName}} true "{{.Name}}信息"
// @Success 200 {object} response.Response
// @Router /api/{{.LowerName}}/{id} [put]
func (h *{{.Name}}Handler) Update(c *gin.Context) {

	id, err := strconv.ParseUint(c.Param("id"), 10, 64)
	if err != nil {
		response.Error(c, 1001, "ID错误")
		return
	}

	var req model.{{.StructName}}

	if err := c.ShouldBindJSON(&req); err != nil {
		response.Error(c, 1001, "参数错误")
		return
	}

	req.ID = uint(id)

	if err := h.svc.Update(&req); err != nil {
		response.Error(c, 1005, "更新失败")
		return
	}

	response.Success(c, req)
}

// Delete 删除
// @Summary 删除{{.Name}}
// @Tags {{.Name}}
// @Produce json
// @Param id path int true "ID"
// @Success 200 {object} response.Response
// @Router /api/{{.LowerName}}/{id} [delete]
func (h *{{.Name}}Handler) Delete(c *gin.Context) {

	id, err := strconv.ParseUint(c.Param("id"), 10, 64)
	if err != nil {
		response.Error(c, 1001, "ID错误")
		return
	}

	if err := h.svc.Delete(uint(id)); err != nil {
		response.Error(c, 1006, "删除失败")
		return
	}

	response.Success(c, gin.H{
		"id": id,
	})
}