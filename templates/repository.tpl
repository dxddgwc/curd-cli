package repository

import (
	"school/internal/model"
	"gorm.io/gorm"
)

// {{.Name}}Repository 数据访问层
type {{.Name}}Repository struct {
	db *gorm.DB
}

// New{{.Name}}Repository 构造函数
func New{{.Name}}Repository(db *gorm.DB) *{{.Name}}Repository {
	return &{{.Name}}Repository{db: db}
}

// Create 创建
func (r *{{.Name}}Repository) Create(obj *model.{{.StructName}}) error {
	return r.db.Create(obj).Error
}

// GetByID 查询
func (r *{{.Name}}Repository) GetByID(id uint64) (*model.{{.StructName}}, error) {
	var obj model.{{.StructName}}
	err := r.db.First(&obj, id).Error
	return &obj, err
}

// Update 更新
func (r *{{.Name}}Repository) Update(obj *model.{{.StructName}}) error {
	return r.db.Save(obj).Error
}

// Delete 删除
func (r *{{.Name}}Repository) Delete(id uint64) error {
	return r.db.Delete(&model.{{.StructName}}{}, id).Error
}

// List 分页查询
func (r *{{.Name}}Repository) List(query map[string]interface{}, page, size int) ([]model.{{.Name}}, int64, error) {

	var list []model.{{.Name}}
	var total int64

	db := r.db.Model(&model.{{.Name}}{})

	// 动态条件
	for k, v := range query {
		db = db.Where(k+" = ?", v)
	}

	db.Count(&total)

	err := db.Offset((page - 1) * size).
		Limit(size).
		Find(&list).Error

	return list, total, err
}