import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    @StateObject private var viewModel = RecipeDetailViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 主图
                    Image(systemName: "photo")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 250)
                        .clipped()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(16)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        // 标题和描述
                        VStack(alignment: .leading, spacing: 12) {
                            Text(recipe.title)
                                .font(.title)
                                .fontWeight(.bold)
                            
                            Text(recipe.description)
                                .font(.body)
                                .foregroundColor(.secondary)
                            
                            // 基本信息
                            HStack(spacing: 20) {
                                InfoItem(icon: "clock", title: "烹饪时间", value: "\(recipe.cookingTime)分钟")
                                InfoItem(icon: "person.2", title: "份量", value: "\(recipe.servings)人份")
                                InfoItem(icon: "star", title: "难度", value: recipe.difficulty.rawValue)
                            }
                        }
                        
                        // 互动按钮
                        HStack(spacing: 20) {
                            Button(action: {
                                viewModel.toggleLike(for: recipe)
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: recipe.isLiked ? "heart.fill" : "heart")
                                        .foregroundColor(recipe.isLiked ? .red : .gray)
                                    Text("\(recipe.likes)")
                                        .foregroundColor(.primary)
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color(.systemGray6))
                                .cornerRadius(25)
                            }
                            
                            Button(action: {
                                viewModel.toggleFavorite(for: recipe)
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: recipe.isFavorited ? "star.fill" : "star")
                                        .foregroundColor(recipe.isFavorited ? .yellow : .gray)
                                    Text(recipe.isFavorited ? "已收藏" : "收藏")
                                        .foregroundColor(.primary)
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color(.systemGray6))
                                .cornerRadius(25)
                            }
                            
                            Button(action: {
                                viewModel.addToShoppingList(recipe.ingredients)
                            }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "cart.badge.plus")
                                        .foregroundColor(.orange)
                                    Text("购物清单")
                                        .foregroundColor(.primary)
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color(.systemGray6))
                                .cornerRadius(25)
                            }
                            
                            Spacer()
                        }
                        
                        // 配料
                        VStack(alignment: .leading, spacing: 15) {
                            Text("配料")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            ForEach(recipe.ingredients) { ingredient in
                                IngredientRow(ingredient: ingredient) {
                                    viewModel.showIngredientInfo(ingredient)
                                }
                            }
                        }
                        
                        // 步骤
                        VStack(alignment: .leading, spacing: 15) {
                            Text("步骤")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            ForEach(recipe.steps) { step in
                                StepRow(step: step)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("菜谱详情")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
            .sheet(item: $viewModel.selectedIngredient) { ingredient in
                IngredientInfoView(ingredient: ingredient)
            }
            .alert("已添加到购物清单", isPresented: $viewModel.showShoppingListAlert) {
                Button("确定") { }
            }
        }
    }
}

// 信息项组件
struct InfoItem: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.orange)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .frame(maxWidth: .infinity)
    }
}

// 配料行组件
struct IngredientRow: View {
    let ingredient: Ingredient
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(ingredient.name)
                        .font(.body)
                        .foregroundColor(.primary)
                    
                    if let notes = ingredient.notes {
                        Text(notes)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Text("\(ingredient.amount) \(ingredient.unit)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// 步骤行组件
struct StepRow: View {
    let step: CookingStep
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            // 步骤编号
            ZStack {
                Circle()
                    .fill(Color.orange)
                    .frame(width: 30, height: 30)
                
                Text("\(step.order)")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(step.description)
                    .font(.body)
                    .foregroundColor(.primary)
                
                if let time = step.time {
                    HStack {
                        Image(systemName: "clock")
                            .foregroundColor(.orange)
                        Text("\(time)分钟")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                if let tips = step.tips {
                    Text(tips)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.leading, 20)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    RecipeDetailView(recipe: Recipe(
        title: "示例菜谱",
        description: "这是一个示例菜谱",
        ingredients: [],
        steps: [],
        mainImage: "photo",
        author: User(username: "用户", avatar: "person", recipes: [], favorites: []),
        likes: 0,
        isLiked: false,
        isFavorited: false,
        createdAt: Date(),
        cookingTime: 30,
        difficulty: .easy,
        servings: 2
    ))
}
