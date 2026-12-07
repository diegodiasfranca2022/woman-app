import { ConflictException, Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import * as argon2 from 'argon2';
import { PrismaService } from '../prisma/prisma.service';
import { LoginDto } from './dto/login.dto';
import { RegisterDto } from './dto/register.dto';

@Injectable()
export class AuthService {
  constructor(private readonly prisma: PrismaService, private readonly jwt: JwtService) {}

  async register(dto: RegisterDto) {
    const email = dto.email.trim().toLowerCase();
    const existing = await this.prisma.user.findUnique({ where: { email }, select: { id: true } });
    if (existing) throw new ConflictException('Não foi possível concluir o cadastro com os dados informados.');

    const passwordHash = await argon2.hash(dto.password, {
      type: argon2.argon2id, memoryCost: 19456, timeCost: 2, parallelism: 1,
    });

    const user = await this.prisma.user.create({
      data: {
        email, passwordHash, status: 'PENDING', role: 'USER',
        profile: dto.displayName ? { create: { displayName: dto.displayName.trim() } } : undefined,
      },
      select: { id: true, email: true, status: true, createdAt: true },
    });

    await this.prisma.auditLog.create({
      data: { actorId: user.id, action: 'ACCOUNT_REGISTERED', resourceType: 'USER', resourceId: user.id },
    });

    return {
      message: 'Cadastro recebido. A conta ficará pendente até a confirmação do e-mail e ativação.',
      account: user,
    };
  }

  async login(dto: LoginDto) {
    const email = dto.email.trim().toLowerCase();
    const user = await this.prisma.user.findUnique({ where: { email } });
    if (!user || user.status !== 'ACTIVE') {
      throw new UnauthorizedException('E-mail ou senha inválidos, ou conta ainda não ativada.');
    }

    const passwordMatches = await argon2.verify(user.passwordHash, dto.password);
    if (!passwordMatches) {
      throw new UnauthorizedException('E-mail ou senha inválidos, ou conta ainda não ativada.');
    }

    const accessToken = await this.jwt.signAsync({ sub: user.id, email: user.email, role: user.role });
    await this.prisma.auditLog.create({
      data: { actorId: user.id, action: 'LOGIN_SUCCEEDED', resourceType: 'USER', resourceId: user.id },
    });

    return { accessToken, tokenType: 'Bearer', expiresIn: 900 };
  }
}