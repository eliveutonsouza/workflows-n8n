#!/bin/bash
# Script para testar criação de pagamento PIX via n8n
# Nota: Este workflow precisa ser executado manualmente no n8n ou via API

echo "🧪 Teste: Criar Pagamento PIX"
echo "=================================="
echo ""
echo "⚠️  NOTA: Este workflow precisa ser executado manualmente no n8n"
echo "   ou através da API do n8n, pois usa Manual Trigger"
echo ""
echo "📋 Workflow: workflows/pix/criar-pagamento-pix.json"
echo ""
echo "📝 Para testar:"
echo "   1. Importe o workflow no n8n"
echo "   2. Clique em 'Test workflow' no node 'When clicking Test workflow'"
echo "   3. Verifique a resposta com dados do PIX (qr_code, qr_code_base64)"
echo ""
echo "✅ Script concluído"

