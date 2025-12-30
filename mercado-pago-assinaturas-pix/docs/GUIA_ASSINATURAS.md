# Guia Assinaturas - Mercado Pago

Este guia explica como usar os workflows de Assinaturas do Mercado Pago no n8n.

## 📋 Workflows Disponíveis

### 1. Criar Assinatura

**Arquivo:** `workflows/assinaturas/criar-assinatura.json`

**Descrição:** Cria uma assinatura recorrente via API do Mercado Pago e retorna os dados da assinatura.

**Fluxo:**
1. Manual Trigger (para testes)
2. Configurar credenciais (access_token, preco, external_reference, frequency, etc.)
3. Chamar API Mercado Pago POST /preapproval
4. Separar dados da assinatura (id, init_point, status, etc.)

**Como usar:**
1. Importe o workflow no n8n
2. Configure a variável `MERCADOPAGO_ACCESS_TOKEN` no n8n
3. Clique em "Test workflow" no node "When clicking 'Test workflow'"
4. Verifique a resposta com os dados da assinatura

**Parâmetros configuráveis:**
- `preco`: Valor da assinatura (ex: "50.00")
- `description`: Descrição da assinatura
- `email_cliente`: Email do assinante
- `frequency`: Frequência de cobrança (ex: "1")
- `frequency_type`: Tipo de frequência (ex: "months")
- `external_reference`: Referência externa (gerada automaticamente)
- `notification_url`: URL do webhook para notificações

**Resposta esperada:**
```json
{
  "subscription_id": "1234567890",
  "status": "pending",
  "init_point": "https://www.mercadopago.com.br/subscriptions/checkout/...",
  "payer_email": "assinante@example.com",
  "next_payment_date": "2025-02-27",
  "transaction_amount": 50.00
}
```

### 2. Webhook Assinatura

**Arquivo:** `workflows/assinaturas/webhook-assinatura.json`

**Descrição:** Recebe notificações do Mercado Pago sobre assinaturas e processa conforme o status.

**URL do Webhook:**
```
https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura
```

**Fluxo:**
1. Webhook recebe notificação
2. Busca credenciais (access_token)
3. Busca detalhes da assinatura na API
4. Switch roteia por status:
   - **Autorizada**: Processa assinatura autorizada
   - **Pendente**: Processa assinatura pendente
   - **Pausada**: Processa assinatura pausada
   - **Cancelada**: Processa assinatura cancelada
5. Responde ao webhook

**Status suportados:**
- `authorized` - Assinatura autorizada
- `pending` - Aguardando autorização
- `paused` - Assinatura pausada
- `cancelled` - Assinatura cancelada

**Payload de notificação:**
```json
{
  "type": "subscription_preapproval",
  "data": {
    "id": "1234567890"
  },
  "action": "subscription.preapproval.updated",
  "api_version": "v1",
  "date_created": "2025-01-27T12:00:00Z",
  "id": 123456789,
  "live_mode": true,
  "user_id": "123456789"
}
```

**Resposta para Autorizada:**
```json
{
  "success": true,
  "message": "Assinatura autorizada com sucesso",
  "subscription_id": "1234567890",
  "status": "authorized",
  "external_reference": "ASSINATURA12345",
  "payer_email": "assinante@example.com",
  "next_payment_date": "2025-02-27",
  "transaction_amount": 50.00,
  "frequency": 1,
  "frequency_type": "months"
}
```

**Resposta para Pendente:**
```json
{
  "success": true,
  "message": "Assinatura pendente - Aguardando autorização",
  "subscription_id": "1234567890",
  "status": "pending",
  "init_point": "https://www.mercadopago.com.br/subscriptions/checkout/..."
}
```

## 🧪 Como Testar

### Teste de Criação de Assinatura

```bash
# O workflow precisa ser executado manualmente no n8n
# Importe o workflow e clique em "Test workflow"
```

### Teste de Webhook

```bash
# Usando o script de teste
cd scripts
./test-assinatura-webhook.sh

# Ou usando cURL
curl -X POST "https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura" \
  -H "Content-Type: application/json" \
  -d '{
    "type": "subscription_preapproval",
    "data": {
      "id": "1234567890"
    }
  }'
```

## ⚙️ Configuração

### Variáveis de Ambiente

Configure no n8n:
- `MERCADOPAGO_ACCESS_TOKEN` - Token de acesso do Mercado Pago

### Configuração do Webhook no Mercado Pago

1. Acesse: [Suas integrações > Webhooks](https://www.mercadopago.com/developers/panel/app)
2. Configure URL: `https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura`
3. Selecione tópicos:
   - `subscription_preapproval` - Para assinaturas
   - `subscription_authorized_payment` - Para pagamentos de assinatura

## 🔍 Headers Importantes

Todos os workflows incluem:
- `Authorization: Bearer {ACCESS_TOKEN}`
- `X-Idempotency-Key: {UNIQUE_KEY}` - Obrigatório para a API do Mercado Pago
- `Content-Type: application/json`

## 📝 Exemplos de Payload

Veja exemplos completos em:
- `payloads/assinatura-pagamento.json` - Para criação de assinatura
- `payloads/assinatura-webhook.json` - Para notificações de webhook

## 🔄 Recorrência

As assinaturas suportam diferentes frequências:
- `frequency: 1` + `frequency_type: "months"` - Mensal
- `frequency: 1` + `frequency_type: "days"` - Diário
- `frequency: 3` + `frequency_type: "months"` - Trimestral
- `frequency: 12` + `frequency_type: "months"` - Anual

## 🚨 Tratamento de Erros

O workflow de webhook inclui tratamento de erros:
- Se a API retornar erro, o workflow responde com:
```json
{
  "success": false,
  "message": "Erro ao buscar dados da assinatura",
  "error": "Mensagem de erro",
  "resource_id": "1234567890"
}
```

## 🔗 Referências

- [API Mercado Pago - Assinaturas](https://www.mercadopago.com/developers/pt/reference/subscriptions/_preapproval/post)
- [Documentação Assinaturas Mercado Pago](https://www.mercadopago.com/developers/pt/docs/subscriptions/integration-configuration/subscriptions)
- [Webhooks Mercado Pago](https://www.mercadopago.com/developers/pt/docs/your-integrations/notifications/webhooks)

