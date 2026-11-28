import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { PrismaModule } from './prisma/prisma.module';
import { AlumnosModule } from './alumnos/alumnos.module';
@Module({ imports: [ConfigModule.forRoot({ isGlobal: true }), PrismaModule, AlumnosModule] })
export class AppModule {}
