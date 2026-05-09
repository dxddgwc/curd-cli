package service

import (
	"school/internal/model"
	"school/internal/repository"
)

// {{.Name}}Service 业务层
type {{.Name}}Service struct {
	repo *repository.{{.Name}}Repository
}

func New{{.Name}}Service(repo *repository.{{.Name}}Repository) *{{.Name}}Service {
	return &{{.Name}}Service{repo: repo}
}

// Create 创建
func (s *{{.Name}}Service) Create(obj *model.{{.StructName}}) error {
	return s.repo.Create(obj)
}

// List 分页查询
func (s *{{.Name}}Service) List(query map[string]interface{}, page, size int) (interface{}, error) {
	list, total, err := s.repo.List(query, page, size)
	if err != nil {
		return nil, err
	}

	return map[string]interface{}{
		"list":  list,
		"total": total,
	}, nil
}