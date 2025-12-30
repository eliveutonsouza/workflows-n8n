#!/bin/bash
# Script para testar webhook Assinatura

WEBHOOK_URL="https://n8n.eliveutonsouza.cloud/webhook/webhook-assinatura"

echo "🧪 Testando Webhook Assinatura"
echo "=================================="
echo ""
echo "📤 Enviando notificação de assinatura..."
echo ""

# Payload de teste
PAYLOAD='{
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
}'

echo "URL: $WEBHOOK_URL"
echo "Payload:"
echo "$PAYLOAD" | jq '.'
echo ""

# Enviar requisição
RESPONSE=$(curl -s -w "\nHTTP_CODE:%{http_code}" -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d "$PAYLOAD")

HTTP_CODE=$(echo "$RESPONSE" | grep "HTTP_CODE" | cut -d: -f2)
BODY=$(echo "$RESPONSE" | sed '/HTTP_CODE/d')

echo "📥 Resposta:"
echo "HTTP Status: $HTTP_CODE"
echo "Body:"
echo "$BODY" | jq '.' 2>/dev/null || echo "$BODY"
echo ""

if [ "$HTTP_CODE" = "200" ] || [ "$HTTP_CODE" = "201" ]; then
    echo "✅ Teste passou!"
    exit 0
else
    echo "❌ Teste falhou com código HTTP: $HTTP_CODE"
    exit 1
fi

