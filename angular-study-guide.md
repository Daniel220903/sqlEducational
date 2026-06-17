# Plan de Estudio: Angular Moderno — Roadmap por Tema (100% Max) + Proyecto Mundial 2026

> Meta: en 40h (4 días × 10h) defender **Angular moderno con Signals** en una entrevista.
> Modo: **desarrollas TODO lo que ves** y lo vuelcas en un proyecto del **Mundial 2026**.
> Enfoque: **desarrollo puro**. Sin pruebas unitarias.

**Curso único: [MAX] *Angular - The Complete Guide* (Maximilian Schwarzmüller).** Cubre todo en versión moderna (standalone, Signals, zoneless, v21+).

**Leyenda:** 🔨 desarróllalo en tu proyecto · ⏩ a 1.5–2x · ⛔ sáltalo.

> ⚠️ **AVISO CRÍTICO sobre este curso:** tiene una **mitad moderna** (la que sigues, desde el inicio hasta el módulo de *Deployment / SSR & SSG*) y una **mitad LEGACY** que empieza en la lección *"About The Rest Of This Course"* → es el curso viejo en Angular 4–9 (proyecto "Recipe Book"). **NO veas la mitad legacy:** repite todo en estilo antiguo (`NgModule`) y solo confunde. Todo lo de este roadmap está en la mitad moderna.

> 💡 **Cómo reforzar:** roadmap organizado **por tema**. Cuando te atores desarrollando, vas al tema, ves esas clases, y si sigues con dudas me preguntas y reforzamos **tema a tema**.

---

## 0. La idea que organiza todo

Angular tiene dos caras: **clásico** (`NgModule`, RxJS pesado, Zone.js) y **moderno** (standalone, **Signals**, `@if`/`@for`, `inject()`, zoneless). Tu meta es venderte como moderno, pero lo moderno **se apoya** en lo clásico: Signals no reemplaza a RxJS ni a DI, los complementa.

Frase para la entrevista: *"Vengo de React/TS. Aprendí Angular con las prácticas modernas —standalone, Signals, zoneless— y manejo los fundamentos clásicos (RxJS, DI, Reactive Forms)."*

---

## 1. ROADMAP POR TEMA (clase por clase, todo [MAX] moderno)

### T1 · Setup, CLI y estructura
- Creating A New Angular Project (7:42)
- Setting Up An Angular Development Environment (4:48)
- A New Starting Project & Analyzing The Project Structure (7:46)
- Managing & Creating Components with the Angular CLI (4:28)

### T2 · Componentes y templates
- Understanding Components & How Content Ends Up On The Screen (6:17)
- 🔨 Creating a First Custom Component (6:08)
- Configuring / Using the Custom Component (6:42 / 6:08)
- Storing Data in a Component Class (3:54)
- Outputting Dynamic Content with String Interpolation (2:30)

### T3 · Data binding
- Property Binding & Outputting Computed Values (4:37)
- Attribute Binding (1:05) · Using Getters For Computed Values (3:29)
- 🔨 Listening to Events with Event Binding (4:04)
- Managing State & Changing Data (3:06)
- Dynamic CSS Styling with Class Bindings (4:36)

### T4 · Signals  ← tu sello de "moderno"
- A Look Behind The Scenes Of Angular's Change Detection Mechanism (2:06)
- 🔨 Introducing Signals (12:52)
- 🔨 Using Signal Inputs (13:59)
- 🔨 Making Sense of Signal Effects (5:28) + Signal Effects Cleanup Functions (0:21)
- Updating Signal Values (4:50) · Revisiting Inputs & Signals (5:00)

### T5 · Inputs / Outputs (props y eventos)
- Defining Component Inputs (8:17) + Required & Optional Inputs (2:56)
- 🔨 Working with Outputs & Emitting Data (6:58)
- 🔨 Using the output() Function (6:12)
- Accepting Objects As Inputs & Adding Appropriate Typings (4:46)
- Cross-Component Communication & State Management (6:13)

### T6 · Control flow (`@if`/`@for`/`@switch`)
- 🔨 Outputting List Content (5:33) · 🔨 Outputting Conditional Content (4:26)
- A Closer Look At Template For Loops (5:53)
- Legacy Angular: Using ngFor & ngIf (5:21) ← reconocer código viejo

