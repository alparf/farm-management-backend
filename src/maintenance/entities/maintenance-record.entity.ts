// src/maintenance/entities/maintenance-record.entity.ts
import { Entity, PrimaryGeneratedColumn, Column, CreateDateColumn, ManyToOne } from 'typeorm';
import { Vehicle } from '../../vehicles/entities/vehicle.entity';

@Entity('maintenance_records')
export class MaintenanceRecord {
  @PrimaryGeneratedColumn()
  id: number;

  @Column({ name: 'vehicleId' })
  vehicleId: number;

  @Column({ name: 'vehicleName', type: 'varchar', length: 200 })
  vehicleName: string;

  @Column({ type: 'date' })
  date: Date;

  @Column({ name: 'actualDate', type: 'date', nullable: true })
  actualDate: Date | null;

  @Column({ type: 'decimal', precision: 8, scale: 1, nullable: true })
  hours: number | null;

  @Column({ type: 'text' })
  description: string;

  @Column({ type: 'text', nullable: true })
  notes: string | null;

  @Column({ type: 'boolean', default: false })
  completed: boolean;

  @CreateDateColumn({ name: 'createdAt' })
  createdAt: Date;

  @ManyToOne(() => Vehicle, vehicle => vehicle.maintenanceRecords, { onDelete: 'CASCADE' })
  vehicle: Vehicle;
}