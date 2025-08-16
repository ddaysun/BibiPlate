import Foundation
import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var achievements: [Achievement] = []
    @Published var selectedRecipe: Recipe?
    @Published var selectedAchievement: Achievement?
    
    init() {
        loadSampleData()
    }
    
    private func loadSampleData() {
        // 创建示例用户
        let sampleUser = User(
            username: "美食达人",
            avatar: "person.circle.fill",
            recipes: [],
            favorites: []
        )
        
        // 创建示例菜谱
        let sampleRecipe1 = Recipe(
            title: "香煎三文鱼配时蔬",
            description: "简单易做的健康晚餐",
            ingredients: [
                Ingredient(name: "三文鱼", amount: "200", unit: "g"),
                Ingredient(name: "西兰花", amount: "100", unit: "g"),
                Ingredient(name: "胡萝卜", amount: "1", unit: "根")
            ],
            steps: [
                CookingStep(order: 1, description: "三文鱼用盐和黑胡椒腌制10分钟", time: 10),
                CookingStep(order: 2, description: "平底锅加热，放入三文鱼煎至金黄", time: 8),
                CookingStep(order: 3, description: "时蔬焯水后装盘", time: 5)
            ],
            mainImage: "photo",
            author: sampleUser,
            likes: 42,
            isLiked: false,
            isFavorited: false,
            createdAt: Date(),
            cookingTime: 25,
            difficulty: .easy,
            servings: 2
        )
        
        let sampleRecipe2 = Recipe(
            title: "意式番茄肉酱面",
            description: "经典意式料理，浓郁美味",
            ingredients: [
                Ingredient(name: "意大利面", amount: "200", unit: "g"),
                Ingredient(name: "牛肉末", amount: "150", unit: "g"),
                Ingredient(name: "番茄", amount: "3", unit: "个")
            ],
            steps: [
                CookingStep(order: 1, description: "煮意大利面至8分熟", time: 12),
                CookingStep(order: 2, description: "炒香牛肉末，加入番茄翻炒", time: 15),
                CookingStep(order: 3, description: "加入面条翻炒均匀", time: 5)
            ],
            mainImage: "photo",
            author: sampleUser,
            likes: 38,
            isLiked: false,
            isFavorited: false,
            createdAt: Date().addingTimeInterval(-3600),
            cookingTime: 35,
            difficulty: .medium,
            servings: 3
        )
        
        recipes = [sampleRecipe1, sampleRecipe2]
        
        // 创建示例成果
        let sampleAchievement1 = Achievement(
            image: "photo",
            description: "第一次做三文鱼就成功了！肉质鲜嫩，配菜也很棒～",
            relatedRecipe: sampleRecipe1,
            author: sampleUser,
            likes: 15,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1800)
        )
        
        let sampleAchievement2 = Achievement(
            image: "photo",
            description: "意面做得很成功，家人都说好吃！",
            relatedRecipe: sampleRecipe2,
            author: sampleUser,
            likes: 12,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-7200)
        )
        
        achievements = [sampleAchievement1, sampleAchievement2]
    }
    
    func toggleLike(for recipe: Recipe) {
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            recipes[index].isLiked.toggle()
            recipes[index].likes += recipes[index].isLiked ? 1 : -1
        }
    }
    
    func toggleFavorite(for recipe: Recipe) {
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            recipes[index].isFavorited.toggle()
        }
    }
    
    func toggleAchievementLike(for achievement: Achievement) {
        if let index = achievements.firstIndex(where: { $0.id == achievement.id }) {
            achievements[index].isLiked.toggle()
            achievements[index].likes += achievements[index].isLiked ? 1 : -1
        }
    }
}