### T7 · Two-way binding
- Using Directives & Two-Way-Binding (10:46) · Signals & Two-Way-Binding (2:19)
- Setting Up Custom Two-Way Binding (8:54) + An Easier Way... (3:53)

### T8 · Content projection
- 🔨 Content Projection with ng-content (6:47)
- ⛔ Salta: multiple slots / fallbacks / multi-element (avanzado)

### T9 · Lifecycle hooks
- Introducing the Component Lifecycle: ngOnInit (4:02) + Implementing Lifecycle Interfaces (3:11)
- 🔨 Component Lifecycle - A Deep Dive (15:16)
- Component Cleanup with ngOnDestroy (4:07) + DestroyRef (2:47)

### T10 · Template refs y ViewChild
- Working with Template Variables (7:13)
- 🔨 Getting Access to Template Elements via ViewChild (9:27)
- Using The viewChild Signal Function (6:22) · ViewChild vs ContentChild (6:58)

### T11 · Directivas
- Understanding Directives (2:57)
- Analyzing a Built-in Attribute Directive: ngModel (5:41) · Structural Directive: ngIf (6:29)
- 🔨 Getting Started with Custom Directives (8:10)
- Working with Inputs in Custom Directives (8:51)
- Building a Custom Structural Directive (8:22) · Host Directives & Composition (7:59)

### T12 · Pipes
- Making Sense of Pipes (2:55) + Using Built-in Pipes (2:56)
- 🔨 Building a First Custom Pipe (5:57) + Accepting Parameters in Custom Pipes (5:56)
- Pure & Impure Pipes (1:44)

### T13 · Services y Dependency Injection  ← pilar de entrevista
- 🔨 Getting Started with Services (6:15)
- 🔨 Getting Started with Dependency Injection (8:02)
- Using The Alternative Dependency Injection Syntax (5:27) ← `inject()`
- Outsourcing & Reusing Logic with Services (10:55)
- Angular Has Multiple Injectors! (4:23) · There Are Multiple Ways Of Providing a Service (4:16)
- Providing Services via the Element Injector (3:16) + Understanding the Element Injector's Behavior (3:44)
- 🔨 Injecting Services Into Services (5:26)
- Using Custom DI Tokens & Providers (8:27) · Injecting Other Values (NOT Services) (10:25)

### T14 · RxJS y Observables  ← lo más difícil para devs de React
- What Are Observables & What Is RxJS? (1:07)
- 🔨 Creating & Using an Observable (9:17)
- 🔨 Working with RxJS Operators (5:34)
- Signals vs Observables (6:00)
- 🔨 Converting Observables To Signals (4:53) ← `toSignal()` (suena muy bien en entrevista)
- Converting Signals To Observables (3:49) ← `toObservable()`
- ⏩ Deep Dive: Creating & Using A Custom Observable From Scratch (12:24) (opcional)
- 📝 `Subject`/`BehaviorSubject` los ves en T19 ("Triggering Change Detection... RxJS Subjects").

### T15 · HTTP (HttpClient + Interceptors)
- How To Connect Angular Apps To A Backend (4:02)
- 🔨 Getting Started with Angular's Http Client (4:23) [usa `provideHttpClient()`]
- 🔨 Sending a GET Request To Fetch Data (7:53)
- Transforming & Using Response Data (2:51) · Showing a Loading Fallback (3:11)
- 🔨 Handling HTTP Errors (10:45)
- 🔨 Sending Data To A Backend (7:09)
- 🔨 Outsourcing HTTP Request Logic Into A Service (8:57)
- Managing HTTP-loaded Data via a Service (4:53)
- 🔨 Introducing HTTP Interceptors (6:57) + HTTP Response Interceptors (3:02)

### T16 · Reactive Forms
- Template-driven vs Reactive Forms (2:53) ← entender la distinción
- 🔨 Reactive Forms: Getting Started (5:18)
- Syncing Reactive Form Definition & Template (3:36)
- 🔨 Handling Form Submission (Reactive Forms) (3:15)
- 🔨 Adding Validators To Reactive Forms (6:35)
- 🔨 Building Custom Validators (5:21) · Creating & Using Async Validators (3:54)
- Connecting & Registering Inputs For A Complex Form (8:58)
- Working with Nested Form Groups (5:29) · 🔨 Working with Form Arrays (4:44)
- Creating Multi-Input Validators / Form Group Validators (7:50)
- ⏩ Toda la parte "TD:" (Template-driven) acelérala: basta saber que existe.

