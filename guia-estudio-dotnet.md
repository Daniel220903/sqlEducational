# Plan de Estudio: .NET Moderno — Orden de Clases por Sección + Proyecto API Mundial 2026

> Meta: defender **C#/.NET moderno (ASP.NET Core + EF Core)** en una entrevista técnica.
> Modo: **desarrollas lo que ves** y lo vuelcas en una **API REST del Mundial 2026** (el backend de tu app Angular).
> Stack: **.NET 9/10 · C# 14 · EF Core · ASP.NET Core**.

**Curso ancla: [U] *Ultimate ASP.NET Core Web API Development Guide*** (~19.5h).
**Respaldo: [S] *Sameer - Scratch to Finish*** → si un tema lo quieres más pausado, ve esa sección puntual ahí.

**Leyenda:** 🔨 desarróllalo en tu proyecto · 💬 role-play (entrenamiento de entrevista, no lo saltes) · ⏩ a 1.5–2x · 🟡 producción (no prioridad de entrevista) · 📝 **C#** = nota del lenguaje (el curso no lo enseña; si no lo dominas, pregúntame ahí mismo).

> Sigue las secciones **en este orden, de arriba a abajo**. SQL va en tu roadmap aparte.

---

## 0. La idea que organiza todo

Vienes de Laravel/PHP y JS/TS: ASP.NET Core es el "Laravel de .NET" (controllers, middleware, DI, routing, ORM) y `async/await` se parece al de JS. Lo nuevo: tipado fuerte y OOP de C#, **LINQ**, el **DI tipado y sus lifetimes**, y **EF Core** (vs Eloquent).

> 📝 **C# — auto-chequeo inicial:** ¿explicas con soltura (1) `IEnumerable` vs `IQueryable` + deferred execution, (2) `async/await` y el deadlock de `.Result`, (3) `Transient/Scoped/Singleton`, (4) `record` vs `class` + pattern matching? Si 2+ te suenan borrosos, repásalos al llegar a las secciones donde los marco.

---

## 1. Orden de las clases, sección por sección

### Sección 1 · Introducción ⏩
- What is .NET? (5:16) · What is ASP.NET Core? (4:26) · What is an API? (3:38) · Using ASP.NET Core API (2:16)

### Sección 2 · Setup ⏩
- Install Visual Studio 2026 **o** VS Code + .NET SDK (elige uno) · Jetbrains Rider (opcional) · Setup GitHub

### Sección 3 · Crear el proyecto API
- Create ASP.NET Core API Project (VS o VS Code) (2:52 / 2:37)
- 🔨 Controllers vs Minimal APIs (4:28)
- Project Files Tour and Explanation (6:43)
- 💬 Presenting ASP.NET Core Web API Setup to a Senior Architect
- Testing the API (4:29)
> 📝 **C#:** aquí ves tu primera clase/`Program.cs`. Repasa estructura de clases, namespaces y el top-level `Program`.

### Sección 4 · REST y endpoints CRUD
- 🔨 RESTful API Principles (6:03) · HTTP Response Codes (4:44)
- 🔨 Activity: Implement GET Endpoints (9:34)
- 🔨 Activity: Implement PUT, POST and DELETE Endpoints (7:57)
- 💬 Conducting a REST API Design Review · Best Practices and Recommendations (2:17)
- 💬 RESTful Decisions: You're the Lead API Developer
> 📝 **C#:** los endpoints devuelven `IActionResult`/`Task<>`. Aquí entra **async/await** y tipos de retorno — si no lo tienes claro, pregúntame.

### Sección 5 · Source Control / Git ⏩
- Toda la sección a 2x (ya lo manejas): Git, GitHub, commits, operaciones.

### Sección 6 · AI Tools / Copilot ⏩
- Toda la sección (útil, no entrevista): Copilot en VS/VSCode, instructions, agents, skills.

