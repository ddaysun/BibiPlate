import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // 用户信息
                    UserInfoSection(user: viewModel.currentUser)
                    
                    // 统计信息
                    StatsSection(stats: viewModel.stats)
                    
                    // 我的发布
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("我的发布")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button("查看全部") {
                                // TODO: 跳转到发布列表页
                            }
                            .foregroundColor(.orange)
                        }
                        
                        if viewModel.myRecipes.isEmpty && viewModel.myAchievements.isEmpty {
                            EmptyStateView(
                                icon: "doc.text",
                                title: "还没有发布内容",
                                subtitle: "分享你的第一个菜谱或成果吧！"
                            )
                        } else {
                            // 菜谱
                            if !viewModel.myRecipes.isEmpty {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("菜谱")
                                        .font(.headline)
                                        .foregroundColor(.secondary)
                                    
                                    ForEach(viewModel.myRecipes.prefix(3)) { recipe in
                                        MyRecipeRow(recipe: recipe)
                                    }
                                }
                            }
                            
                            // 成果
                            if !viewModel.myAchievements.isEmpty {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("成果分享")
                                        .font(.headline)
                                        .foregroundColor(.secondary)
                                    
                                    ForEach(viewModel.myAchievements.prefix(3)) { achievement in
                                        MyAchievementRow(achievement: achievement)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // 我的收藏
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("我的收藏")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button("查看全部") {
                                // TODO: 跳转到收藏列表页
                            }
                            .foregroundColor(.orange)
                        }
                        
                        if viewModel.favorites.isEmpty {
                            EmptyStateView(
                                icon: "heart",
                                title: "还没有收藏内容",
                                subtitle: "收藏喜欢的菜谱，方便以后查看"
                            )
                        } else {
                            ForEach(viewModel.favorites.prefix(3)) { recipe in
                                FavoriteRecipeRow(recipe: recipe)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.large)
            .refreshable {
                await viewModel.refreshData()
            }
        }
    }
}

// 用户信息区域
struct UserInfoSection: View {
    let user: User
    
    var body: some View {
        VStack(spacing: 15) {
            // 头像
            Image(systemName: user.avatar)
                .font(.system(size: 80))
                .foregroundColor(.orange)
                .frame(width: 100, height: 100)
                .background(Color.orange.opacity(0.1))
                .clipShape(Circle())
            
            // 用户名
            Text(user.username)
                .font(.title2)
                .fontWeight(.bold)
            
            // 编辑资料按钮
            Button("编辑资料") {
                // TODO: 跳转到编辑资料页
            }
            .font(.subheadline)
            .foregroundColor(.orange)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

// 统计信息区域
struct StatsSection: View {
    let stats: ProfileStats
    
    var body: some View {
        HStack(spacing: 20) {
            StatItem(title: "发布菜谱", value: "\(stats.recipeCount)", icon: "doc.text")
            StatItem(title: "成果分享", value: "\(stats.achievementCount)", icon: "photo")
            StatItem(title: "收藏", value: "\(stats.favoriteCount)", icon: "heart")
        }
        .padding(.horizontal)
    }
}

// 统计项
struct StatItem: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.orange)
            
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

// 我的菜谱行
struct MyRecipeRow: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 60, height: 60)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                
                HStack {
                    Text(recipe.createdAt, style: .relative)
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
            
            Spacer()
            
            Button("编辑") {
                // TODO: 跳转到编辑页
            }
            .font(.caption)
            .foregroundColor(.orange)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// 我的成果行
struct MyAchievementRow: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 60, height: 60)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(achievement.description)
                    .font(.subheadline)
                    .lineLimit(2)
                
                HStack {
                    Text(achievement.createdAt, style: .relative)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                        Text("\(achievement.likes)")
                            .font(.caption)
                    }
                }
            }
            
            Spacer()
            
            Button("编辑") {
                // TODO: 跳转到编辑页
            }
            .font(.caption)
            .foregroundColor(.orange)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// 收藏菜谱行
struct FavoriteRecipeRow: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 60, height: 60)
                .clipped()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                
                Text("by \(recipe.author.username)")
                    .font(.caption)
                    .foregroundColor(.secondary)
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

// 空状态视图
struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            
            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

#Preview {
    ProfileView()
}
