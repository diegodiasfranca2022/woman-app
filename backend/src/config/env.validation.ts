import { z } from 'zod';

const schema = z.object({
  NODE_ENV: z.enum(['development', 'test', 'production']).default('development'),
  PORT: z.coerce.number().int().min(1).max(65535).default(3000),
  CORS_ORIGINS: z.string().default('http://localhost:3000'),
  DATABASE_URL: z.string().url(),
  JWT_ACCESS_SECRET: z.string().min(32),
});

export type AppEnvironment = z.infer<typeof schema>;

export function validateEnvironment(input: NodeJS.ProcessEnv): AppEnvironment {
  const parsed = schema.safeParse(input);
  if (!parsed.success) {
    const details = parsed.error.issues.map((issue) => `${issue.path.join('.')}: ${issue.message}`).join('; ');
    throw new Error(`Configuração de ambiente inválida: ${details}`);
  }
  const origins = parsed.data.CORS_ORIGINS.split(',').map((origin) => origin.trim()).filter(Boolean);
  if (parsed.data.NODE_ENV === 'production' && origins.includes('*')) {
    throw new Error('CORS_ORIGINS não pode conter * em produção.');
  }
  return parsed.data;
}