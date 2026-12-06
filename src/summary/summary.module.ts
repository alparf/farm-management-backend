import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { SummaryController } from './summary.controller';
import { SummaryService } from './summary.service';
import { Treatment } from '../treatments/entities/treatment.entity';
import { Equipment } from '../equipment/entities/equipment.entity';
import { MaintenanceRecord } from '../maintenance/entities/maintenance-record.entity';

@Module({
  imports: [
    TypeOrmModule.forFeature([Treatment, Equipment, MaintenanceRecord]),
  ],
  controllers: [SummaryController],
  providers: [SummaryService],
})
export class SummaryModule {}