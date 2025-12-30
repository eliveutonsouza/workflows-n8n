#!/bin/bash
# Script para executar todos os testes dos workflows

echo "🚀 Executando todos os testes dos Workflows Mercado Pago"
echo "========================================================"
echo ""

# Tornar scripts executáveis
chmod +x test-pix-pagamento.sh
chmod +x test-pix-webhook.sh
chmod +x test-assinatura-pagamento.sh
chmod +x test-assinatura-webhook.sh

# Executar testes
echo "1️⃣  Testando Criação de Pagamento PIX..."
./test-pix-pagamento.sh
echo ""
echo "---"
echo ""

echo "2️⃣  Testando Webhook PIX..."
./test-pix-webhook.sh
echo ""
echo "---"
echo ""

echo "3️⃣  Testando Criação de Assinatura..."
./test-assinatura-pagamento.sh
echo ""
echo "---"
echo ""

echo "4️⃣  Testando Webhook Assinatura..."
./test-assinatura-webhook.sh
echo ""
echo "---"
echo ""

echo "✅ Todos os testes foram executados!"
echo ""
echo "📊 Verifique os logs no n8n para ver o processamento completo:"
echo "   https://n8n.eliveutonsouza.cloud"