### Sección 7 · Entity Framework Core ← PILAR
- 🔨 Understanding Entity Framework Core (4:55)
- 🔨 Setup Entity Framework Core In API Project (5:19)
- 🔨 Adding Data Models (7:46) + Adding a Database Context (5:32)
- Optional: Setup SQL Server on Docker (10:18)
- 🔨 Adding a Connection String and Configurations (11:14)
- 🔨 Understanding Migrations (2:52) + Performing Database Migrations and Updates (8:05)
- Scaffolding a Database (5:51)
- 💬 Database Modelling with Entity Framework Core
> 📝 **C#:** las entidades son clases con properties; verás `DbSet<T>` (generics) y data annotations. Repasa properties/auto-props y generics si hace falta.

### Sección 8 · Scaffolding de Controllers (Countries)
- Introducing Scaffolding (3:09)
- 🔨 Scaffold Countries Controller (4:05) + Review (11:39) + Testing (10:16)
- Refactoring Scaffolded Controller Code (7:17)

### Sección 9 · Datos relacionados (Hotels)
- 🔨 Scaffold and Test Hotels API Controller (8:19)
- 🔨 Understanding Related Data (3:53)
- 🔨 Improve GET Endpoint To Fetch Related Data - Part 1 (4:20) + Part 2 (8:17)
- Fix: JSON Object Cycle Error (3:40)
> 📝 **C#:** aquí se nota **LINQ** e `Include`. Repasa `IQueryable` vs `IEnumerable` y deferred execution — es de lo más preguntado.

### Sección 10 · Validación y DTOs
- 🔨 The Importance of Validation (6:23) + Explore and Implement Validation Rules (8:37)
- 🔨 Understanding DTOs and Data Shaping (4:39)
- 🔨 Adding DTOs (7:56) + Refactor Hotels (15:34) + Refactor Countries (8:32)
- 💬 DTOs Under the Microscope: Secure, Shape, Validate
> 📝 **C#:** un DTO suele ser un `record`. Repasa `record` vs `class` e inmutabilidad.

### Sección 11 · Service Layer + DI + AutoMapper + Results Pattern ← PILAR
- 🔨 What is a Service Layer? (6:09) + Adding The Service Layer Part 1 (10:34)
- 🔨 Understanding Dependency Injection (4:48) + Using Dependency Injection (8:36)
- Adding The Service Layer Part 2 (13:10)
- 🔨 Introducing AutoMapper (7:47) + Implementing AutoMapper (6:54)
- 🔨 Introducing The Results Pattern (7:08) + Implementing (11:10) + Refactor Controller to Use Results (7:10)
- Refinements and Optimizations (8:23) · Test and Verify (4:42)
- 💬 Benefits and Implementation of a Service Layer
> 📝 **C#:** aquí pegan fuerte **interfaces**, **DI lifetimes** (`Transient/Scoped/Singleton`) y **generics** (base service). Si dudas en alguno, pregúntame — son oro de entrevista.

### Sección 12 · Autenticación y Autorización ← PILAR
- 🔨 Introduction to Auth + Types of API Authentication Mechanisms (1:46 / 2:35)
- 🔨 Setting Up Identity (9:32) + Customizing Identity Tables (4:43) + Add Default Identity Endpoints (9:06)
- Add Custom Authentication Endpoints (13:21) + Add User Service and Refactor (9:45)
- Basic Authentication (3:00 / 11:36) ⏩ · API Key Authentication (3:39 / 8:11) ⏩
- 🔨 JWT Authentication (4:02) + Implement JWT Auth Parameters (6:42) + Scheme (5:48)
- 🔨 Understanding Claims (4:04) + Implement JWT Issuing (13:42) + Testing JWT (4:58)
- 🔨 Understanding Roles (2:23) + Seeding Default Roles (10:51) + Testing Role Protected Endpoints (4:35)
- Supporting Multiple Authentication Schemes (7:18)
- 💬 Security Awareness · 💬 Designing Secure Endpoints with Authorization
> 📝 **C#:** verás `Task` async por todos lados y claims como colecciones. Nada nuevo si ya viste async.

