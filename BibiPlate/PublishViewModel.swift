import Foundation
import SwiftUI
import PhotosUI

enum PublishMode {
    case recipe
    case achievement
}

class PublishViewModel: ObservableObject {
    @Published var publishMode: PublishMode = .recipe
    
    // 菜谱相关
    @Published var recipeTitle = ""
    @Published var recipeDescription = ""
    @Published var selectedImage: UIImage?
    @Published var ingredients: [Ingredient] = []
    @Published var steps: [CookingStep] = []
    @Published var cookingTime = 30
    @Published var servings = 2
    @Published var difficulty: Recipe.Difficulty = .medium
    
    // 成果分享相关
    @Published var achievementDescription = ""
    @Published var relatedRecipeSearch = ""
    
    // 状态
    @Published var showSuccessAlert = false
    @Published var showErrorAlert = false
    @Published var errorMessage = ""
    
    init() {
        // 初始化默认配料和步骤
        addIngredient()
        addStep()
    }
    
    // MARK: - 菜谱相关方法
    
    func addIngredient() {
        let newIngredient = Ingredient(
            name: "",
            amount: "",
            unit: "",
            notes: nil,
            ingredientInfo: nil
        )
        ingredients.append(newIngredient)
    }
    
    func removeIngredient(at index: Int) {
        ingredients.remove(at: index)
    }
    
    func addStep() {
        let newStep = CookingStep(
            order: steps.count + 1,
            description: "",
            image: nil,
            time: nil,
            tips: nil
        )
        steps.append(newStep)
    }
    
    func removeStep(at index: Int) {
        steps.remove(at: index)
        // 重新排序步骤
        for i in 0..<steps.count {
            steps[i].order = i + 1
        }
    }
    
    // MARK: - 图片选择
    
    func selectImage() {
        // TODO: 实现图片选择功能
        // 在实际应用中，这里会使用 PhotosPicker 或 UIImagePickerController
        print("Select image")
    }
    
    // MARK: - 发布逻辑
    
    var canPublish: Bool {
        switch publishMode {
        case .recipe:
            return !recipeTitle.isEmpty && 
                   !recipeDescription.isEmpty && 
                   selectedImage != nil &&
                   !ingredients.isEmpty &&
                   !steps.isEmpty &&
                   ingredients.allSatisfy { !$0.name.isEmpty && !$0.amount.isEmpty && !$0.unit.isEmpty } &&
                   steps.allSatisfy { !$0.description.isEmpty }
            
        case .achievement:
            return !achievementDescription.isEmpty && selectedImage != nil
        }
    }
    
    func publish() {
        guard canPublish else {
            errorMessage = localizedString(.pleaseCompleteInfo)
            showErrorAlert = true
            return
        }
        
        // TODO: 实现发布逻辑
        // 在实际应用中，这里会将数据发送到服务器
        
        switch publishMode {
        case .recipe:
            publishRecipe()
        case .achievement:
            publishAchievement()
        }
    }
    
    private func publishRecipe() {
        // 创建菜谱对象
        let recipe = Recipe(
            title: recipeTitle,
            description: recipeDescription,
            ingredients: ingredients,
            steps: steps,
            mainImage: "photo", // 实际应用中会是图片URL
            author: User(username: "当前用户", avatar: "person", recipes: [], favorites: []),
            likes: 0,
            isLiked: false,
            isFavorited: false,
            createdAt: Date(),
            cookingTime: cookingTime,
            difficulty: difficulty,
            servings: servings
        )
        
        print("Publishing recipe: \(recipe.title)")
        
        // 模拟发布成功
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.showSuccessAlert = true
        }
    }
    
    private func publishAchievement() {
        // 创建成果分享对象
        let achievement = Achievement(
            image: "photo", // 实际应用中会是图片URL
            description: achievementDescription,
            relatedRecipe: nil, // TODO: 实现关联菜谱搜索
            author: User(username: "当前用户", avatar: "person", recipes: [], favorites: []),
            likes: 0,
            isLiked: false,
            createdAt: Date()
        )
        
        print("Publishing achievement: \(achievement.description)")
        
        // 模拟发布成功
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.showSuccessAlert = true
        }
    }
}
