// src/maintenance/maintenance.service.ts
import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { MaintenanceRecord } from './entities/maintenance-record.entity';
import { CreateMaintenanceDto } from './dto/create-maintenance.dto';
import { UpdateMaintenanceDto } from './dto/update-maintenance.dto';

@Injectable()
export class MaintenanceService {
  constructor(
    @InjectRepository(MaintenanceRecord)
    private maintenanceRepository: Repository<MaintenanceRecord>,
  ) {}

  async findAll(): Promise<MaintenanceRecord[]> {
    return this.maintenanceRepository.find({
      relations: ['vehicle'],
      order: { date: 'DESC' },
    });
  }

  async findOne(id: number): Promise<MaintenanceRecord> {
    const record = await this.maintenanceRepository.findOne({
      where: { id },
      relations: ['vehicle'],
    });

    if (!record) {
      throw new NotFoundException(`Maintenance record with ID ${id} not found`);
    }

    return record;
  }

  async create(createMaintenanceDto: CreateMaintenanceDto): Promise<MaintenanceRecord> {
    const recordData = {
      vehicleId: createMaintenanceDto.vehicleId,
      vehicleName: createMaintenanceDto.vehicleName,
      date: new Date(createMaintenanceDto.date),
      actualDate: createMaintenanceDto.actualDate
        ? new Date(createMaintenanceDto.actualDate)
        : null,
      hours: createMaintenanceDto.hours ?? null,
      description: createMaintenanceDto.description,
      notes: createMaintenanceDto.notes ?? null,
      completed: createMaintenanceDto.completed ?? false,
    };

    const record = this.maintenanceRepository.create(recordData);
    return await this.maintenanceRepository.save(record);
  }

  async update(
    id: number,
    updateMaintenanceDto: UpdateMaintenanceDto,
  ): Promise<MaintenanceRecord> {
    const record = await this.findOne(id);

    if (updateMaintenanceDto.date !== undefined) {
      record.date = new Date(updateMaintenanceDto.date);
    }

    if (updateMaintenanceDto.actualDate !== undefined) {
      record.actualDate = updateMaintenanceDto.actualDate
        ? new Date(updateMaintenanceDto.actualDate)
        : null;
    }

    if (updateMaintenanceDto.vehicleId !== undefined) {
      record.vehicleId = updateMaintenanceDto.vehicleId;
    }

    if (updateMaintenanceDto.vehicleName !== undefined) {
      record.vehicleName = updateMaintenanceDto.vehicleName;
    }

    if (updateMaintenanceDto.hours !== undefined) {
      record.hours = updateMaintenanceDto.hours ?? null;
    }

    if (updateMaintenanceDto.description !== undefined) {
      record.description = updateMaintenanceDto.description;
    }

    if (updateMaintenanceDto.notes !== undefined) {
      record.notes = updateMaintenanceDto.notes ?? null;
    }

    if (updateMaintenanceDto.completed !== undefined) {
      record.completed = updateMaintenanceDto.completed;
    }

    return await this.maintenanceRepository.save(record);
  }

  async remove(id: number): Promise<void> {
    const result = await this.maintenanceRepository.delete(id);
    if (result.affected === 0) {
      throw new NotFoundException(`Maintenance record with ID ${id} not found`);
    }
  }

  async findByVehicle(vehicleId: number): Promise<MaintenanceRecord[]> {
    return this.maintenanceRepository.find({
      where: { vehicleId },
      relations: ['vehicle'],
      order: { date: 'DESC' },
    });
  }

  /**
   * Статистика по статусу: выполненные / невыполненные
   */
  async getMaintenanceStats(): Promise<{
    totalRecords: number;
    completed: number;
    pending: number;
    recentMaintenance: MaintenanceRecord[];
  }> {
    const totalRecords = await this.maintenanceRepository.count();

    const completed = await this.maintenanceRepository.count({
      where: { completed: true },
    });

    const pending = totalRecords - completed;

    const recentMaintenance = await this.maintenanceRepository.find({
      relations: ['vehicle'],
      order: { date: 'DESC' },
      take: 10,
    });

    return {
      totalRecords,
      completed,
      pending,
      recentMaintenance,
    };
  }
}