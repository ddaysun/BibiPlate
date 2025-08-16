import SwiftUI

struct IngredientInfoView: View {
    let ingredient: Ingredient
    @StateObject private var viewModel = IngredientInfoViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 食材名称和别名
                    VStack(alignment: .leading, spacing: 12) {
                        Text(ingredient.name)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        if let aliases = viewModel.ingredientInfo?.aliases, !aliases.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("别名")
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                
                                HStack {
                                    ForEach(aliases, id: \.self) { alias in
                                        Text(alias)
                                            .font(.subheadline)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(Color.orange.opacity(0.2))
                                            .cornerRadius(16)
                                    }
                                    Spacer()
                                }
                            }
                        }
                    }
                    
                    // 分类信息
                    if let category = viewModel.ingredientInfo?.category {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("分类")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            Text(category.rawValue)
                                .font(.subheadline)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(20)
                        }
                    }
                    
                    // 常见品牌
                    if let brands = viewModel.ingredientInfo?.brands, !brands.isEmpty {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("常见品牌")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            ForEach(brands) { brand in
                                BrandRow(brand: brand)
                            }
                        }
                    }
                    
                    // 购买地点
                    if let stores = viewModel.ingredientInfo?.availableAt, !stores.isEmpty {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("购买地点")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 15) {
                                ForEach(stores) { store in
                                    StoreCard(store: store)
                                }
                            }
                        }
                    }
                    
                    // 添加到购物清单按钮
                    Button(action: {
                        viewModel.addToShoppingList(ingredient)
                    }) {
                        HStack {
                            Image(systemName: "cart.badge.plus")
                            Text("添加到购物清单")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .padding(.top, 20)
                }
                .padding()
            }
            .navigationTitle("食材信息")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                viewModel.loadIngredientInfo(for: ingredient)
            }
            .alert("已添加到购物清单", isPresented: $viewModel.showShoppingListAlert) {
                Button("确定") { }
            }
        }
    }
}

// 品牌行组件
struct BrandRow: View {
    let brand: Brand
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(brand.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                if !brand.features.isEmpty {
                    HStack {
                        ForEach(brand.features, id: \.self) { feature in
                            Text(feature)
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.green.opacity(0.2))
                                .cornerRadius(12)
                        }
                    }
                }
            }
            
            Spacer()
            
            Text(brand.priceRange.rawValue)
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.purple.opacity(0.2))
                .cornerRadius(16)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// 商店卡片组件
struct StoreCard: View {
    let store: Store
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "building.2")
                .font(.title)
                .foregroundColor(.orange)
            
            Text(store.name)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
            
            if let website = store.website {
                Link("访问网站", destination: URL(string: website) ?? URL(string: "https://example.com")!)
                    .font(.caption)
                    .foregroundColor(.blue)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    IngredientInfoView(ingredient: Ingredient(
        name: "西兰花",
        amount: "100",
        unit: "g"
    ))
}
