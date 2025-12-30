# Guia de Testes - Workflows Mercado Pago

Este guia explica como testar todos os workflows de PIX e Assinaturas do Mercado Pago.

## 📋 Pré-requisitos

1. **Workflows importados no n8n**
2. **Variável de ambiente configurada**: `MERCADOPAGO_ACCESS_TOKEN`
3. **Ferramentas necessárias**:
   - `curl` (para testes via linha de comando)
   - `jq` (opcional, para formatação JSON)
   - Acesso ao n8n: https://n8n.eliveutonsouza.cloud

## 🧪 Testes Disponíveis

### 1. Testes de Criação (Manual Trigger)

Estes workflows precisam ser executados manualmente no n8n:

#### PIX - Criar Pagamento
```bash
# Workflow: workflows/pix/criar-pagamento-pix.json
# 1. Importe o workflow no n8n
# 2. Clique em "Test workflow" no node "When clicking 'Test workflow'"
# 3. Verifique a resposta com dados do PIX
```

#### Assinatura - Criar Assinatura
```bash
# Workflow: workflows/assinaturas/criar-assinatura.json
# 1. Importe o workflow no n8n
# 2. Clique em "Test workflow" no node "When clicking 'Test workflow'"
# 3. Verifique a resposta com dados da assinatura
```

### 2. Testes de Webhook

Estes workflows podem ser testados via scripts ou cURL:

#### PIX - Webhook

**Script:**
```bash
cd scripts
./test-pix-webhook.sh
```

**cURL:**
```bash
curl -X POST "https://n8n.eliveutonsouza.cloud/webhook/webhook-pix" \
  -H "Content-Type: application/json" \
  -d '{
    "type": "payment",
    "data": {
      "id": "1234567890"
    }
  }'
```

#### Assinatura - Webhook

**Script:**
```bash
cd scripts
./test-assinatura-webhook.sh
```

**cURL:**
```bash
curl -X POST "https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura" \
  -H "Content-Type: application/json" \
  -d '{
    "type": "subscription_preapproval",
    "data": {
      "id": "1234567890"
    }
  }'
```

## 🚀 Executar Todos os Testes

```bash
cd scripts
./test-all.sh
```

Este script executa todos os testes disponíveis e mostra um resumo.

## 📊 Estrutura dos Payloads de Teste

### PIX - Webhook

**Aprovado:**
```json
{
  "type": "payment",
  "data": {
    "id": "1234567890"
  }
}
```

**Pendente:**
```json
{
  "type": "payment",
  "data": {
    "id": "1234567891"
  }
}
```

### Assinatura - Webhook

**Autorizada:**
```json
{
  "type": "subscription_preapproval",
  "data": {
    "id": "1234567892"
  }
}
```

**Pendente:**
```json
{
  "type": "subscription_preapproval",
  "data": {
    "id": "1234567893"
  }
}
```

## ✅ Validações a Realizar

### 1. Verificar Recebimento do Webhook
- Status HTTP 200 ou 201
- Resposta JSON válida
- Campo `success` presente

### 2. Verificar Processamento
- Dados corretos extraídos da API
- Status processado corretamente
- Resposta estruturada adequadamente

### 3. Verificar Logs no n8n
- Acesse: https://n8n.eliveutonsouza.cloud
- Vá em "Executions"
- Verifique a execução mais recente
- Confirme que todos os nodes foram executados

## 🐛 Troubleshooting

### Erro: HTTP 500
**Causa:** Workflow não ativo ou erro na execução
**Solução:**
- Verifique se o workflow está ativo no n8n
- Verifique os logs de execução
- Confirme que `MERCADOPAGO_ACCESS_TOKEN` está configurado

### Erro: HTTP 404
**Causa:** Webhook não registrado
**Solução:**
- Verifique se o workflow está ativo
- Confirme a URL do webhook
- Use a URL de produção, não a de teste

### Erro: Token Inválido
**Causa:** `MERCADOPAGO_ACCESS_TOKEN` não configurado ou inválido
**Solução:**
1. Acessar n8n > Settings > Variables
2. Adicionar variável: `MERCADOPAGO_ACCESS_TOKEN`
3. Inserir o token de acesso do Mercado Pago
4. Salvar e testar novamente

### Erro: Payment/Subscription Not Found
**Causa:** ID usado no teste não existe no Mercado Pago
**Solução:**
- Use IDs válidos do Mercado Pago
- Ou configure o workflow para tratar erros de API (já implementado)

## 📝 Notas Importantes

1. **IDs de Teste**: Os IDs usados nos scripts são exemplos. Para testes reais, use IDs válidos do Mercado Pago
2. **Ambiente**: Use URLs de produção para testes reais
3. **Logs**: Sempre verifique os logs do n8n após cada teste
4. **Variáveis**: Certifique-se de que todas as variáveis necessárias estão configuradas

## 🔗 Referências

- [Documentação n8n Webhooks](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/)
- [Documentação Mercado Pago Webhooks](https://www.mercadopago.com/developers/pt/docs/your-integrations/notifications/webhooks)
- [Guia PIX](./GUIA_PIX.md)
- [Guia Assinaturas](./GUIA_ASSINATURAS.md)

