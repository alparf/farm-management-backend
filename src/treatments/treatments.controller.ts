import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  ParseIntPipe,
  Query,
} from '@nestjs/common';
import { TreatmentsService } from './treatments.service';
import { CreateTreatmentDto } from './dto/create-treatment.dto';
import { UpdateTreatmentDto } from './dto/update-treatment.dto';

@Controller('treatments')
export class TreatmentsController {
  constructor(private readonly treatmentsService: TreatmentsService) {}

  @Post()
  create(@Body() createTreatmentDto: CreateTreatmentDto) {
    return this.treatmentsService.create(createTreatmentDto);
  }

  @Get()
  findAll(@Query('year') year?: string) {
    const parsed = year ? parseInt(year, 10) : undefined;
    return this.treatmentsService.findAll(
      parsed !== undefined && !isNaN(parsed) ? parsed : undefined,
    );
  }

  @Get(':id')
  findOne(@Param('id', ParseIntPipe) id: number) {
    return this.treatmentsService.findOne(id);
  }

  @Patch(':id')
  update(
    @Param('id', ParseIntPipe) id: number,
    @Body() updateTreatmentDto: UpdateTreatmentDto,
  ) {
    return this.treatmentsService.update(id, updateTreatmentDto);
  }

  @Patch(':id/complete')
  complete(@Param('id', ParseIntPipe) id: number) {
    return this.treatmentsService.markAsCompleted(id);
  }

  @Patch(':id/uncomplete')
  uncomplete(@Param('id', ParseIntPipe) id: number) {
    return this.treatmentsService.unmarkAsCompleted(id);
  }

  @Get(':id/compatibility')
  checkCompatibility(@Param('id', ParseIntPipe) id: number) {
    return this.treatmentsService.checkCompatibility(id);
  }

  @Delete(':id')
  remove(@Param('id', ParseIntPipe) id: number) {
    return this.treatmentsService.remove(id);
  }
}