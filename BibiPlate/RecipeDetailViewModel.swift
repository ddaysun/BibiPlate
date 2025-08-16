import Foundation
import SwiftUI

class RecipeDetailViewModel: ObservableObject {
    @Published var selectedIngredient: Ingredient?
    @Published var showShoppingListAlert = false
    
    func toggleLike(for recipe: Recipe) {
        // TODO: 实现点赞功能
        print("Toggle like for recipe: \(recipe.title)")
    }
    
    func toggleFavorite(for recipe: Recipe) {
        // TODO: 实现收藏功能
        print("Toggle favorite for recipe: \(recipe.title)")
    }
    
    func addToShoppingList(_ ingredients: [Ingredient]) {
        // TODO: 实现添加到购物清单功能
        print("Added \(ingredients.count) ingredients to shopping list")
        showShoppingListAlert = true
    }
    
    func showIngredientInfo(_ ingredient: Ingredient) {
        selectedIngredient = ingredient
    }
}
