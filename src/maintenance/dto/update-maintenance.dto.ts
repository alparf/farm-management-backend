// src/maintenance/dto/update-maintenance.dto.ts
import { PartialType } from '@nestjs/mapped-types';
import { CreateMaintenanceDto } from './create-maintenance.dto';
import { IsOptional, IsDateString, ValidateIf, IsNumber } from 'class-validator';

export class UpdateMaintenanceDto extends PartialType(CreateMaintenanceDto) {
  @IsOptional()
  @ValidateIf((_, value) => value !== null)
  @IsDateString()
  actualDate?: string | null;

  @IsOptional()
  @ValidateIf((_, value) => value !== null)
  @IsNumber()
  hours?: number | null;
}