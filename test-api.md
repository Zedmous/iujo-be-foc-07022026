# Guía de Pruebas para la API

## Servidor Laravel

El servidor debe estar corriendo en: `http://localhost:8000`

## Endpoints Disponibles

### Categorías

#### 1. Listar todas las categorías
```bash
GET http://localhost:8000/api/categories
```

#### 2. Crear una categoría
```bash
POST http://localhost:8000/api/categories
Content-Type: application/json

{
  "name": "Electrónica",
  "status": true
}
```

#### 3. Obtener una categoría específica
```bash
GET http://localhost:8000/api/categories/1
```

#### 4. Actualizar una categoría
```bash
PUT http://localhost:8000/api/categories/1
Content-Type: application/json

{
  "name": "Electrónica Actualizada",
  "status": false
}
```

#### 5. Eliminar una categoría
```bash
DELETE http://localhost:8000/api/categories/1
```

#### 6. Importar categorías desde Excel
```bash
POST http://localhost:8000/api/categories/import
Content-Type: multipart/form-data

file: [archivo.xlsx]
```

### Productos

#### 1. Listar todos los productos
```bash
GET http://localhost:8000/api/products
```

#### 2. Crear un producto
```bash
POST http://localhost:8000/api/products
Content-Type: application/json

{
  "name": "Laptop HP",
  "description": "Laptop de alta gama",
  "price": 1500.00,
  "category_id": 1,
  "status": true
}
```

#### 3. Obtener un producto específico
```bash
GET http://localhost:8000/api/products/1
```

#### 4. Actualizar un producto
```bash
PUT http://localhost:8000/api/products/1
Content-Type: application/json

{
  "name": "Laptop HP Actualizada",
  "price": 1400.00
}
```

#### 5. Eliminar un producto
```bash
DELETE http://localhost:8000/api/products/1
```

#### 6. Importar productos desde Excel
```bash
POST http://localhost:8000/api/products/import
Content-Type: multipart/form-data

file: [archivo.xlsx]
```

## Métodos de Prueba

### 1. Usando cURL (Línea de comandos)

#### Listar categorías:
```bash
curl -X GET http://localhost:8000/api/categories -H "Accept: application/json"
```

#### Crear categoría:
```bash
curl -X POST http://localhost:8000/api/categories \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{"name":"Electrónica","status":true}'
```

#### Crear producto:
```bash
curl -X POST http://localhost:8000/api/products \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{"name":"Laptop HP","description":"Laptop de alta gama","price":1500.00,"category_id":1,"status":true}'
```

### 2. Usando PowerShell (Windows)

#### Listar categorías:
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/categories" -Method Get -Headers @{"Accept"="application/json"}
```

#### Crear categoría:
```powershell
$body = @{
    name = "Electrónica"
    status = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/api/categories" -Method Post -Body $body -ContentType "application/json" -Headers @{"Accept"="application/json"}
```

### 3. Usando Postman

1. Importa la colección o crea las peticiones manualmente
2. Configura la URL base: `http://localhost:8000/api`
3. Agrega el header: `Accept: application/json`
4. Para POST/PUT, agrega: `Content-Type: application/json`

### 4. Usando JavaScript (fetch)

```javascript
// Listar categorías
fetch('http://localhost:8000/api/categories', {
  method: 'GET',
  headers: {
    'Accept': 'application/json'
  }
})
.then(response => response.json())
.then(data => console.log(data));

// Crear categoría
fetch('http://localhost:8000/api/categories', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  },
  body: JSON.stringify({
    name: 'Electrónica',
    status: true
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

## Respuestas Esperadas

### Éxito (200/201):
```json
{
  "id": 1,
  "name": "Electrónica",
  "status": true,
  "created_at": "2026-02-07T12:00:00.000000Z",
  "updated_at": "2026-02-07T12:00:00.000000Z"
}
```

### Error de Validación (422):
```json
{
  "message": "The name field is required.",
  "errors": {
    "name": ["The name field is required."]
  }
}
```

### No Encontrado (404):
```json
{
  "message": "No query results for model [App\\Models\\Category] 1"
}
```
