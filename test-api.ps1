# Script de Prueba para la API - PowerShell
# Ejecutar: .\test-api.ps1

$baseUrl = "http://localhost:8000/api"

Write-Host "=== PRUEBAS DE API ===" -ForegroundColor Green
Write-Host ""

# 1. Listar categorías (debe estar vacío inicialmente)
Write-Host "1. Listando categorías..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/categories" -Method Get -Headers @{"Accept"="application/json"}
    Write-Host "Categorías encontradas: $($response.Count)" -ForegroundColor Cyan
    $response | ConvertTo-Json
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}

Write-Host ""

# 2. Crear una categoría
Write-Host "2. Creando categoría..." -ForegroundColor Yellow
try {
    $body = @{
        name = "Electrónica"
        status = $true
    } | ConvertTo-Json

    $category = Invoke-RestMethod -Uri "$baseUrl/categories" -Method Post -Body $body -ContentType "application/json" -Headers @{"Accept"="application/json"}
    Write-Host "Categoría creada exitosamente:" -ForegroundColor Green
    $category | ConvertTo-Json
    $categoryId = $category.id
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
    $categoryId = 1
}

Write-Host ""

# 3. Obtener la categoría creada
Write-Host "3. Obteniendo categoría ID: $categoryId..." -ForegroundColor Yellow
try {
    $category = Invoke-RestMethod -Uri "$baseUrl/categories/$categoryId" -Method Get -Headers @{"Accept"="application/json"}
    Write-Host "Categoría obtenida:" -ForegroundColor Green
    $category | ConvertTo-Json
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}

Write-Host ""

# 4. Crear un producto
Write-Host "4. Creando producto..." -ForegroundColor Yellow
try {
    $body = @{
        name = "Laptop HP"
        description = "Laptop de alta gama"
        price = 1500.00
        category_id = $categoryId
        status = $true
    } | ConvertTo-Json

    $product = Invoke-RestMethod -Uri "$baseUrl/products" -Method Post -Body $body -ContentType "application/json" -Headers @{"Accept"="application/json"}
    Write-Host "Producto creado exitosamente:" -ForegroundColor Green
    $product | ConvertTo-Json
    $productId = $product.id
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
    $productId = 1
}

Write-Host ""

# 5. Listar todos los productos
Write-Host "5. Listando productos..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/products" -Method Get -Headers @{"Accept"="application/json"}
    Write-Host "Productos encontrados: $($response.Count)" -ForegroundColor Cyan
    $response | ConvertTo-Json
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}

Write-Host ""

# 6. Actualizar categoría
Write-Host "6. Actualizando categoría ID: $categoryId..." -ForegroundColor Yellow
try {
    $body = @{
        name = "Electrónica Actualizada"
        status = $false
    } | ConvertTo-Json

    $category = Invoke-RestMethod -Uri "$baseUrl/categories/$categoryId" -Method Put -Body $body -ContentType "application/json" -Headers @{"Accept"="application/json"}
    Write-Host "Categoría actualizada:" -ForegroundColor Green
    $category | ConvertTo-Json
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}

Write-Host ""

Write-Host "=== PRUEBAS COMPLETADAS ===" -ForegroundColor Green
Write-Host ""
Write-Host "Nota: Para eliminar los registros de prueba, puedes usar:" -ForegroundColor Gray
Write-Host "DELETE $baseUrl/categories/$categoryId" -ForegroundColor Gray
Write-Host "DELETE $baseUrl/products/$productId" -ForegroundColor Gray
