import { Body,Controller,Get,Post,UseGuards } from '@nestjs/common'; import { IsString,MinLength } from 'class-validator'; import { PrismaService } from '../prisma/prisma.module'; import { JwtAuthGuard } from '../auth/jwt-auth.guard';
class AnnouncementDto { @IsString() @MinLength(3) titulo:string; @IsString() @MinLength(3) contenido:string; }
@Controller('comunicados') @UseGuards(JwtAuthGuard) export class AnnouncementsController {constructor(private db:PrismaService){}
@Get() list(){return this.db.comunicado.findMany({where:{publicado:true},orderBy:{createdAt:'desc'}});}
@Post() create(@Body() b:AnnouncementDto){return this.db.comunicado.create({data:{titulo:b.titulo,contenido:b.contenido}});}
}