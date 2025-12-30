# Workflows n8n - Mercado Pago

Este diretório contém workflows n8n para integração com Mercado Pago, organizados em workflows separados para PIX e Assinaturas.

## 📋 Estrutura do Projeto

```
mercado-pago-assinaturas-pix/
├── workflows/
│   ├── pix/
│   │   ├── criar-pagamento-pix.json      # Criar pagamento PIX
│   │   └── webhook-pix.json               # Webhook para notificações PIX
│   └── assinaturas/
│       ├── criar-assinatura.json          # Criar assinatura recorrente
│       └── webhook-assinatura.json        # Webhook para notificações de assinatura
├── scripts/
│   ├── test-pix-pagamento.sh             # Teste criação PIX
│   ├── test-pix-webhook.sh                # Teste webhook PIX
│   ├── test-assinatura-pagamento.sh       # Teste criação assinatura
│   ├── test-assinatura-webhook.sh         # Teste webhook assinatura
│   └── test-all.sh                        # Executa todos os testes
├── docs/
│   ├── README.md                          # Este arquivo
│   ├── GUIA_PIX.md                        # Guia específico para PIX
│   ├── GUIA_ASSINATURAS.md                # Guia específico para Assinaturas
│   └── GUIA_TESTES.md                     # Guia completo de testes
└── payloads/
    ├── pix-pagamento.json                 # Exemplo payload criação PIX
    ├── pix-webhook.json                   # Exemplo payload webhook PIX
    ├── assinatura-pagamento.json          # Exemplo payload criação assinatura
    └── assinatura-webhook.json            # Exemplo payload webhook assinatura
```

## 🚀 Workflows Disponíveis

### PIX - Pagamentos Instantâneos

1. **Criar Pagamento PIX** (`workflows/pix/criar-pagamento-pix.json`)
   - Cria pagamento PIX via API do Mercado Pago
   - Retorna QR Code e dados do pagamento
   - Usa Manual Trigger para testes

2. **Webhook PIX** (`workflows/pix/webhook-pix.json`)
   - Recebe notificações do Mercado Pago
   - Processa status: aprovado, pendente, rejeitado
   - URL: `https://n8n.eliveutonsouza.cloud/webhook/webhook-pix`

### Assinaturas - Pagamentos Recorrentes

1. **Criar Assinatura** (`workflows/assinaturas/criar-assinatura.json`)
   - Cria assinatura recorrente via API do Mercado Pago
   - Retorna dados da assinatura e init_point
   - Usa Manual Trigger para testes

2. **Webhook Assinatura** (`workflows/assinaturas/webhook-assinatura.json`)
   - Recebe notificações do Mercado Pago
   - Processa status: autorizada, pendente, pausada, cancelada
   - URL: `https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura`

## ⚙️ Configuração

### Variáveis de Ambiente

No n8n, configure a seguinte variável:

- `MERCADOPAGO_ACCESS_TOKEN` - Token de acesso do Mercado Pago

### Configuração dos Webhooks no Mercado Pago

1. Acesse: [Suas integrações > Webhooks](https://www.mercadopago.com/developers/panel/app)
2. Configure URLs:
   - **PIX**: `https://n8n.eliveutonsouza.cloud/webhook/webhook-pix`
   - **Assinaturas**: `https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura`
3. Selecione tópicos:
   - `payment` - Para pagamentos PIX
   - `subscription_preapproval` - Para assinaturas
   - `subscription_authorized_payment` - Para pagamentos de assinatura

## 🧪 Como Testar

### Teste Rápido

```bash
# Executar todos os testes
cd scripts
./test-all.sh

# Ou testes individuais
./test-pix-webhook.sh
./test-assinatura-webhook.sh
```

### Teste Manual no n8n

1. Importe o workflow JSON no n8n
2. Para workflows de criação (Manual Trigger):
   - Clique em "Test workflow"
   - Verifique a resposta
3. Para workflows de webhook:
   - Use os scripts de teste ou cURL
   - Verifique as execuções no n8n

## 📚 Documentação Detalhada

- [Guia PIX](./GUIA_PIX.md) - Instruções específicas para workflows PIX
- [Guia Assinaturas](./GUIA_ASSINATURAS.md) - Instruções específicas para workflows de Assinatura
- [Guia de Testes](./GUIA_TESTES.md) - Guia completo de testes

## 🔍 Monitoramento

Após configurar, monitore as execuções em:
- https://n8n.eliveutonsouza.cloud

Verifique:
- Execuções bem-sucedidas
- Erros e logs
- Tempo de processamento
- Respostas dos webhooks

## 📝 Notas Importantes

1. **X-Idempotency-Key**: Todos os workflows incluem o header `X-Idempotency-Key` obrigatório para a API do Mercado Pago
2. **IDs de Teste**: Os IDs usados nos scripts são exemplos. Para testes reais, use IDs válidos do Mercado Pago
3. **Ambiente**: Use URLs de teste durante desenvolvimento para não afetar dados de produção

## 🔗 Referências

- [Documentação n8n](https://docs.n8n.io/)
- [Documentação Mercado Pago](https://www.mercadopago.com/developers/pt/docs)
- [API Mercado Pago - Pagamentos](https://www.mercadopago.com/developers/pt/reference/payments/_payments/post)
- [API Mercado Pago - Assinaturas](https://www.mercadopago.com/developers/pt/reference/subscriptions/_preapproval/post)

