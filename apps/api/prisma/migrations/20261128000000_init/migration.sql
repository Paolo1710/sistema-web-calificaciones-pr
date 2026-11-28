-- Initial PostgreSQL schema for the academic management system.
CREATE TYPE "Role" AS ENUM ('ADMIN','DOCENTE','PADRE');
CREATE TYPE "EstadoRegistro" AS ENUM ('ACTIVO','INACTIVO');
CREATE TYPE "NivelLogro" AS ENUM ('AD','A','B','C');
CREATE TYPE "EstadoAsistencia" AS ENUM ('PRESENTE','TARDANZA','FALTA','JUSTIFICADA');

CREATE TABLE "User" (
  "id" TEXT NOT NULL,
  "nombre" TEXT NOT NULL,
  "email" TEXT NOT NULL,
  "passwordHash" TEXT NOT NULL,
  "role" "Role" NOT NULL DEFAULT 'DOCENTE',
  "estado" "EstadoRegistro" NOT NULL DEFAULT 'ACTIVO',
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

CREATE TABLE "Alumno" (
  "id" TEXT NOT NULL,
  "codigo" TEXT NOT NULL,
  "nombres" TEXT NOT NULL,
  "apellidos" TEXT NOT NULL,
  "fechaNacimiento" TIMESTAMP(3),
  "direccion" TEXT,
  "estado" "EstadoRegistro" NOT NULL DEFAULT 'ACTIVO',
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "Alumno_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Alumno_codigo_key" ON "Alumno"("codigo");

CREATE TABLE "Grado" (
  "id" TEXT NOT NULL,
  "nombre" TEXT NOT NULL,
  "nivel" TEXT NOT NULL DEFAULT 'Primaria',
  CONSTRAINT "Grado_pkey" PRIMARY KEY ("id")
);
CREATE TABLE "Docente" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "telefono" TEXT,
  CONSTRAINT "Docente_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Docente_userId_key" ON "Docente"("userId");
CREATE TABLE "Padre" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "telefono" TEXT,
  CONSTRAINT "Padre_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Padre_userId_key" ON "Padre"("userId");

CREATE TABLE "Seccion" (
  "id" TEXT NOT NULL,
  "nombre" TEXT NOT NULL,
  "gradoId" TEXT NOT NULL,
  CONSTRAINT "Seccion_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Seccion_nombre_gradoId_key" ON "Seccion"("nombre","gradoId");

CREATE TABLE "Matricula" (
  "id" TEXT NOT NULL,
  "alumnoId" TEXT NOT NULL,
  "seccionId" TEXT NOT NULL,
  "anioLectivo" INTEGER NOT NULL,
  "fecha" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "estado" "EstadoRegistro" NOT NULL DEFAULT 'ACTIVO',
  CONSTRAINT "Matricula_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Matricula_alumnoId_anioLectivo_key" ON "Matricula"("alumnoId","anioLectivo");

CREATE TABLE "Curso" (
  "id" TEXT NOT NULL,
  "nombre" TEXT NOT NULL,
  "gradoId" TEXT NOT NULL,
  CONSTRAINT "Curso_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "Asignacion" (
  "id" TEXT NOT NULL,
  "cursoId" TEXT NOT NULL,
  "seccionId" TEXT NOT NULL,
  "docenteId" TEXT NOT NULL,
  "anioLectivo" INTEGER NOT NULL,
  CONSTRAINT "Asignacion_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "AlumnoPadre" (
  "alumnoId" TEXT NOT NULL,
  "padreId" TEXT NOT NULL,
  "parentesco" TEXT NOT NULL DEFAULT 'Apoderado',
  CONSTRAINT "AlumnoPadre_pkey" PRIMARY KEY ("alumnoId","padreId")
);

CREATE TABLE "Calificacion" (
  "id" TEXT NOT NULL,
  "alumnoId" TEXT NOT NULL,
  "asignacionId" TEXT NOT NULL,
  "periodo" TEXT NOT NULL,
  "competencia" TEXT NOT NULL,
  "nivel" "NivelLogro" NOT NULL,
  "observacion" TEXT,
  "fechaRegistro" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "Calificacion_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Calificacion_alumnoId_asignacionId_periodo_competencia_key" ON "Calificacion"("alumnoId","asignacionId","periodo","competencia");

CREATE TABLE "Asistencia" (
  "id" TEXT NOT NULL,
  "alumnoId" TEXT NOT NULL,
  "fecha" TIMESTAMP(3) NOT NULL,
  "estado" "EstadoAsistencia" NOT NULL,
  "observacion" TEXT,
  CONSTRAINT "Asistencia_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "Asistencia_alumnoId_fecha_key" ON "Asistencia"("alumnoId","fecha");

CREATE TABLE "Tarea" (
  "id" TEXT NOT NULL,
  "asignacionId" TEXT NOT NULL,
  "titulo" TEXT NOT NULL,
  "descripcion" TEXT,
  "fechaEntrega" TIMESTAMP(3),
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "Tarea_pkey" PRIMARY KEY ("id")
);
CREATE TABLE "TareaEntrega" (
  "id" TEXT NOT NULL,
  "tareaId" TEXT NOT NULL,
  "alumnoId" TEXT NOT NULL,
  "comentario" TEXT,
  "entregadoAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "TareaEntrega_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "TareaEntrega_tareaId_alumnoId_key" ON "TareaEntrega"("tareaId","alumnoId");

CREATE TABLE "Comunicado" (
  "id" TEXT NOT NULL,
  "titulo" TEXT NOT NULL,
  "contenido" TEXT NOT NULL,
  "publicado" BOOLEAN NOT NULL DEFAULT true,
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "Comunicado_pkey" PRIMARY KEY ("id")
);

ALTER TABLE "Docente" ADD CONSTRAINT "Docente_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Padre" ADD CONSTRAINT "Padre_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Seccion" ADD CONSTRAINT "Seccion_gradoId_fkey" FOREIGN KEY ("gradoId") REFERENCES "Grado"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Matricula" ADD CONSTRAINT "Matricula_alumnoId_fkey" FOREIGN KEY ("alumnoId") REFERENCES "Alumno"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Matricula" ADD CONSTRAINT "Matricula_seccionId_fkey" FOREIGN KEY ("seccionId") REFERENCES "Seccion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Curso" ADD CONSTRAINT "Curso_gradoId_fkey" FOREIGN KEY ("gradoId") REFERENCES "Grado"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Asignacion" ADD CONSTRAINT "Asignacion_cursoId_fkey" FOREIGN KEY ("cursoId") REFERENCES "Curso"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Asignacion" ADD CONSTRAINT "Asignacion_seccionId_fkey" FOREIGN KEY ("seccionId") REFERENCES "Seccion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Asignacion" ADD CONSTRAINT "Asignacion_docenteId_fkey" FOREIGN KEY ("docenteId") REFERENCES "Docente"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "AlumnoPadre" ADD CONSTRAINT "AlumnoPadre_alumnoId_fkey" FOREIGN KEY ("alumnoId") REFERENCES "Alumno"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "AlumnoPadre" ADD CONSTRAINT "AlumnoPadre_padreId_fkey" FOREIGN KEY ("padreId") REFERENCES "Padre"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Calificacion" ADD CONSTRAINT "Calificacion_alumnoId_fkey" FOREIGN KEY ("alumnoId") REFERENCES "Alumno"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Calificacion" ADD CONSTRAINT "Calificacion_asignacionId_fkey" FOREIGN KEY ("asignacionId") REFERENCES "Asignacion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Asistencia" ADD CONSTRAINT "Asistencia_alumnoId_fkey" FOREIGN KEY ("alumnoId") REFERENCES "Alumno"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Tarea" ADD CONSTRAINT "Tarea_asignacionId_fkey" FOREIGN KEY ("asignacionId") REFERENCES "Asignacion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "TareaEntrega" ADD CONSTRAINT "TareaEntrega_tareaId_fkey" FOREIGN KEY ("tareaId") REFERENCES "Tarea"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "TareaEntrega" ADD CONSTRAINT "TareaEntrega_alumnoId_fkey" FOREIGN KEY ("alumnoId") REFERENCES "Alumno"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