### T17 · Routing + Guards/Resolvers
- What Is Routing? (2:35)
- 🔨 Enabling Routing & Adding a First Route (6:15) + Rendering Routes (3:34) + Registering Multiple Routes (3:14)
- 🔨 Adding Links The Right Way (5:50) + Styling Active Navigation Links (2:53)
- 🔨 Setting Up & Navigating To Dynamic Routes (7:23)
- Extracting Dynamic Route Parameters via Inputs (5:33)
- Working with Nested Routes (5:30)
- Adding A "Not Found" Route (1:46) + Redirecting Users (5:09)
- Setting Query Parameters (5:35) + Extracting Query Parameters via Inputs (3:16)
- Resolving Route-related Dynamic Data (11:22) ← resolvers
- 🔨 Introducing Route Guards (9:18) · Making Sense of The CanDeactivate Guard (4:56)

### T18 · Lazy Loading y Deferrable Views (`@defer`)
- What Is Lazy Loading / Code Splitting? (1:36)
- 🔨 Introducing + Implementing Route-based Lazy Loading (2:49 / 8:14)
- Lazy Loading Entire Route Groups (5:19)
- 🔨 Introducing Deferrable Views (3:09) + Defer Loading Until Viewport Visibility (3:47)
- Deferrable Views: Using Other Triggers (1:36) + Prefetching (1:59)

### T19 · Change Detection, OnPush, async pipe, Zoneless, Subjects  ← tema estrella de entrevistas
- 🔨 Understanding How Angular Performs Change Detection (4:44)
- Avoiding Zone Pollution (5:18)
- 🔨 Using the OnPush Strategy (3:21) + Understanding the OnPush Strategy (8:37)
- 🔨 Working with OnPush & Signals (2:13) + Using Signals for Sharing Data Across Components (4:11)
- 🔨 Triggering Change Detection Manually & Using RxJS Subjects (11:01) ← `Subject`/`BehaviorSubject`
- 🔨 Introducing The async Pipe (4:32)
- 🔨 Going Zoneless! (12:58)

### 🟡 Refuerzo opcional (solo si sobra tiempo o el proyecto lo pide)
- **NgRx** [MAX, en la mitad legacy]: What Is NgRx? → reducers → store → actions → selectors → effects. (También está en el curso de 6 días si prefieres una toma más reciente.)
- **SSR / SSG** [MAX moderno]: Server-side Rendering Introduction → Setting Up SSR → SSG. Útil si el proyecto usa SSR.
- **Authentication** [MAX legacy]: flujo de login/token/guard (conceptos válidos aunque grabado viejo).

---

## 2. Cronograma de 4 días (qué temas cada día)

10h/día alternando ver ↔ 🔨 desarrollar. El roadmap de arriba es el detalle; esto es el orden de ataque.

- **Día 1 — Fundamentos:** T1, T2, T3, T4 (intro), T5, T6, T7, T8. 🔨 Arranca el proyecto: lista de partidos con `@for`, `MatchCard` con `input()`/`output()`.
- **Día 2 — Componentes + DI a fondo:** T9, T10, T11, T12, T13 (completo), T4 (effects). 🔨 Service con signals + `computed()` para la tabla de un grupo; una directiva custom.
- **Día 3 — Reactivo y datos:** T14 (RxJS), T15 (HTTP), T16 (Reactive Forms). 🔨 Carga de datos por HttpClient (`toSignal`/`async`) + form reactivo de predicción con validación.
- **Día 4 — Navegación + performance + cierre:** T17 (Routing+Guards), T18 (Lazy/`@defer`), T19 (Change Detection/Zoneless). 🔨 Cerrar el proyecto + repaso de entrevista (sección 4).

Día 4 es intenso pero T18 es corto y T17/T19 se complementan. Si vas justo, mueve T18 al refuerzo.

---

## 3. Proyecto final: "Mundial 2026 Tracker"

