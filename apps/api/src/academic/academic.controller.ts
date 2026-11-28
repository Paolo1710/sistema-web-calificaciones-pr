import { Body,Controller,Get,Post,Query,UseGuards } from '@nestjs/common'; import { PrismaService } from '../prisma/prisma.module'; import { JwtAuthGuard } from '../auth/jwt-auth.guard'; import { RolesGuard } from '../auth/roles.guard'; import { Roles } from '../auth/roles.decorator';
@Controller() @UseGuards(JwtAuthGuard,RolesGuard) @Roles('ADMIN') export class AcademicController { constructor(private db:PrismaService){}
@Get('grados') grados(){return this.db.grado.findMany({include:{secciones:true,cursos:true}})}
@Get('cursos') cursos(){return this.db.curso.findMany({include:{grado:true}})}
@Get('matriculas') matriculas(){return this.db.matricula.findMany({include:{alumno:true,seccion:{include:{grado:true}}},orderBy:{fecha:'desc'}})}
@Post('matriculas') matricular(@Body() b:any){return this.db.matricula.create({data:{alumnoId:b.alumnoId,seccionId:b.seccionId,anioLectivo:Number(b.anioLectivo)}})}
@Get('calificaciones') calificaciones(@Query('alumnoId') alumnoId?:string){return this.db.calificacion.findMany({where:alumnoId?{alumnoId}:undefined,include:{alumno:true,asignacion:{include:{curso:true,seccion:true}}},orderBy:{fechaRegistro:'desc'}})}
@Post('calificaciones') async guardarCalificacion(@Body() b:any){if(!['AD','A','B','C'].includes(b.nivel)) throw new Error('Nivel inválido'); return this.db.calificacion.upsert({where:{alumnoId_asignacionId_periodo_competencia:{alumnoId:b.alumnoId,asignacionId:b.asignacionId,periodo:b.periodo,competencia:b.competencia}},create:{alumnoId:b.alumnoId,asignacionId:b.asignacionId,periodo:b.periodo,competencia:b.competencia,nivel:b.nivel,observacion:b.observacion},update:{nivel:b.nivel,observacion:b.observacion}})}
@Get('asistencias') asistencias(@Query('fecha') fecha?:string){return this.db.asistencia.findMany({where:fecha?{fecha:new Date(fecha)}:undefined,include:{alumno:true},orderBy:{fecha:'desc'}})}
@Post('asistencias') asistencia(@Body() b:any){return this.db.asistencia.upsert({where:{alumnoId_fecha:{alumnoId:b.alumnoId,fecha:new Date(b.fecha)}},create:{alumnoId:b.alumnoId,fecha:new Date(b.fecha),estado:b.estado,observacion:b.observacion},update:{estado:b.estado,observacion:b.observacion}})}
@Get('tareas') tareas(){return this.db.tarea.findMany({include:{asignacion:{include:{curso:true,seccion:true}},entregas:true},orderBy:{createdAt:'desc'}})}
@Post('tareas') tarea(@Body() b:any){return this.db.tarea.create({data:{asignacionId:b.asignacionId,titulo:b.titulo,descripcion:b.descripcion,fechaEntrega:b.fechaEntrega?new Date(b.fechaEntrega):undefined}})}
@Get('comunicados') comunicados(){return this.db.comunicado.findMany({where:{publicado:true},orderBy:{createdAt:'desc'}})}
@Post('comunicados') comunicado(@Body() b:any){return this.db.comunicado.create({data:{titulo:b.titulo,contenido:b.contenido}})}
}