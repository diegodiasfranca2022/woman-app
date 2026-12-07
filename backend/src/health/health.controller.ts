import { Controller, Get } from '@nestjs/common';

@Controller('health')
export class HealthController {
  @Get()
  check() {
    return {
      status: 'ok',
      service: 'woman-api',
      timestamp: new Date().toISOString(),
      note: 'Verifica somente a disponibilidade da API; não representa monitoramento de socorro.',
    };
  }
}
