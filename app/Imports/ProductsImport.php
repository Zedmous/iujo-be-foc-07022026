<?php

namespace App\Imports;

use App\Models\Product;
use App\Models\Category;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use Maatwebsite\Excel\Concerns\WithValidation;

class ProductsImport implements ToModel, WithHeadingRow, WithValidation
{
    /**
     * @param array $row
     *
     * @return \Illuminate\Database\Eloquent\Model|null
     */
    public function model(array $row)
    {
        // Buscar la categoría por nombre si se proporciona, o usar el ID directamente
        $categoryId = null;
        
        if (isset($row['category_id']) && !empty($row['category_id'])) {
            $categoryId = $row['category_id'];
        } elseif (isset($row['category_name']) || isset($row['categoria'])) {
            $categoryName = $row['category_name'] ?? $row['categoria'] ?? null;
            if ($categoryName) {
                $category = Category::where('name', $categoryName)->first();
                if ($category) {
                    $categoryId = $category->id;
                }
            }
        }

        if (!$categoryId) {
            throw new \Exception('No se pudo encontrar la categoría para el producto: ' . ($row['name'] ?? $row['nombre'] ?? 'desconocido'));
        }

        return new Product([
            'name' => $row['name'] ?? $row['nombre'] ?? null,
            'description' => $row['description'] ?? $row['descripcion'] ?? null,
            'price' => $row['price'] ?? $row['precio'] ?? 0,
            'category_id' => $categoryId,
            'status' => isset($row['status']) ? (bool)$row['status'] : (isset($row['estado']) ? (bool)$row['estado'] : true),
        ]);
    }

    /**
     * @return array
     */
    public function rules(): array
    {
        return [
            'name' => 'required',
            'price' => 'required|numeric',
            'category_id' => 'required',
            '*.name' => 'required',
            '*.price' => 'required|numeric',
        ];
    }
}