Una sola app donde apliques **todos** los temas. Contexto real (se juega ahora): **48 selecciones, 12 grupos (A–L) de 4, 104 partidos**; clasifican los 2 primeros de cada grupo + los 8 mejores terceros.

**Modelo:** `Team` (nombre, grupo, bandera), `Match` (local, visitante, marcador, fecha, estado), `Standing` (PJ, G, E, P, GF, GC, DIF, PTS).

**Features → temas:**
- Lista de grupos/partidos con `@for`/`@if` → **T2, T6**
- `MatchCard`/`TeamCard` (hijo) con `input()`/`output()` → **T5**
- **Service con signals**; `computed()` que calcula la **tabla de cada grupo** y los **8 mejores terceros** → **T4, T13** (¡el caso estrella!)
- Datos por **HttpClient** desde un **mock (Mockoon o JSON estático)** con los 48 equipos/12 grupos; opcional API real (API-Football / football-data.org), con `toSignal()`/`async` → **T14, T15**
- Form reactivo: **predicción de marcador** con validación (custom validator: marcador válido) → **T16**
- Rutas: grupos → detalle de grupo → equipo/partido, con **lazy loading** y `@defer` para cargas pesadas → **T17, T18**
- Pipes: fecha/hora del partido + pipe custom de estado (Próximo / En vivo / Jugado) → **T12**
- `OnPush`/zoneless en la lista → **T19**
- Directiva custom: resaltar al líder del grupo → **T11**
- (Opcional) **NgRx** para el estado global del torneo → refuerzo

**Regla de oro:** cada clase con 🔨 la replicas **en este proyecto**, no en el demo del curso. Terminas con tu app del Mundial para mostrar y comentar en la entrevista.

> Empieza con datos **mock** (JSON con grupos/equipos, sin API keys). Si quieres datos del torneo en vivo, conectas una API de fútbol después.

---

## 4. Temas de entrevista (checklist)

Alta: Angular vs React · tipos de binding · **DI** (jerarquía, por qué) · **Observables vs Promises** y operadores (`switchMap` vs `mergeMap`) · `Subject` vs `BehaviorSubject` · lifecycle hooks · **change detection** (Default/OnPush/zoneless) · **Signals** (vs RxJS, `toSignal`/`toObservable`) · Reactive vs Template forms · lazy loading / `@defer` · `async` pipe.

Media: standalone vs NgModules · pure vs impure pipes · guards/resolvers · interceptors · content projection · custom/async validators · form arrays · evitar fugas de memoria (`takeUntilDestroyed`).

**Trampa típica (React dev):** "¿estado compartido?" → **un service inyectado** (signal o `BehaviorSubject`), no context ni store externo por default.

---

## 5. Mapeo mental React → Angular

| React | Angular |
|-------|---------|
| Componente funcional | Componente standalone `@Component` |
| JSX | Template con directivas/bindings |
| `props` | `@Input()` / `input()` |
| callback / `onClick` | `@Output()` / `output()`, `(evento)` |
| `useState` | `signal()` |
| `useEffect` | `effect()` o lifecycle hooks |
| `useMemo` | `computed()` |
| `useContext` | **Dependency Injection** |
| `useReducer`/Redux/Zustand | Service con signals, o **NgRx** |
| `useRef` (DOM) | `ViewChild` / `#ref` |
| `React.memo` | `OnPush` / signals |
| React Router | **Angular Router** |
| react-hook-form | **Reactive Forms** |
| `fetch`/axios/react-query | **HttpClient** + RxJS |
| `children` | `ng-content` |
| `{cond && <X/>}` | `@if (cond) { }` |
| `arr.map()` | `@for (x of arr; track x.id) { }` |
| `lazy`/`Suspense` | `@defer`, lazy routes |

**Lo genuinamente nuevo:** Dependency Injection, RxJS/Observables, y el modelo de change detection.

---

## 6. Bajar la incertidumbre

- **Pregunta el formato** de la entrevista (teórica / live coding / take-home).
- **Investiga el stack** (versión de Angular, si usan NgRx) → decide si haces el refuerzo de NgRx.
- **angular.dev** — doc oficial moderna; úsala para aclarar dudas puntuales.
