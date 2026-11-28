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
import { AnnouncementsModule } from './announcements/announcements.module';
@Module({imports:[ConfigModule.forRoot({isGlobal:true,envFilePath:['apps/api/.env','.env']}),PrismaModule,AuthModule,AlumnosModule,AcademicModule,AdminModule,ReportsModule,ParentModule,TeacherModule,AnnouncementsModule]})
export class AppModule {}