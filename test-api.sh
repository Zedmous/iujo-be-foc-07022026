#!/bin/bash
# Script de Prueba para la API - Bash/Linux/Mac
# Ejecutar: chmod +x test-api.sh && ./test-api.sh

BASE_URL="http://localhost:8000/api"

echo "=== PRUEBAS DE API ==="
echo ""

# 1. Listar categorías
echo "1. Listando categorías..."
curl -X GET "$BASE_URL/categories" \
  -H "Accept: application/json" \
  -w "\n"
echo ""

# 2. Crear una categoría
echo "2. Creando categoría..."
CATEGORY_RESPONSE=$(curl -s -X POST "$BASE_URL/categories" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Electrónica",
    "status": true
  }')

echo "$CATEGORY_RESPONSE" | jq '.'
CATEGORY_ID=$(echo "$CATEGORY_RESPONSE" | jq -r '.id')
echo ""

# 3. Obtener la categoría creada
echo "3. Obteniendo categoría ID: $CATEGORY_ID..."
curl -X GET "$BASE_URL/categories/$CATEGORY_ID" \
  -H "Accept: application/json" \
  -w "\n"
echo ""

# 4. Crear un producto
echo "4. Creando producto..."
PRODUCT_RESPONSE=$(curl -s -X POST "$BASE_URL/products" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d "{
    \"name\": \"Laptop HP\",
    \"description\": \"Laptop de alta gama\",
    \"price\": 1500.00,
    \"category_id\": $CATEGORY_ID,
    \"status\": true
  }")

echo "$PRODUCT_RESPONSE" | jq '.'
PRODUCT_ID=$(echo "$PRODUCT_RESPONSE" | jq -r '.id')
echo ""

# 5. Listar todos los productos
echo "5. Listando productos..."
curl -X GET "$BASE_URL/products" \
  -H "Accept: application/json" \
  -w "\n"
echo ""

# 6. Actualizar categoría
echo "6. Actualizando categoría ID: $CATEGORY_ID..."
curl -X PUT "$BASE_URL/categories/$CATEGORY_ID" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Electrónica Actualizada",
    "status": false
  }' \
  -w "\n"
echo ""

echo "=== PRUEBAS COMPLETADAS ==="
echo ""
echo "Nota: Para eliminar los registros de prueba, puedes usar:"
echo "curl -X DELETE $BASE_URL/categories/$CATEGORY_ID"
echo "curl -X DELETE $BASE_URL/products/$PRODUCT_ID"
