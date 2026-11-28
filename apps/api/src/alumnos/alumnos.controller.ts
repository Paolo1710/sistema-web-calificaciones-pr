import { Body,Controller,Get,Param,Patch,Post,UseGuards } from '@nestjs/common'; import { IsOptional,IsString,MinLength } from 'class-validator'; import { JwtAuthGuard } from '../auth/jwt-auth.guard'; import { RolesGuard } from '../auth/roles.guard'; import { Roles } from '../auth/roles.decorator'; import { AlumnosService } from './alumnos.service';
class CreateAlumnoDto { @IsString() @MinLength(2) codigo:string; @IsString() @MinLength(2) nombres:string; @IsString() @MinLength(2) apellidos:string; @IsOptional() @IsString() direccion?:string; }
@Controller('alumnos') @UseGuards(JwtAuthGuard,RolesGuard) @Roles('ADMIN') export class AlumnosController { constructor(private service:AlumnosService){}
@Get() findAll(){return this.service.findAll();}
@Post() create(@Body() dto:CreateAlumnoDto){return this.service.create(dto);}
@Patch(':id') update(@Param('id') id:string,@Body() body:any){return this.service.update(id,body);}
}