### Sección 13 · Feature integradora (en el curso: "Booking")
- Feature Requirements (3:00) + Creating New Data Models (9:26) + Configurations and Migrations (9:10)
- 🔨 Implementing endpoints + Booking Management Business Logic (varias)
- Implementing Authorization Policies (8:38)
- ⏩ Advanced Authentication Filters (14:16) · Advanced Validation (5:05)
- 💬 Production Readiness Review
> 🔨 **Aquí tú implementas tu feature de "predicciones de partidos" del Mundial en vez de "booking".**

### Sección 14 · Arquitectura por capas
- 🔨 Understanding Project Layout Patterns (4:13)
- 🔨 Separate Core/Common Layer (11:11) · Adding the Options Pattern (7:02)
- 🔨 Separate Data Layer (7:54) · Separate Application Layer (7:54)
- 💬 Defending Architectural Choices

### Sección 15 · Paging y Filtering
- 🔨 Understanding Paging (2:28) + Setup Paging Models (4:40) + Paged Results Extension (7:18)
- Update Booking Service/Controller To Support Paging (3:09 / 3:00)
- 🔨 Understanding Filtering (0:51) + Implement Filtering Part 1 (9:55) + Part 2 (9:02)
- 💬 Optimizing Advanced Querying Features
> 📝 **C#:** el filtering dinámico usa **expression trees** y a veces generics. Si te pierde, pregúntame.

### Sección 16 · PATCH 📚
- Understanding the PATCH HTTP Verb (5:05) + Implementing PATCH Endpoints (16:03)

### Sección 17 · EF Core Performance ← PILAR (N+1)
- 🔨 Entity Framework Core Performance Overview (5:50)
- 🔨 EF Core Performance Tweaks (15:22) ← `AsNoTracking`, N+1, eager vs lazy
- Additional Considerations (5:31)
> 📝 **C#:** vuelve `IQueryable` vs `IEnumerable`. Tenlo redondo: es la pregunta estrella de EF Core.

### Sección 18 · Caching 🟡 (a 2x)
- Understanding Caching + Different Options · In-Memory Cache (GET / invalidación) · Output Caching

### Sección 19 · Rate Limiting 🟡 (a 2x)
- Understanding + Implementing Rate Limiting

### Sección 20 · Logging
- Serilog + Seq ⏩ (a 2x)
- 🔨 Global Exception Handling (10:13) + Implement Problem Details (4:42) ← esto sí cae en entrevista

### Sección 21 · Health Checks 🟡 (a 2x)
- Health Checks + UI Dashboard

### Sección 22 · Versioning y Documentación
- Why API Versioning Matters + Implement API Versioning (8:50) + Deprecating Endpoints
- Implementing Swagger ⏩ (a 2x)

### Sección 23 · Azure Deployment 🟡 ⏩
- Toda la sección a 2x (útil para el trabajo, rara vez en entrevista en vivo).

---

## 2. Los dos cronogramas

### 🔴 INTENSIVA (~4–5 días) — enfoque entrevista
- **Día 1:** Secciones 1–4 (intro → REST). 🔨 crea la API del Mundial + endpoints CRUD.
- **Día 2:** Secciones 7–9 (EF Core + related data). ⏩ salta 5 y 6 (Git/Copilot). 🔨 modelos `Team`/`Group`/`Match`, migrations.
- **Día 3:** Secciones 10–11 (DTOs + Service Layer + DI). 🔨 DTOs, service de standings, AutoMapper, Results.
- **Día 4:** Secciones 12, 17, 14 (Auth + Performance + Arquitectura). 🔨 JWT para predicciones, N+1, capas.
- **Día 5 (o comprime):** Secciones 15, 20 (paging/filtering, exception handling) + 22 (versioning). Producción (18,19,21,23) a 2x. Repaso + mock.

