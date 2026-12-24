<div align="center">
  <img src="./logo.svg" alt="FinanCity Logo" width="120" height="120" />
  
  # FinanCity

  **Aprende a manejar tu dinero construyendo tu futuro.** <br> Un juego educativo de simulación financiera (PWA) con arquitectura monorepo.
  
  <p align="center">
    <img src="https://img.shields.io/badge/ESTADO-MVP_COMPLETO-emerald?style=for-the-badge" alt="Estado" />
    <img src="https://img.shields.io/badge/TYPESCRIPT-ES2022-f7df1e?style=for-the-badge&logo=typescript&logoColor=black" alt="TypeScript" />
    <img src="https://img.shields.io/badge/REACT-19-61dafb?style=for-the-badge&logo=react&logoColor=black" alt="React" />
    <img src="https://img.shields.io/badge/VITE-8-646cff?style=for-the-badge&logo=vite&logoColor=white" alt="Vite" />
    <img src="https://img.shields.io/badge/EXPRESS-4-000000?style=for-the-badge&logo=express&logoColor=white" alt="Express" />
    <img src="https://img.shields.io/badge/PRISMA-5-2d3748?style=for-the-badge&logo=prisma&logoColor=white" alt="Prisma" />
    <img src="https://img.shields.io/badge/MYSQL-8.4-4479a1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL" />
    <img src="https://img.shields.io/badge/licencia-MIT-yellow?style=for-the-badge" alt="Licencia MIT" />
    <img src="https://img.shields.io/github/last-commit/Luiss2080/Financity?style=flat-square" alt="Último commit" />
    <img src="https://img.shields.io/badge/PRs-bienvenidos-brightgreen?style=flat-square" alt="PRs bienvenidos" />
  </p>

  [Inicio rápido](#-inicio-rápido) · [Características](#-características) · [Arquitectura](#️-arquitectura) · [Pruebas](#-pruebas) · [Limitaciones](#-lo-que-todavía-no-existe) · [Contribuir](#-contribuir)

</div>

**FinanCity** es un simulador financiero educativo de nueva generación que rechaza las aburridas clases de economía tradicional. Te pone al mando de una vida virtual donde cada mes debes tomar decisiones: trabajar, estudiar, pagar deudas, hacer mercado e intentar construir un fondo de ahorros sólido frente a las eventualidades de la vida.

> **Aviso:** Este es el MVP (Versión 1.0) construido rigurosamente bajo *Spec-Driven Development (SDD)* y *Test-Driven Development (TDD)*.

---

## 🎬 Vista rápida

Web y API corridas en local con una base de datos compatible con MySQL y un jugador ficticio:

<table>
  <tr>
    <td align="center" width="50%"><a href="docs/screenshots/portada.png"><img src="docs/screenshots/portada.png" width="440" alt="Portada de FinanCity con el botón Jugar gratis y una tarjeta de ejemplo" /></a><br /><sub>Portada</sub></td>
    <td align="center" width="50%"><a href="docs/screenshots/mapa-ciudad.png"><img src="docs/screenshots/mapa-ciudad.png" width="440" alt="Mapa de la ciudad con casa, trabajo, banco, universidad, inversiones y tienda" /></a><br /><sub>Mapa de la ciudad</sub></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="docs/screenshots/mi-casa.png"><img src="docs/screenshots/mi-casa.png" width="440" alt="Pantalla Mi Casa con patrimonio, ingresos, presupuesto y distribución mensual" /></a><br /><sub>Mi Casa: presupuesto y distribución mensual</sub></td>
    <td align="center" width="50%"><a href="docs/screenshots/bolsa-empleo.png"><img src="docs/screenshots/bolsa-empleo.png" width="440" alt="Bolsa de empleo con salarios y experiencia requerida" /></a><br /><sub>Bolsa de empleo</sub></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="docs/screenshots/banco-prestamos.png"><img src="docs/screenshots/banco-prestamos.png" width="440" alt="Simulador de créditos con cuota, intereses y total" /></a><br /><sub>Banco: simulador de créditos</sub></td>
    <td align="center" width="50%"><a href="docs/screenshots/universidad.png"><img src="docs/screenshots/universidad.png" width="440" alt="Universidad con cursos, costo, duración y experiencia" /></a><br /><sub>Universidad: cursos y recompensas</sub></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="docs/screenshots/crear-jugador.png"><img src="docs/screenshots/crear-jugador.png" width="440" alt="Formulario Crea tu jugador con nombre, objetivo principal y botón Empezar el juego" /></a><br /><sub>Crear jugador</sub></td>
    <td align="center" width="50%"><a href="docs/screenshots/banco-movil.png"><img src="docs/screenshots/banco-movil.png" width="260" alt="Simulador de créditos en una pantalla móvil" /></a><br /><sub>El banco en móvil</sub></td>
  </tr>
</table>

## ✨ Características

- 📈 **Motor Económico (Regla 50/30/20)**: Clasifica la salud financiera del jugador en tiempo real.
- 🏦 **Sistema Bancario**: Préstamos amortizables con tasas de interés realistas.
- 🎓 **Educación y Empleo**: Escalabilidad laboral condicionada a los puntos de experiencia (XP).
- 🕒 **Motor de Turnos**: Procesamiento mensual centralizado en transacciones SQL seguras.
- 🎯 **Motor Lúdico**: Misiones automatizadas que recompensan el buen comportamiento financiero.
- 📱 **Soporte Offline (PWA)**: La web se compila con `vite-plugin-pwa` (manifiesto y service worker que guarda la interfaz). Las acciones que usan la API (crear jugador, empleo, cursos, préstamos y avanzar mes) necesitan conexión: la sincronización de turnos sin conexión todavía no está implementada.

## 🏗️ Arquitectura

El proyecto emplea **Turborepo** para orquestar sus paquetes, forzando una estricta separación de responsabilidades:

| Paquete | Rol | Tecnologías |
| :--- | :--- | :--- |
| `apps/web` | **Frontend** | React, Vite, Tailwind v4, Zustand, VitePWA |
| `backend` | **API REST** | Node.js, Express, Prisma ORM |
| `packages/core` | **Lógica de Negocio** | Clases puras de TypeScript (Engines), TDD (Jest) |

<details>
<summary>📂 <b>Ver estructura de carpetas</b></summary>

```text
Financity/
├── apps/
│   └── web/                # SPA + PWA
├── backend/                # API 
├── packages/
│   ├── core/               # Lógica Matemática Pura (independiente de React/Express)
│   ├── eslint-config/      
│   └── typescript-config/  
├── docs/                   # Especificaciones Formales
└── turbo.json              # Orquestación de scripts
```
</details>

La especificación completa está en [docs/FULL_SPEC.md](docs/FULL_SPEC.md).

## 🚀 Inicio rápido

### Requisitos Mínimos

| Requisito | Versión |
| :--- | :--- |
| **Node.js** | 18 o superior |
| **npm** | 9.x o superior |
| **MySQL** | 8.0+ |

### Instalación en 4 Pasos

1. **Instala las dependencias:**
   ```bash
   npm install
   ```

2. **Configura el entorno del Backend:**
   Crea `backend/.env` a partir del archivo de ejemplo (o edítalo si ya existe) y ajusta las credenciales de tu base de datos local.
   ```bash
   cp backend/.env.example backend/.env
   ```
   ```env
   DATABASE_URL="mysql://usuario:clave@localhost:3306/financity"
   PORT=3000
   ```

3. **Migra la Base de Datos:**
   Prepara las tablas e inyecta la lógica de Prisma.
   ```bash
   cd backend
   npx prisma db push
   npx prisma generate
   cd ..
   ```

4. **Compila y Levanta el Ecosistema:**
   Compila el `core` y levanta la web y la API a la vez con Turborepo.
   ```bash
   npm run build --workspace=core
   npm run dev   # web y API
   ```

> La API escuchará en el puerto **3000** y la Web en el de Vite **(5173)**. Si solo necesitas una de las dos, usa `npm run dev --workspace=backend` o `npm run dev --workspace=web`. Si vuelves a compilar el `core`, reinicia la web con `npm run dev --workspace=web -- --force` para que Vite tome los cambios.

## 🧪 Pruebas

El núcleo ha sido construido usando **TDD**. Garantizamos que las simulaciones matemáticas y el cálculo del motor no tienen desvíos, y que la API REST interactúa correctamente con la Base de Datos.

| Módulo | Comando de Prueba | Resultado en local |
| :--- | :--- | :--- |
| `packages/core` | `npm run test` (en core) | ✅ 20 tests unitarios pasan |
| `backend` | `npm run test` (en backend) | ✅ 4 tests E2E pasan |
| **Global** | `npm run test` (en raíz) | ✅ 24 tests pasan exitosamente |

> El repositorio no tiene un workflow de integración continua. Las pruebas del `backend` necesitan una base de datos MySQL accesible.

Para ejecutar todas las pruebas a nivel global:
```bash
npm run test
```

## 🔒 Seguridad

- El registro guarda la contraseña con hash `scrypt` y la respuesta no la incluye.
- **La API no pide autenticación**: úsala solo en local y con datos inventados hasta agregar el inicio de sesión.
- Las cuentas creadas antes de este cambio conservan la contraseña en texto plano: vuelve a crear la base local.
- CORS acepta cualquier origen.
- El repositorio versiona `backend/.env` con una conexión de ejemplo local. Antes de poner datos reales, sácalo del control de versiones y usa `backend/.env.example`.
- Los problemas de seguridad se informan según la [política de seguridad](SECURITY.md).

## 🚧 Lo que todavía no existe

- **Mi Casa usa datos locales:** muestra un perfil de ejemplo en memoria, no el jugador guardado en la base de datos.
- **Inversiones y Tienda** aparecen en el mapa, pero todavía no tienen pantalla.
- La URL de la API (`http://localhost:3000`) está fija en el código de la web.

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Leé la [guía de contribución](CONTRIBUTING.md) y el [código de conducta](CODE_OF_CONDUCT.md) antes de abrir un PR. Para bugs o ideas usá las [plantillas de issues](../../issues/new/choose); los problemas de seguridad se reportan según la [política de seguridad](SECURITY.md).

## 📄 Licencia

Distribuido bajo la licencia **MIT**. Ver [`LICENSE`](LICENSE).

<div align="center">
  <sub>Hecho por <a href="https://github.com/Luiss2080">Luiss2080</a> · simulador financiero educativo con React, Express y Prisma</sub>
</div>
