import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Treatment } from '../treatments/entities/treatment.entity';
import { Equipment } from '../equipment/entities/equipment.entity';
import { MaintenanceRecord } from '../maintenance/entities/maintenance-record.entity';

export interface SummaryPendingTreatment {
  id: number;
  culture: string;
  area: number;
  dueDate: Date | null;
  isOverdue: boolean;
  products: string[];
}

export interface SummaryExpiredEquipment {
  id: number;
  name: string;
  type: string;
  verificationDate: Date;
  daysOverdue: number;
  notes: string | null;
}

export interface SummaryPendingMaintenance {
  id: number;
  vehicleId: number;
  vehicleName: string;
  date: Date;
  description: string;
  isOverdue: boolean;
}

export interface SummaryResponse {
  pendingTreatments: SummaryPendingTreatment[];
  expiredEquipment: SummaryExpiredEquipment[];
  pendingMaintenance: SummaryPendingMaintenance[];
}

@Injectable()
export class SummaryService {
  constructor(
    @InjectRepository(Treatment)
    private treatmentsRepository: Repository<Treatment>,
    @InjectRepository(Equipment)
    private equipmentRepository: Repository<Equipment>,
    @InjectRepository(MaintenanceRecord)
    private maintenanceRepository: Repository<MaintenanceRecord>,
  ) {}

  async getSummary(): Promise<SummaryResponse> {
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const todayStr = today.toISOString().slice(0, 10);

    // 1. Невыполненные обработки
    const pendingTreatmentsRaw = await this.treatmentsRepository
      .createQueryBuilder('treatment')
      .leftJoinAndSelect('treatment.chemicalProducts', 'cp')
      .leftJoinAndSelect('cp.product', 'product')
      .where('treatment.completed = :completed', { completed: false })
      .orderBy('treatment.dueDate', 'ASC')
      .getMany();

    const pendingTreatments: SummaryPendingTreatment[] = pendingTreatmentsRaw.map(t => ({
      id: t.id,
      culture: t.culture,
      area: Number(t.area),
      dueDate: t.dueDate ?? null,
      isOverdue: t.dueDate ? new Date(t.dueDate).getTime() < today.getTime() : false,
      products: (t.chemicalProducts ?? [])
        .map(p => p.product?.name)
        .filter((n): n is string => Boolean(n)),
    }));

    // 2. Оборудование с просроченной поверкой
    const expiredEquipmentRaw = await this.equipmentRepository
      .createQueryBuilder('equipment')
      .where('equipment.verificationDate < :today', { today: todayStr })
      .orderBy('equipment.verificationDate', 'ASC')
      .getMany();

   const expiredEquipment: SummaryExpiredEquipment[] = expiredEquipmentRaw.map(e => {
    const vDate = new Date(e.verificationDate);
    const diffMs = today.getTime() - vDate.getTime();
    const daysOverdue = Math.floor(diffMs / (1000 * 60 * 60 * 24));
    return {
      id: e.id,
      name: e.name,
      type: e.type,
      verificationDate: e.verificationDate,
      daysOverdue,
      notes: e.notes ?? null,
    };
  });

    // 3. Невыполненные записи обслуживания техники
    const pendingMaintenanceRaw = await this.maintenanceRepository
      .createQueryBuilder('maintenance')
      .leftJoinAndSelect('maintenance.vehicle', 'vehicle')
      .where('maintenance.completed = :completed', { completed: false })
      .orderBy('maintenance.date', 'ASC')
      .getMany();

    const pendingMaintenance: SummaryPendingMaintenance[] = pendingMaintenanceRaw.map(m => ({
      id: m.id,
      vehicleId: m.vehicleId,
      vehicleName: m.vehicle?.name || m.vehicleName || `ID: ${m.vehicleId}`,
      date: m.date,
      description: m.description,
      isOverdue: new Date(m.date).getTime() < today.getTime(),
    }));

    return {
      pendingTreatments,
      expiredEquipment,
      pendingMaintenance,
    };
  }
}