### 🟢 SIN PRISA (varias semanas) — todo + C# a fondo
- **Sem 1 — C#:** estudia el lenguaje en serio (curso de C# o Microsoft Learn): LINQ, async, OOP, generics, delegates, records.
- **Sem 2:** Secciones 1–11 con calma, desarrollando cada parte.
- **Sem 3:** Secciones 12–17 (auth, arquitectura, performance).
- **Sem 4:** Secciones 18–23 (producción) + repaso de entrevista.

---

## 3. Proyecto: API del "Mundial 2026" (backend de tu app Angular)

API REST en ASP.NET Core + EF Core que sirve los datos que tu frontend Angular consume → full-stack completo.

**Modelo:** `Team`, `Group` (A–L), `Match` (local, visitante, marcador, fecha, estado), `Standing` (PJ, G, E, P, GF, GC, DIF, PTS), `Prediction` (usuario, partido, marcador).

**Features → secciones:**
- Endpoints REST de teams/groups/matches → **S4**
- DbContext + entidades + migrations → **S7**
- Datos relacionados grupo→equipos→partidos (`Include`) → **S9**
- DTOs + AutoMapper (nunca exponer la entidad) → **S10**
- Service layer con la lógica de **tabla de grupo y mejores terceros** (LINQ) + DI + Results → **S11**
- JWT + roles: endpoints de **predicciones** protegidos → **S12**
- Optimiza standings evitando **N+1** (`AsNoTracking`, `Include`) → **S17**
- Paging/filtering en el listado de partidos → **S15**
- Global exception handling + Problem Details → **S20**
- (Bonus) capas Core/Data/Application → **S14**

**Regla de oro:** cada 🔨 lo construyes en **tu** API del Mundial, no en el demo de "hoteles/regiones" del curso.

---

## 4. Temas de entrevista (checklist)

**C# / .NET:** `IEnumerable` vs `IQueryable` · **LINQ** (deferred execution) · **async/await** (y `.Result`/deadlock) · `Transient/Scoped/Singleton` · middleware · `record` vs `class` · pattern matching · `IDisposable`/`using` · interfaces vs abstract.

**ASP.NET Core / EF Core:** Controllers vs Minimal APIs · por qué DTOs · service layer/Results Pattern · code-first + migrations · `Include` y loading · **N+1** y `AsNoTracking` · cómo LINQ→SQL · JWT vs roles vs claims · arquitectura por capas.

**Trampa típica:** "¿`IEnumerable` vs `IQueryable`?" → `IQueryable` arma un árbol de expresión que EF traduce a SQL (filtra en la BD); `IEnumerable` filtra en memoria. Confundirlos = traer toda la tabla.

---

## 5. Mapeo desde lo que ya sabes (Laravel / JS → .NET)

| Laravel / JS | ASP.NET Core / C# |
|---|---|
| Controller | Controller / Minimal API endpoint |
| Eloquent ORM | **EF Core** |
| Model | Entity + `DbContext` |
| Migrations | EF Core Migrations |
| Middleware | Middleware (pipeline) |
| Service Container / `app()` | **DI integrado** |
| Form Request validation | DataAnnotations / FluentValidation |
| `.env` / config | `appsettings.json` + `IOptions<T>` |
| `async/await` (JS) | `async/await` (C#) — casi igual |
| `.map/.filter/.reduce` | LINQ `.Select/.Where/.Aggregate` |
| Resource (transformer) | DTO + AutoMapper |

---

## 6. Recursos

- **[U]** cubre todo el backend; síguelo casi completo modulando velocidad.
- **C#:** ciérralo al vuelo conmigo (notas 📝); para la ruta sin prisa, curso de C# o **Microsoft Learn** (gratis, al día con C# 14).
- **SQL:** en tu roadmap aparte.
