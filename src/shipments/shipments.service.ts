import { Injectable, NotFoundException, InternalServerErrorException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Shipment } from './entities/shipment.entity';
import { ShipmentItem } from './entities/shipment-item.entity';
import { CreateShipmentDto } from './dto/create-shipment.dto';
import { UpdateShipmentDto } from './dto/update-shipment.dto';

@Injectable()
export class ShipmentsService {
  constructor(
    @InjectRepository(Shipment)
    private shipmentsRepository: Repository<Shipment>,
    @InjectRepository(ShipmentItem)
    private shipmentItemsRepository: Repository<ShipmentItem>,
  ) {}

  async findAll(year?: number, month?: number): Promise<Shipment[]> {
    const qb = this.shipmentsRepository
      .createQueryBuilder('shipment')
      .leftJoinAndSelect('shipment.client', 'client')
      .leftJoinAndSelect('shipment.items', 'items')
      .leftJoinAndSelect('items.product', 'product')
      .orderBy('shipment.date', 'DESC');

    if (year !== undefined && month !== undefined) {
      const start = `${year}-${String(month).padStart(2, '0')}-01`;
      const lastDay = new Date(year, month, 0).getDate();
      const end = `${year}-${String(month).padStart(2, '0')}-${String(lastDay).padStart(2, '0')}`;
      qb.where('shipment.date BETWEEN :start AND :end', { start, end });
    } else if (year !== undefined) {
      const start = `${year}-01-01`;
      const end = `${year}-12-31`;
      qb.where('shipment.date BETWEEN :start AND :end', { start, end });
    }

    return qb.getMany();
  }

  async findOne(id: number): Promise<Shipment> {
    const shipment = await this.shipmentsRepository.findOne({
      where: { id },
      relations: ['client', 'items', 'items.product'],
    });
    if (!shipment) throw new NotFoundException(`Shipment with ID ${id} not found`);
    return shipment;
  }

  async create(createShipmentDto: CreateShipmentDto): Promise<Shipment> {
    try {
      const shipment = this.shipmentsRepository.create({
        clientId: createShipmentDto.clientId,
        date: createShipmentDto.date,
        notes: createShipmentDto.notes,
      });
      const savedShipment = await this.shipmentsRepository.save(shipment);

      const items = createShipmentDto.items.map(itemDto =>
        this.shipmentItemsRepository.create({
          ...itemDto,
          shipmentId: savedShipment.id,
        })
      );
      await this.shipmentItemsRepository.save(items);

      return this.findOne(savedShipment.id);
    } catch (error) {
      console.error('Error in create:', error);
      throw new InternalServerErrorException('Failed to create shipment');
    }
  }

  async update(id: number, updateShipmentDto: UpdateShipmentDto): Promise<Shipment | { success: boolean; id: number }> {
    try {
      const shipment = await this.shipmentsRepository.findOne({
        where: { id },
      });
      if (!shipment) throw new NotFoundException(`Shipment with ID ${id} not found`);

      if (updateShipmentDto.clientId !== undefined) shipment.clientId = updateShipmentDto.clientId;
      if (updateShipmentDto.date !== undefined) shipment.date = updateShipmentDto.date;
      if (updateShipmentDto.notes !== undefined) shipment.notes = updateShipmentDto.notes;

      await this.shipmentsRepository.save(shipment);

      if (updateShipmentDto.items) {
        await this.shipmentItemsRepository.delete({ shipmentId: id });

        const newItems = updateShipmentDto.items.map(itemDto =>
          this.shipmentItemsRepository.create({
            ...itemDto,
            shipmentId: id,
          })
        );
        await this.shipmentItemsRepository.save(newItems);
      }

      try {
        return await this.findOne(id);
      } catch (findError) {
        console.error('Error loading updated shipment:', findError);
        return { success: true, id };
      }
    } catch (error) {
      console.error('Error in update:', error);
      throw new InternalServerErrorException('Failed to update shipment');
    }
  }

  async remove(id: number): Promise<void> {
    try {
      const shipment = await this.findOne(id);
      if (!shipment) throw new NotFoundException(`Shipment with ID ${id} not found`);
      await this.shipmentsRepository.remove(shipment);
    } catch (error) {
      console.error(`Error in remove(${id}):`, error);
      throw error;
    }
  }
}