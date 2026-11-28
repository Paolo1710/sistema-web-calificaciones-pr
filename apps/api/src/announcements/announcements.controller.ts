import { Body,Controller,Get,Post,UseGuards } from '@nestjs/common'; import { IsString,MinLength } from 'class-validator'; import { PrismaService } from '../prisma/prisma.module'; import { JwtAuthGuard } from '../auth/jwt-auth.guard'; import { RolesGuard } from '../auth/roles.guard'; import { Roles } from '../auth/roles.decorator';
class AnnouncementDto { @IsString() @MinLength(3) titulo:string; @IsString() @MinLength(3) contenido:string; }
@Controller('comunicados') @UseGuards(JwtAuthGuard) export class AnnouncementsController {constructor(private db:PrismaService){}
@Get() list(){return this.db.comunicado.findMany({where:{publicado:true},orderBy:{createdAt:'desc'}});}
@UseGuards(JwtAuthGuard,RolesGuard) @Roles('ADMIN','DOCENTE') @Post() create(@Body() b:AnnouncementDto){return this.db.comunicado.create({data:{titulo:b.titulo,contenido:b.contenido}});}
}