import Foundation
import SwiftUI

// 支持的语言
enum Language: String, CaseIterable {
    case chinese = "zh"
    case english = "en"
    
    var displayName: String {
        switch self {
        case .chinese:
            return "中文"
        case .english:
            return "English"
        }
    }
    
    var flag: String {
        switch self {
        case .chinese:
            return "🇨🇳"
        case .english:
            return "🇺🇸"
        }
    }
}

// 本地化字符串
struct LocalizedString {
    static func localized(_ key: StringKey, language: Language) -> String {
        switch language {
        case .chinese:
            return key.chinese
        case .english:
            return key.english
        }
    }
}

// 字符串键值对
enum StringKey: String {
    // 通用
    case done = "done"
    case cancel = "cancel"
    case edit = "edit"
    case delete = "delete"
    case add = "add"
    case view = "view"
    case save = "save"
    case publish = "publish"
    case search = "search"
    
    // 导航
    case home = "home"
    case profile = "profile"
    case settings = "settings"
    
    // 首页
    case latestRecipes = "latestRecipes"
    case viewAll = "viewAll"
    case achievements = "achievements"
    case welcome = "welcome"
    
    // 菜谱
    case recipe = "recipe"
    case recipeTitle = "recipeTitle"
    case recipeDescription = "recipeDescription"
    case ingredients = "ingredients"
    case steps = "steps"
    case cookingTime = "cookingTime"
    case servings = "servings"
    case difficulty = "difficulty"
    case easy = "easy"
    case medium = "medium"
    case hard = "hard"
    case minutes = "minutes"
    case people = "people"
    
    // 食材
    case ingredient = "ingredient"
    case ingredientName = "ingredientName"
    case amount = "amount"
    case unit = "unit"
    case notes = "notes"
    case tips = "tips"
    case aliases = "aliases"
    case brands = "brands"
    case stores = "stores"
    case addToShoppingList = "addToShoppingList"
    
    // 成果分享
    case achievement = "achievement"
    case achievementDescription = "achievementDescription"
    case relatedRecipe = "relatedRecipe"
    case relatedRecipeSearch = "relatedRecipeSearch"
    
    // 用户
    case username = "username"
    case avatar = "avatar"
    case myRecipes = "myRecipes"
    case myAchievements = "myAchievements"
    case myFavorites = "myFavorites"
    case editProfile = "editProfile"
    case publishedRecipes = "publishedRecipes"
    case publishedAchievements = "publishedAchievements"
    case favoriteRecipes = "favoriteRecipes"
    
    // 统计
    case recipeCount = "recipeCount"
    case achievementCount = "achievementCount"
    case favoriteCount = "favoriteCount"
    
    // 空状态
    case noPublishedContent = "noPublishedContent"
    case noPublishedContentSubtitle = "noPublishedContentSubtitle"
    case noFavorites = "noFavorites"
    case noFavoritesSubtitle = "noFavoritesSubtitle"
    
    // 互动
    case like = "like"
    case liked = "liked"
    case favorite = "favorite"
    case favorited = "favorited"
    case shoppingList = "shoppingList"
    case addedToShoppingList = "addedToShoppingList"
    
    // 分类
    case vegetable = "vegetable"
    case meat = "meat"
    case seafood = "seafood"
    case dairy = "dairy"
    case grain = "grain"
    case spice = "spice"
    case other = "other"
    
    // 价格范围
    case budget = "budget"
    case midRange = "midRange"
    case premium = "premium"
    
    // 功能
    case selectImage = "selectImage"
    case clickToSelectImage = "clickToSelectImage"
    case addIngredient = "addIngredient"
    case addStep = "addStep"
    case removeIngredient = "removeIngredient"
    case removeStep = "removeStep"
    
    // 消息
    case publishSuccess = "publishSuccess"
    case publishFailed = "publishFailed"
    case pleaseCompleteInfo = "pleaseCompleteInfo"
    case comments = "comments"
    case commentsComingSoon = "commentsComingSoon"
    
