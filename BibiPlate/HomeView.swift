import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 20) {
                    // 最新菜谱分享
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text(localizedString(.latestRecipes))
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button(localizedString(.viewAll)) {
                                // TODO: 跳转到菜谱列表页
                            }
                            .foregroundColor(.orange)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHStack(spacing: 15) {
                                ForEach(viewModel.recipes) { recipe in
                                    RecipeCard(recipe: recipe)
                                        .onTapGesture {
                                            viewModel.selectedRecipe = recipe
                                        }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // 菜品成果
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text(localizedString(.achievements))
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button(localizedString(.viewAll)) {
                                // TODO: 跳转到成果列表页
                            }
                            .foregroundColor(.orange)
                        }
                        .padding(.horizontal)
                        
                        LazyVStack(spacing: 15) {
                            ForEach(viewModel.achievements) { achievement in
                                AchievementCard(achievement: achievement)
                                    .onTapGesture {
                                        viewModel.selectedAchievement = achievement
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("BibiPlate")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $viewModel.selectedRecipe) { recipe in
                RecipeDetailView(recipe: recipe)
            }
            .sheet(item: $viewModel.selectedAchievement) { achievement in
                AchievementDetailView(achievement: achievement)
            }
        }
    }
}

// 菜谱卡片
struct RecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // 图片
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 160, height: 120)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(12)
            
            // 标题
            Text(recipe.title)
                .font(.headline)
                .lineLimit(2)
                .foregroundColor(.primary)
            
            // 作者和点赞
            HStack {
                Text(recipe.author.username)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                HStack(spacing: 4) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                    Text("\(recipe.likes)")
                        .font(.caption)
                }
            }
        }
        .frame(width: 160)
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

// 成果卡片
struct AchievementCard: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 15) {
            // 图片
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 80)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 8) {
                // 描述
                Text(achievement.description)
                    .font(.body)
                    .lineLimit(3)
                    .foregroundColor(.primary)
                
                // 作者和时间
                HStack {
                    Text(achievement.author.username)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(achievement.createdAt, style: .relative)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                // 点赞
                HStack {
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                        Text("\(achievement.likes)")
                            .font(.caption)
                    }
                }
            }
        }
        .padding(15)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    HomeView()
}
