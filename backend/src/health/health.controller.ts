import { Controller, Get, ServiceUnavailableException } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';

@Controller('health')
export class HealthController {
  constructor(private readonly prisma: PrismaService) {}

  @Get()
  async check() {
    try {
      await this.prisma.$queryRaw`SELECT 1`;
      return {
        status: 'ok',
        database: 'available',
        service: 'woman-api',
        timestamp: new Date().toISOString(),
        note: 'Verifica API e conexão com banco; não monitora ocorrências nem pedidos de socorro.',
      };
    } catch {
      throw new ServiceUnavailableException({
        status: 'degraded',
        database: 'unavailable',
        service: 'woman-api',
        note: 'Banco de dados indisponível.',
      });
    }
  }
}