    // 中文字符串
    var chinese: String {
        switch self {
        case .done: return "完成"
        case .cancel: return "取消"
        case .edit: return "编辑"
        case .delete: return "删除"
        case .add: return "添加"
        case .view: return "查看"
        case .save: return "保存"
        case .publish: return "发布"
        case .search: return "搜索"
        case .home: return "首页"
        case .profile: return "我的"
        case .settings: return "设置"
        case .latestRecipes: return "最新菜谱分享"
        case .viewAll: return "查看全部"
        case .achievements: return "菜品成果"
        case .welcome: return "欢迎来到BibiPlate"
        case .recipe: return "菜谱"
        case .recipeTitle: return "标题"
        case .recipeDescription: return "描述"
        case .ingredients: return "配料"
        case .steps: return "步骤"
        case .cookingTime: return "烹饪时间"
        case .servings: return "份量"
        case .difficulty: return "难度"
        case .easy: return "简单"
        case .medium: return "中等"
        case .hard: return "困难"
        case .minutes: return "分钟"
        case .people: return "人份"
        case .ingredient: return "食材"
        case .ingredientName: return "食材名称"
        case .amount: return "数量"
        case .unit: return "单位"
        case .notes: return "备注"
        case .tips: return "小贴士"
        case .aliases: return "别名"
        case .brands: return "常见品牌"
        case .stores: return "购买地点"
        case .addToShoppingList: return "添加到购物清单"
        case .achievement: return "成果分享"
        case .achievementDescription: return "描述"
        case .relatedRecipe: return "关联菜谱"
        case .relatedRecipeSearch: return "输入菜谱名称搜索"
        case .username: return "用户名"
        case .avatar: return "头像"
        case .myRecipes: return "我发布的菜谱"
        case .myAchievements: return "我发布的成果"
        case .myFavorites: return "我的收藏"
        case .editProfile: return "编辑资料"
        case .publishedRecipes: return "发布菜谱"
        case .publishedAchievements: return "成果分享"
        case .favoriteRecipes: return "收藏菜谱"
        case .recipeCount: return "发布菜谱"
        case .achievementCount: return "成果分享"
        case .favoriteCount: return "收藏"
        case .noPublishedContent: return "还没有发布内容"
        case .noPublishedContentSubtitle: return "分享你的第一个菜谱或成果吧！"
        case .noFavorites: return "还没有收藏内容"
        case .noFavoritesSubtitle: return "收藏喜欢的菜谱，方便以后查看"
        case .like: return "点赞"
        case .liked: return "已点赞"
        case .favorite: return "收藏"
        case .favorited: return "已收藏"
        case .shoppingList: return "购物清单"
        case .addedToShoppingList: return "已添加到购物清单"
        case .vegetable: return "蔬菜"
        case .meat: return "肉类"
        case .seafood: return "海鲜"
        case .dairy: return "乳制品"
        case .grain: return "谷物"
        case .spice: return "调味料"
        case .other: return "其他"
        case .budget: return "经济型"
        case .midRange: return "中档"
        case .premium: return "高档"
        case .selectImage: return "选择图片"
        case .clickToSelectImage: return "点击选择图片"
        case .addIngredient: return "添加配料"
        case .addStep: return "添加步骤"
        case .removeIngredient: return "删除配料"
        case .removeStep: return "删除步骤"
        case .publishSuccess: return "发布成功"
        case .publishFailed: return "发布失败"
        case .pleaseCompleteInfo: return "请填写完整信息"
        case .comments: return "评论"
        case .commentsComingSoon: return "评论功能开发中..."
        }
    }
    
