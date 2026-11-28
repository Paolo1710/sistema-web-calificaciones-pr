import { Injectable } from '@nestjs/common'; import { PrismaService } from '../prisma/prisma.module';
@Injectable() export class AlumnosService { constructor(private prisma:PrismaService){}
 findAll(){return this.prisma.alumno.findMany({orderBy:{apellidos:'asc'}});}
 create(data:{codigo:string;nombres:string;apellidos:string;direccion?:string}){return this.prisma.alumno.create({data});}
 update(id:string,data:any){return this.prisma.alumno.update({where:{id},data});}
}