<?php

namespace Database\Factories;

use App\Models\Category;
use App\Models\Unit;
use App\Models\Brand;
use App\Models\Item;
use App\Models\Product;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Product>
 */
class ProductFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */

     protected $model = Product::class;

    public function definition()
    {
        return [
            'category_id' => Category::where('type','Main')->inRandomOrder()->first()->id??null,
            'sub_category_id' => Category::where('type','Sub')->inRandomOrder()->first()->id??null,
            'brand_id' => Brand::inRandomOrder()->first()->id??null,
            'name' => $this->faker->word,
            'slug' => $this->faker->slug,
            'product_price' => $this->faker->randomFloat(2, 10, 1000),
            'thumbnail' => $this->faker->imageUrl(),
            'meta_title' => $this->faker->sentence,
            'meta_key' => $this->faker->words(5, true),
            'meta_description' => $this->faker->paragraph,
            'status' => $this->faker->randomElement(['Active']),
        ];
    }
}
