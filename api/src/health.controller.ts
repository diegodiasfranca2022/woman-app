import { Controller, Get } from '@nestjs/common';
import { SkipThrottle } from '@nestjs/throttler';

@Controller('v1/health')
export class HealthController {
  @Get()
  @SkipThrottle()
  getHealth(): { status: string; service: string; environment: string } {
    return {
      status: 'ok',
      service: 'woman-api',
      environment: process.env.NODE_ENV ?? 'development',
    };
  }
}
