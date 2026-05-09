package generator

import (
	"os"
	"path/filepath"
	"strings"
	"text/template"
)

type Field struct {
	Name string
	Type string
	JSON string
}

type Model struct {
	Name       string
	LowerName  string
	StructName string
	Fields     []Field
}

func GenerateAll(name string, fields []Field) {

	data := BuildModel(name, fields)

	gen("templates/model.tpl", "internal/model/"+data.LowerName+".go", data)

	gen("templates/repository.tpl", "internal/repository/"+data.LowerName+"_repository.go", data)
	gen("templates/service.tpl", "internal/service/"+data.LowerName+"_service.go", data)
	gen("templates/handler.tpl", "internal/handler/"+data.LowerName+"_handler.go", data)
	gen("templates/router.tpl", "internal/router/"+data.LowerName+"_router.go", data)
	gen("templates/dto.tpl", "internal/dto/"+data.LowerName+"_dto.go", data)
}

func gen(tplFile, outFile string, data Model) {

	// 注册模板函数
	tpl, err := template.New("").
		Funcs(FuncMap()).
		ParseFiles(tplFile)

	if err != nil {
		panic(err)
	}

	// 创建目录
	os.MkdirAll(getDir(outFile), os.ModePerm)

	// 创建文件
	file, err := os.Create(outFile)
	if err != nil {
		panic(err)
	}
	defer file.Close()

	// 执行指定模板
	err = tpl.ExecuteTemplate(
		file,
		filepath.Base(tplFile),
		data,
	)

	if err != nil {
		panic(err)
	}
}

func getDir(path string) string {
	i := strings.LastIndex(path, "/")
	return path[:i]
}
