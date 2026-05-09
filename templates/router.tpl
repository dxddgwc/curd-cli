package router

import (
	"github.com/gin-gonic/gin"
)

// Register{{.Name}}Router 注册路由
func Register{{.Name}}Router(engine *gin.RouterGroup, h *handler.{{.Name}}Handler) {

    group := enginer.Group("/{{.LowerName}}")
    {
        group.POST("", h.Create)
        group.GET("", h.List)
        group.GET("/:id", h.Get)
        group.PUT("/:id", h.Update)
        group.DELETE("/:id", h.Delete)
    }
}