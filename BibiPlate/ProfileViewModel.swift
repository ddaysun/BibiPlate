import Foundation
import SwiftUI

struct ProfileStats {
    let recipeCount: Int
    let achievementCount: Int
    let favoriteCount: Int
}

class ProfileViewModel: ObservableObject {
    @Published var currentUser: User = User(
        username: "美食达人",
        avatar: "person.circle.fill",
        recipes: [],
        favorites: []
    )
    
    @Published var myRecipes: [Recipe] = []
    @Published var myAchievements: [Achievement] = []
    @Published var favorites: [Recipe] = []
    
    var stats: ProfileStats {
        ProfileStats(
            recipeCount: myRecipes.count,
            achievementCount: myAchievements.count,
            favoriteCount: favorites.count
        )
    }
    
    init() {
        loadSampleData()
    }
    
    private func loadSampleData() {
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
            author: currentUser,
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
            author: currentUser,
            likes: 38,
            isLiked: false,
            isFavorited: false,
            createdAt: Date().addingTimeInterval(-3600),
            cookingTime: 35,
            difficulty: .medium,
            servings: 3
        )
        
        myRecipes = [sampleRecipe1, sampleRecipe2]
        
        // 创建示例成果
        let sampleAchievement1 = Achievement(
            image: "photo",
            description: "第一次做三文鱼就成功了！肉质鲜嫩，配菜也很棒～",
            relatedRecipe: sampleRecipe1,
            author: currentUser,
            likes: 15,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1800)
        )
        
        let sampleAchievement2 = Achievement(
            image: "photo",
            description: "意面做得很成功，家人都说好吃！",
            relatedRecipe: sampleRecipe2,
            author: currentUser,
            likes: 12,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-7200)
        )
        
        myAchievements = [sampleAchievement1, sampleAchievement2]
        
        // 创建示例收藏
        let otherUser = User(
            username: "其他用户",
            avatar: "person.circle",
            recipes: [],
            favorites: []
        )
        
        let favoriteRecipe = Recipe(
            title: "经典提拉米苏",
            description: "意大利经典甜点，浓郁香滑",
            ingredients: [
                Ingredient(name: "马斯卡彭奶酪", amount: "250", unit: "g"),
                Ingredient(name: "手指饼干", amount: "200", unit: "g"),
                Ingredient(name: "咖啡", amount: "100", unit: "ml")
            ],
            steps: [
                CookingStep(order: 1, description: "制作咖啡液", time: 5),
                CookingStep(order: 2, description: "混合奶酪和糖", time: 10),
                CookingStep(order: 3, description: "组装提拉米苏", time: 15)
            ],
            mainImage: "photo",
            author: otherUser,
            likes: 67,
            isLiked: false,
            isFavorited: true,
            createdAt: Date().addingTimeInterval(-86400),
            cookingTime: 30,
            difficulty: .medium,
            servings: 6
        )
        
        favorites = [favoriteRecipe]
    }
    
    @MainActor
    func refreshData() async {
        // 模拟刷新数据
        try? await Task.sleep(nanoseconds: 1_000_000_000) // 1秒
        loadSampleData()
    }
}
