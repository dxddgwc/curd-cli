# CRUD-CLI

A production-oriented **Go CRUD code generator** inspired by:

- Laravel Artisan
- Rails Scaffold
- NestJS CLI

Generate complete backend modules with one command.

Supports:

- Model generation
- DTO generation
- Repository / Service / Handler
- Router registration
- Swagger annotations
- Pagination
- Query filtering
- Go formatting

---

# Features

## Code Generation

Generate:

- Model
- DTO
- Repository
- Service
- Handler
- Router

---

## API Features

Generated modules include:

- Create
- GetByID
- Update
- Delete
- List
- Pagination
- Dynamic Query

---

## Swagger Support

Generated handlers include Swagger annotations.

Compatible with:

- [swaggo/swag](https://github.com/swaggo/swag)

---

## Engineering Ready

Built for production-style project structure.

Supports:

- Clean Architecture
- Layered Design
- Standard REST API

---

# Installation

## Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/crud-cli.git
cd crud-cli
```

---

## Install Dependencies

```bash
go mod tidy
```

---

## Build

```bash
go build -o crud-cli
```

---

# Quick Start

## Generate Full CRUD Module

```bash
./crud-cli make:full Course \
-f "name:string,teacher_id:uint64,class_id:uint64"
```

---

Generated files:

```text
internal/
├── model/course.go
├── dto/course_dto.go
├── repository/course_repository.go
├── service/course_service.go
├── handler/course_handler.go
└── router/course_router.go
```

---

# CLI Commands

## Generate Full Module

```bash
crud-cli make:full User \
-f "name:string,email:string,status:int"
```

---

## Generate Model Only

```bash
crud-cli make:model User \
-f "name:string,email:string"
```

---

## Generate API Layer

```bash
crud-cli make:api User
```

---

## Run Migration

```bash
crud-cli migrate
```

---

# Generated API Example

For:

```bash
crud-cli make:full Course \
-f "name:string,teacher_id:uint64,class_id:uint64"
```

Generated endpoints:

| Method | Endpoint | Description |
|-------|---------|------------|
| POST | /api/course | Create |
| GET | /api/course/:id | Detail |
| PUT | /api/course/:id | Update |
| DELETE | /api/course/:id | Delete |
| GET | /api/course | List |

---

# Field Definition Syntax

Format:

```text
field:type
```

Example:

```bash
-f "name:string,age:int,status:int"
```

Supported types:

| Type | Description |
|------|------------|
| string | varchar |
| int | integer |
| uint64 | bigint unsigned |
| bool | boolean |
| float64 | decimal |

---

# Project Structure

```text
crud-cli/
├── cmd/
├── generator/
├── parser/
├── templates/
└── main.go
```

---

# Template Engine

Built with:

- text/template
- Cobra CLI
- Go reflection

Templates:

```text
templates/
├── model.tpl
├── dto.tpl
├── repository.tpl
├── service.tpl
├── handler.tpl
└── router.tpl
```

---

# Swagger Integration

Install:

```bash
go install github.com/swaggo/swag/cmd/swag@latest
```

Generate docs:

```bash
swag init
```

Access:

```text
http://localhost:8080/swagger/index.html
```

---

# Example Workflow

## 1. Generate Module

```bash
crud-cli make:full BudgetFund \
-f "name:string,amount:int,status:int"
```

---

## 2. Auto Migrate

```go
db.AutoMigrate(&model.BudgetFund{})
```

---

## 3. Register Router

```go
router.RegisterBudgetFundRouter(api, handler)
```

---

## 4. Start Server

```bash
go run cmd/server/main.go
```

---

# Roadmap

## Current

- Full CRUD
- Pagination
- Swagger
- Query

---

## Planned

- RBAC generator
- Admin scaffold
- Vue TypeScript generation
- OpenAPI export
- gRPC scaffold
- GraphQL support

---

# Why This Project?

Writing repetitive CRUD code is wasteful.

CRUD-CLI turns backend scaffolding into automation.

Benefits:

- Faster development
- Unified code style
- Lower maintenance cost
- Better team productivity

---

# Use Cases

Suitable for:

- Internal management systems
- ERP
- Financial systems
- Scheduling systems
- Admin dashboards
- SaaS backend projects

---

# Tech Stack

- Go 1.20+
- Cobra
- GORM
- Gin
- Swagger

---

# Contributing

PRs are welcome.

Steps:

```bash
fork -> branch -> commit -> pull request
```

---

# License

MIT

---

# Author

**老丁**

Full-stack Engineer

Focus:

- Go
- PHP
- Backend Architecture
- Engineering Efficiency

---

# Star History

If this project helps you, please give it a ⭐