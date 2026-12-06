import { Controller, Get } from '@nestjs/common';
import { SummaryService, SummaryResponse } from './summary.service';

@Controller('summary')
export class SummaryController {
  constructor(private readonly summaryService: SummaryService) {}

  @Get()
  getSummary(): Promise<SummaryResponse> {
    return this.summaryService.getSummary();
  }
}