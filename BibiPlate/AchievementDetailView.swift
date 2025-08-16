import SwiftUI

struct AchievementDetailView: View {
    let achievement: Achievement
    @StateObject private var viewModel = AchievementDetailViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 成品图
                    Image(systemName: "photo")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 300)
                        .clipped()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(16)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        // 描述
                        VStack(alignment: .leading, spacing: 12) {
                            Text("成果分享")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            Text(achievement.description)
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                        
                        // 作者信息
                        HStack {
                            Image(systemName: achievement.author.avatar)
                                .font(.title2)
                                .foregroundColor(.orange)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(achievement.author.username)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                
                                Text(achievement.createdAt, style: .relative)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            // 点赞按钮
                            Button(action: {
                                viewModel.toggleLike(for: achievement)
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: achievement.isLiked ? "heart.fill" : "heart")
                                        .foregroundColor(achievement.isLiked ? .red : .gray)
                                    Text("\(achievement.likes)")
                                        .foregroundColor(.primary)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color(.systemGray6))
                                .cornerRadius(20)
                            }
                        }
                        
                        // 关联菜谱（如果有）
                        if let relatedRecipe = achievement.relatedRecipe {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("关联菜谱")
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                
                                RelatedRecipeCard(recipe: relatedRecipe)
                            }
                        }
                        
                        // 评论区域（预留）
                        VStack(alignment: .leading, spacing: 12) {
                            Text("评论")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            // TODO: 实现评论功能
                            Text("评论功能开发中...")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("成果详情")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// 关联菜谱卡片
struct RelatedRecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 80)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(recipe.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                
                Text(recipe.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                HStack {
                    Text("\(recipe.cookingTime)分钟")
                        .font(.caption)
                        .foregroundColor(.orange)
                    
                    Text("•")
                        .foregroundColor(.secondary)
                    
                    Text(recipe.difficulty.rawValue)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text("•")
                        .foregroundColor(.secondary)
                    
                    Text("\(recipe.servings)人份")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button("查看") {
                // TODO: 跳转到菜谱详情页
            }
            .font(.caption)
            .foregroundColor(.orange)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    AchievementDetailView(achievement: Achievement(
        image: "photo",
        description: "第一次做三文鱼就成功了！肉质鲜嫩，配菜也很棒～",
        relatedRecipe: nil,
        author: User(username: "用户", avatar: "person", recipes: [], favorites: []),
        likes: 15,
        isLiked: false,
        createdAt: Date()
    ))
}
