import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { PrismaModule } from './prisma/prisma.module';
import { AlumnosModule } from './alumnos/alumnos.module';
import { AuthModule } from './auth/auth.module';
import { AcademicModule } from './academic/academic.module';
import { AdminModule } from './admin/admin.module';
import { ReportsModule } from './reports/reports.module';
import { ParentModule } from './parent/parent.module';
import { TeacherModule } from './teacher/teacher.module';
@Module({imports:[ConfigModule.forRoot({isGlobal:true}),PrismaModule,AuthModule,AlumnosModule,AcademicModule,AdminModule,ReportsModule,ParentModule,TeacherModule]})
export class AppModule {}