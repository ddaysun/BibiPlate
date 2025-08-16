import Foundation
import SwiftUI

// MARK: - 数据模型

// 菜谱模型
struct Recipe: Identifiable, Codable {
    let id = UUID()
    var title: String
    var description: String
    var ingredients: [Ingredient]
    var steps: [CookingStep]
    var mainImage: String // 图片URL或系统图片名
    var author: User
    var likes: Int
    var isLiked: Bool
    var isFavorited: Bool
    var createdAt: Date
    var cookingTime: Int // 分钟
    var difficulty: Difficulty
    var servings: Int
    
    enum Difficulty: String, CaseIterable, Codable {
        case easy = "简单"
        case medium = "中等"
        case hard = "困难"
    }
}

// 食材模型
struct Ingredient: Identifiable, Codable {
    let id = UUID()
    var name: String
    var amount: String
    var unit: String
    var notes: String?
    var ingredientInfo: IngredientInfo?
}

// 食材详细信息
struct IngredientInfo: Identifiable, Codable {
    let id = UUID()
    var name: String
    var aliases: [String] // 别名，如 zucchini=西葫芦
    var brands: [Brand]
    var availableAt: [Store]
    var category: IngredientCategory
    
    enum IngredientCategory: String, CaseIterable, Codable {
        case vegetable = "蔬菜"
        case meat = "肉类"
        case seafood = "海鲜"
        case dairy = "乳制品"
        case grain = "谷物"
        case spice = "调味料"
        case other = "其他"
    }
}

// 品牌信息
struct Brand: Identifiable, Codable {
    let id = UUID()
    var name: String
    var features: [String] // 有机、无麸质等
    var priceRange: PriceRange
    
    enum PriceRange: String, CaseIterable, Codable {
        case budget = "经济型"
        case mid = "中档"
        case premium = "高档"
    }
}

// 商店信息
struct Store: Identifiable, Codable {
    let id = UUID()
    var name: String
    var logo: String
    var website: String?
}

// 烹饪步骤
struct CookingStep: Identifiable, Codable {
    let id = UUID()
    var order: Int
    var description: String
    var image: String?
    var time: Int? // 分钟
    var tips: String?
}

// 用户模型
struct User: Identifiable, Codable {
    let id = UUID()
    var username: String
    var avatar: String
    var recipes: [Recipe]
    var favorites: [Recipe]
}

// 成果分享模型
struct Achievement: Identifiable, Codable {
    let id = UUID()
    var image: String
    var description: String
    var relatedRecipe: Recipe?
    var author: User
    var likes: Int
    var isLiked: Bool
    var createdAt: Date
}

// 购物清单项
struct ShoppingItem: Identifiable, Codable {
    let id = UUID()
    var ingredient: Ingredient
    var isCompleted: Bool
    var notes: String?
}
