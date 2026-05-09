package generator

func GenerateFull(name string, fields []Field) {

	data := BuildModel(name, fields)

	gen("templates/model.tpl",
		"internal/model/"+data.LowerName+".go",
		data)

	gen("templates/dto.tpl",
		"internal/dto/"+data.LowerName+"_dto.go",
		data)

	gen("templates/repository.tpl",
		"internal/repository/"+data.LowerName+"_repository.go",
		data)

	gen("templates/service.tpl",
		"internal/service/"+data.LowerName+"_service.go",
		data)

	gen("templates/handler.tpl",
		"internal/handler/"+data.LowerName+"_handler.go",
		data)

	gen("templates/router.tpl",
		"internal/router/"+data.LowerName+"_router.go",
		data)
}