    // 英文字符串
    var english: String {
        switch self {
        case .done: return "Done"
        case .cancel: return "Cancel"
        case .edit: return "Edit"
        case .delete: return "Delete"
        case .add: return "Add"
        case .view: return "View"
        case .save: return "Save"
        case .publish: return "Publish"
        case .search: return "Search"
        case .home: return "Home"
        case .profile: return "Profile"
        case .settings: return "Settings"
        case .latestRecipes: return "Latest Recipes"
        case .viewAll: return "View All"
        case .achievements: return "Achievements"
        case .welcome: return "Welcome to BibiPlate"
        case .recipe: return "Recipe"
        case .recipeTitle: return "Title"
        case .recipeDescription: return "Description"
        case .ingredients: return "Ingredients"
        case .steps: return "Steps"
        case .cookingTime: return "Cooking Time"
        case .servings: return "Servings"
        case .difficulty: return "Difficulty"
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        case .minutes: return "minutes"
        case .people: return "people"
        case .ingredient: return "Ingredient"
        case .ingredientName: return "Name"
        case .amount: return "Amount"
        case .unit: return "Unit"
        case .notes: return "Notes"
        case .tips: return "Tips"
        case .aliases: return "Aliases"
        case .brands: return "Brands"
        case .stores: return "Stores"
        case .addToShoppingList: return "Add to Shopping List"
        case .achievement: return "Achievement"
        case .achievementDescription: return "Description"
        case .relatedRecipe: return "Related Recipe"
        case .relatedRecipeSearch: return "Search recipe name"
        case .username: return "Username"
        case .avatar: return "Avatar"
        case .myRecipes: return "My Recipes"
        case .myAchievements: return "My Achievements"
        case .myFavorites: return "My Favorites"
        case .editProfile: return "Edit Profile"
        case .publishedRecipes: return "Published Recipes"
        case .publishedAchievements: return "Published Achievements"
        case .favoriteRecipes: return "Favorite Recipes"
        case .recipeCount: return "Recipes"
        case .achievementCount: return "Achievements"
        case .favoriteCount: return "Favorites"
        case .noPublishedContent: return "No Published Content"
        case .noPublishedContentSubtitle: return "Share your first recipe or achievement!"
        case .noFavorites: return "No Favorites"
        case .noFavoritesSubtitle: return "Favorite recipes for easy access"
        case .like: return "Like"
        case .liked: return "Liked"
        case .favorite: return "Favorite"
        case .favorited: return "Favorited"
        case .shoppingList: return "Shopping List"
        case .addedToShoppingList: return "Added to Shopping List"
        case .vegetable: return "Vegetable"
        case .meat: return "Meat"
        case .seafood: return "Seafood"
        case .dairy: return "Dairy"
        case .grain: return "Grain"
        case .spice: return "Spice"
        case .other: return "Other"
        case .budget: return "Budget"
        case .midRange: return "Mid-Range"
        case .premium: return "Premium"
        case .selectImage: return "Select Image"
        case .clickToSelectImage: return "Click to select image"
        case .addIngredient: return "Add Ingredient"
        case .addStep: return "Add Step"
        case .removeIngredient: return "Remove Ingredient"
        case .removeStep: return "Remove Step"
        case .publishSuccess: return "Published Successfully"
        case .publishFailed: return "Publish Failed"
        case .pleaseCompleteInfo: return "Please complete all information"
        case .comments: return "Comments"
        case .commentsComingSoon: return "Comments coming soon..."
        }
    }
}

// 语言管理器
class LanguageManager: ObservableObject {
    @Published var currentLanguage: Language = .chinese
    
    static let shared = LanguageManager()
    
    private init() {
        // 从UserDefaults读取保存的语言设置
        if let savedLanguage = UserDefaults.standard.string(forKey: "selectedLanguage"),
           let language = Language(rawValue: savedLanguage) {
            currentLanguage = language
        }
    }
    
    func setLanguage(_ language: Language) {
        currentLanguage = language
        UserDefaults.standard.set(language.rawValue, forKey: "selectedLanguage")
    }
    
    func localizedString(_ key: StringKey) -> String {
        return LocalizedString.localized(key, language: currentLanguage)
    }
}

// 本地化字符串扩展
extension StringKey {
    var localized: String {
        return LocalizedString.localized(self, language: LanguageManager.shared.currentLanguage)
    }
}

// 辅助函数，避免类型推断问题
func localizedString(_ key: StringKey) -> String {
    return key.localized
}
