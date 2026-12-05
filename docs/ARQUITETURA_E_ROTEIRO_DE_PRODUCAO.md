# WOMAN — arquitetura e roteiro de produção

## Estado conhecido do repositório

O código atual é um protótipo Flutter de interface. Cadastro, login, SOS, histórico, contatos, credenciamento e painéis administrativos/financeiros ainda usam demonstrações locais ou conteúdo ilustrativo. Não existe backend conectado, autenticação real, banco de dados, notificações operacionais, envio de localização, pagamentos ou integração com órgãos públicos.

O aplicativo não deve ser divulgado como serviço de emergência ativo até que os fluxos abaixo sejam implementados, autorizados e testados.

## Arquitetura-alvo

- Aplicativos: Flutter para Android, iOS e Web; desktop poderá ser habilitado depois de testes de acessibilidade e segurança.
- API: serviço independente em NestJS/Node.js, versionado e documentado com OpenAPI.
- Dados: PostgreSQL gerenciado, criptografia em trânsito e em repouso, backups testados e segregação por ambiente.
- Identidade: provedor de autenticação confiável com verificação de e-mail/telefone, MFA para administração, recuperação segura e proteção contra abuso.
- Arquivos: armazenamento privado, URLs temporárias, varredura antimalware e política de retenção; não usar repositório Git para documentos de usuárias.
- Operação: logs sem conteúdo sensível, métricas, alertas, monitoramento, trilha de auditoria e plano de resposta a incidentes.
- Integrações: adaptadores independentes para mensagens, mapas, pagamentos e parceiros; nenhuma integração pública deve ser simulada como se fosse real.

## Domínios de negócio

1. Conta e consentimentos: dados mínimos, finalidade específica, versão do aviso, data e prova de manifestação.
2. Ocorrências: classificação, prioridade, estado, eventos, responsáveis e histórico imutável de auditoria.
3. Rede de apoio: diretório versionado de serviços, região, horário, canal e data da última verificação.
4. Parceiros: cadastro, análise humana, evidências, validade documental, contrato, escopo, suspensão e recurso.
5. Catálogo: serviços, preço, disponibilidade, cobertura, condições e critérios de elegibilidade.
6. Pedidos e pagamentos: pedido, autorização, captura, estorno, conciliação, comissão e repasse por provedor de pagamento.
7. Assinaturas: plano essencial gratuito e recursos Premium opcionais; cancelar não pode bloquear acesso a informações básicas de segurança.
8. Administração: permissões por função, dupla aprovação para operações financeiras críticas e auditoria.

## Fluxo de emergência — requisitos não negociáveis

- Exibir claramente o que o app consegue e não consegue fazer em cada estado de conectividade.
- Não mostrar “alerta enviado”, “ajuda a caminho” ou “serviço acionado” sem confirmação verificável do destinatário.
- Em falha de rede, oferecer instruções claras para contato direto com os canais oficiais e não prender a usuária em formulários.
- Não depender de pagamento, assinatura, cadastro completo ou contatos Premium para apresentar orientação essencial.
- Compartilhar localização somente com finalidade, destinatário, duração e base legal/consentimento adequados; permitir interromper o compartilhamento.
- Implementar proteção contra acionamentos acidentais sem adicionar etapas perigosas de atraso em emergência.
- Definir equipe humana, escalonamento, horários, níveis de serviço e contingência antes de prometer acompanhamento.
- Testar cenários de rede ausente, localização indisponível, permissões negadas, bateria baixa, encerramento do app e falhas de provedores.
- Integração com polícia, saúde, assistência ou outros órgãos exige autorização, canal técnico oficial, contrato/convênio quando aplicável e homologação. O aplicativo não pode presumir que números públicos aceitam integrações automatizadas.

## Privacidade e segurança

- Elaborar inventário de dados e fluxo de dados; identificar controlador, operadores e encarregado/canal de privacidade.
- Definir base legal por finalidade e categoria de dado; consentimento não deve ser usado como justificativa genérica para tudo.
- Fazer avaliação de impacto à proteção de dados para dados sensíveis, geolocalização e cenários de alto risco.
- Minimizar coleta; nunca coletar dados de saúde ou detalhes de ocorrência sem necessidade definida.
- Criptografia, gestão de segredos fora do Git, MFA administrativo, RBAC, rate limiting, validação de entrada e proteção contra enumeração de contas.
- Política de retenção e descarte, exportação e atendimento aos direitos dos titulares.
- Plano de resposta a incidentes, comunicação e registro de eventos conforme obrigações aplicáveis.
- Revisão independente de segurança e teste de intrusão antes do piloto.

## Regras comerciais e financeiras

- Manter proteção essencial gratuita.
- Premium é opcional, com preço, renovação, cancelamento e benefícios claros.
- Prestadores independentes devem ter contrato, escopo, preço, responsabilidades, regras de reembolso e canal de reclamação.
- Comissão e repasse devem ser definidos em contrato e apresentados antes da compra.
- Usar provedor de pagamento com divisão/marketplace e onboarding/KYC compatíveis com o modelo; não armazenar cartão ou dados bancários sensíveis no app.
- Conciliar transações, taxas, chargebacks, reembolsos, tributos e repasses.
- Submeter o modelo tributário, consumerista e contratual à análise profissional antes de cobrar.

## Qualidade e lançamento

1. Fechar requisitos e mapa de dados.
2. Implementar API, banco, autenticação e autorização no servidor.
3. Implementar notificações e integrações reais com confirmação de entrega.
4. Implementar observabilidade, suporte, auditoria e recuperação de desastre.
5. Criar testes unitários, integração, widget, ponta a ponta, acessibilidade e segurança.
6. Testar dispositivos Android e iPhone reais, versões suportadas e redes instáveis.
7. Fazer piloto fechado com consentimento, suporte treinado e plano de contingência.
8. Preparar política de privacidade, termos, suporte, classificação etária, screenshots e declarações de dados das lojas.
9. Publicar somente após aprovação técnica, operacional, jurídica e das lojas.

## Critério de pronto

O WOMAN só poderá ser considerado pronto para uso público quando todos os requisitos críticos estiverem implementados, demonstrados em ambiente de homologação, testados em dispositivos reais e aprovados pelas pessoas responsáveis. A existência de telas ou de um build não comprova que o serviço de proteção esteja operacional.
