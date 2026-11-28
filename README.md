# Sistema web de gestión de calificaciones en primaria

Aplicación para administrar procesos académicos de sexto grado de primaria. Arquitectura: Next.js + TypeScript, NestJS, Prisma y PostgreSQL.

## Requisitos
- Node.js 20 LTS o superior y npm.
- Docker Desktop (recomendado) o PostgreSQL 16.
- Git.

## Instalación local
1. Clonar el repositorio y entrar a la carpeta:
   `git clone https://github.com/Paolo1710/sistema-web-calificaciones-pr.git`
   `cd sistema-web-calificaciones-pr`
2. Instalar dependencias: `npm install`.
3. Copiar `.env.example` como `apps/api/.env` (la API y Prisma leen ese archivo desde la carpeta del backend). Cambiar obligatoriamente `JWT_SECRET` y `SEED_ADMIN_PASSWORD` por valores privados.
4. Iniciar PostgreSQL: `docker compose up -d postgres`.
5. Generar el cliente y crear tablas (desde la raíz del repositorio): `npm run db:generate` y `npm run db:migrate -- --name init`.
6. Crear usuario administrador y datos académicos iniciales: `npm run db:seed`.
7. Iniciar la aplicación: `npm run dev`.
8. Abrir http://localhost:3000. API: http://localhost:3001/api.

## Acceso inicial local
El seed crea el administrador con el correo indicado en `SEED_ADMIN_EMAIL` y contraseña indicada en `SEED_ADMIN_PASSWORD`. Valores de ejemplo del archivo: `admin@colegio.local` / `Cambiar123!`. Son únicamente para desarrollo local: cámbialos antes de usar el sistema y no reutilices estas credenciales en producción.

## Módulos incluidos\n- Administración de usuarios, perfiles docentes y apoderados, estado de cuentas y vínculo apoderado-alumno.\n- Registro de estudiantes, matrícula, grados, secciones, cursos y asignaciones docentes.\n- Espacio docente: cursos asignados, estudiantes, calificaciones por competencia, asistencia y tareas.\n- Portal familiar: estudiantes vinculados, calificaciones, asistencia, tareas, entregas y comunicados.\n- Reportes de resumen, rendimiento, asistencia y alertas por nivel C o inasistencias frecuentes.\n\n## API disponible
- `POST /api/auth/login`: inicia sesión y devuelve JWT.
- `GET/POST /api/alumnos`: lista y registra alumnos (requiere Bearer token).
- `GET /api/grados`, `GET /api/cursos`, `GET/POST /api/matriculas`.
- `GET/POST /api/calificaciones`: registra niveles AD, A, B o C por competencia.
- `GET/POST /api/asistencias`: consulta y registra asistencia.
- `GET/POST /api/tareas`: consulta y crea tareas.
- `GET/POST /api/comunicados`: consulta y publica comunicados.

## Antes de producción
Este repositorio contiene una primera versión funcional en desarrollo, no una instalación certificada para producción. Antes de incorporar datos reales de menores se debe: desplegar con HTTPS, definir un secreto JWT seguro, cambiar credenciales, configurar copias de seguridad y restauración, restringir red y CORS, implementar permisos detallados por rol y propiedad del alumno, registrar auditoría, revisar privacidad y consentimiento, y ejecutar pruebas funcionales/de seguridad. El usuario administrador inicial tiene privilegios amplios. No publicar archivos `.env`.

## Tecnologías
- Frontend: Next.js 14, React 18, Bootstrap 5.
- Backend: NestJS 10, JWT, bcrypt.
- Datos: PostgreSQL 16, Prisma 6.
