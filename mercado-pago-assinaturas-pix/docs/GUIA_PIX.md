# Guia PIX - Mercado Pago

Este guia explica como usar os workflows de PIX do Mercado Pago no n8n.

## 📋 Workflows Disponíveis

### 1. Criar Pagamento PIX

**Arquivo:** `workflows/pix/criar-pagamento-pix.json`

**Descrição:** Cria um pagamento PIX via API do Mercado Pago e retorna os dados do QR Code.

**Fluxo:**
1. Manual Trigger (para testes)
2. Configurar credenciais (access_token, preco, external_reference, etc.)
3. Chamar API Mercado Pago POST /v1/payments
4. Separar dados do PIX (qr_code, qr_code_base64, id_transacao)

**Como usar:**
1. Importe o workflow no n8n
2. Configure a variável `MERCADOPAGO_ACCESS_TOKEN` no n8n
3. Clique em "Test workflow" no node "When clicking 'Test workflow'"
4. Verifique a resposta com os dados do PIX

**Parâmetros configuráveis:**
- `preco`: Valor do pagamento (ex: "1.25")
- `description`: Descrição do pagamento
- `email_cliente`: Email do comprador
- `cpf`: CPF do comprador
- `external_reference`: Referência externa (gerada automaticamente)
- `notification_url`: URL do webhook para notificações

**Resposta esperada:**
```json
{
  "pix_url": "00020126...",
  "pix_base64": "iVBORw0KGgo...",
  "id_transacao": "1234567890",
  "status": "pending",
  "ticket_url": "https://www.mercadopago.com.br/payments/..."
}
```

### 2. Webhook PIX

**Arquivo:** `workflows/pix/webhook-pix.json`

**Descrição:** Recebe notificações do Mercado Pago sobre pagamentos PIX e processa conforme o status.

**URL do Webhook:**
```
https://n8n.eliveutonsouza.cloud/webhook/webhook-pix
```

**Fluxo:**
1. Webhook recebe notificação
2. Busca credenciais (access_token)
3. Busca detalhes do pagamento na API
4. Switch roteia por status:
   - **Aprovado**: Processa pagamento aprovado
   - **Pendente**: Processa pagamento pendente (com QR Code)
   - **Rejeitado**: Processa pagamento rejeitado
5. Responde ao webhook

**Status suportados:**
- `approved` - Pagamento aprovado
- `pending` - Aguardando pagamento
- `rejected` - Pagamento rejeitado

**Payload de notificação:**
```json
{
  "type": "payment",
  "data": {
    "id": "1234567890"
  },
  "action": "payment.updated",
  "api_version": "v1",
  "date_created": "2025-01-27T12:00:00Z",
  "id": 123456789,
  "live_mode": true,
  "user_id": "123456789"
}
```

**Resposta para Aprovado:**
```json
{
  "success": true,
  "message": "PIX aprovado com sucesso",
  "payment_id": "1234567890",
  "status": "approved",
  "transaction_amount": 100.00,
  "date_approved": "2025-01-27T12:05:00Z"
}
```

**Resposta para Pendente:**
```json
{
  "success": true,
  "message": "PIX pendente - Aguardando pagamento",
  "payment_id": "1234567890",
  "status": "pending",
  "qr_code": "00020126...",
  "qr_code_base64": "iVBORw0KGgo...",
  "ticket_url": "https://www.mercadopago.com.br/payments/..."
}
```

## 🧪 Como Testar

### Teste de Criação de Pagamento

```bash
# O workflow precisa ser executado manualmente no n8n
# Importe o workflow e clique em "Test workflow"
```

### Teste de Webhook

```bash
# Usando o script de teste
cd scripts
./test-pix-webhook.sh

# Ou usando cURL
curl -X POST "https://n8n.eliveutonsouza.cloud/webhook/webhook-pix" \
  -H "Content-Type: application/json" \
  -d '{
    "type": "payment",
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
2. Configure URL: `https://n8n.eliveutonsouza.cloud/webhook/webhook-pix`
3. Selecione tópico: `payment`

## 🔍 Headers Importantes

Todos os workflows incluem:
- `Authorization: Bearer {ACCESS_TOKEN}`
- `X-Idempotency-Key: {UNIQUE_KEY}` - Obrigatório para a API do Mercado Pago
- `Content-Type: application/json`

## 📝 Exemplos de Payload

Veja exemplos completos em:
- `payloads/pix-pagamento.json` - Para criação de pagamento
- `payloads/pix-webhook.json` - Para notificações de webhook

## 🚨 Tratamento de Erros

O workflow de webhook inclui tratamento de erros:
- Se a API retornar erro, o workflow responde com:
```json
{
  "success": false,
  "message": "Erro ao buscar dados do pagamento",
  "error": "Mensagem de erro",
  "resource_id": "1234567890"
}
```

## 🔗 Referências

- [API Mercado Pago - Pagamentos](https://www.mercadopago.com/developers/pt/reference/payments/_payments/post)
- [Documentação PIX Mercado Pago](https://www.mercadopago.com/developers/pt/docs/checkout-api/integration-test/test-cards)
- [Webhooks Mercado Pago](https://www.mercadopago.com/developers/pt/docs/your-integrations/notifications/webhooks)

