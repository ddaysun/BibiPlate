import Foundation
import SwiftUI

class IngredientInfoViewModel: ObservableObject {
    @Published var ingredientInfo: IngredientInfo?
    @Published var showShoppingListAlert = false
    
    func loadIngredientInfo(for ingredient: Ingredient) {
        // 模拟加载食材信息
        // 在实际应用中，这里会从API或数据库加载数据
        
        switch ingredient.name {
        case "西兰花":
            ingredientInfo = IngredientInfo(
                name: "西兰花",
                aliases: ["Broccoli", "青花菜"],
                brands: [
                    Brand(name: "Coles", features: ["有机", "新鲜"], priceRange: .mid),
                    Brand(name: "Woolworths", features: ["无农药"], priceRange: .budget),
                    Brand(name: "ALDI", features: ["经济实惠"], priceRange: .budget)
                ],
                availableAt: [
                    Store(name: "Coles", logo: "building.2", website: "https://www.coles.com.au"),
                    Store(name: "Woolworths", logo: "building.2", website: "https://www.woolworths.com.au"),
                    Store(name: "ALDI", logo: "building.2", website: "https://www.aldi.com.au")
                ],
                category: .vegetable
            )
            
        case "三文鱼":
            ingredientInfo = IngredientInfo(
                name: "三文鱼",
                aliases: ["Salmon", "鲑鱼"],
                brands: [
                    Brand(name: "Coles", features: ["野生", "新鲜"], priceRange: .premium),
                    Brand(name: "Woolworths", features: ["有机", "无抗生素"], priceRange: .premium),
                    Brand(name: "San Remo", features: ["优质"], priceRange: .mid)
                ],
                availableAt: [
                    Store(name: "Coles", logo: "building.2", website: "https://www.coles.com.au"),
                    Store(name: "Woolworths", logo: "building.2", website: "https://www.woolworths.com.au")
                ],
                category: .seafood
            )
            
        case "意大利面":
            ingredientInfo = IngredientInfo(
                name: "意大利面",
                aliases: ["Pasta", "意面"],
                brands: [
                    Brand(name: "San Remo", features: ["传统", "优质"], priceRange: .mid),
                    Brand(name: "Coles", features: ["经济实惠"], priceRange: .budget),
                    Brand(name: "Woolworths", features: ["有机"], priceRange: .mid)
                ],
                availableAt: [
                    Store(name: "Coles", logo: "building.2", website: "https://www.coles.com.au"),
                    Store(name: "Woolworths", logo: "building.2", website: "https://www.woolworths.com.au"),
                    Store(name: "ALDI", logo: "building.2", website: "https://www.aldi.com.au")
                ],
                category: .grain
            )
            
        default:
            // 默认食材信息
            ingredientInfo = IngredientInfo(
                name: ingredient.name,
                aliases: [],
                brands: [
                    Brand(name: "Coles", features: ["常见品牌"], priceRange: .mid),
                    Brand(name: "Woolworths", features: ["常见品牌"], priceRange: .mid)
                ],
                availableAt: [
                    Store(name: "Coles", logo: "building.2", website: "https://www.coles.com.au"),
                    Store(name: "Woolworths", logo: "building.2", website: "https://www.woolworths.com.au")
                ],
                category: .other
            )
        }
    }
    
    func addToShoppingList(_ ingredient: Ingredient) {
        // TODO: 实现添加到购物清单功能
        print("Added \(ingredient.name) to shopping list")
        showShoppingListAlert = true
    }
}
