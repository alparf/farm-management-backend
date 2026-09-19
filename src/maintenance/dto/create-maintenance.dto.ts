// src/maintenance/dto/create-maintenance.dto.ts
import { IsString, IsNumber, IsOptional, IsDateString, IsInt, IsNotEmpty, IsBoolean } from 'class-validator';

export class CreateMaintenanceDto {
  @IsInt()
  @IsNotEmpty()
  vehicleId: number;

  @IsString()
  @IsNotEmpty()
  vehicleName: string;

  @IsDateString()
  @IsNotEmpty()
  date: string;

  @IsDateString()
  @IsOptional()
  actualDate?: string;

  @IsNumber()
  @IsOptional()
  hours?: number;

  @IsString()
  @IsNotEmpty()
  description: string;

  @IsString()
  @IsOptional()
  notes?: string;

  @IsBoolean()
  @IsOptional()
  completed?: boolean;
}