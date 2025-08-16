import SwiftUI

struct PublishView: View {
    @StateObject private var viewModel = PublishViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // 模式选择
                Picker("发布模式", selection: $viewModel.publishMode) {
                    Text(localizedString(.recipe)).tag(PublishMode.recipe)
                    Text(localizedString(.achievement)).tag(PublishMode.achievement)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
                
                // 根据模式显示不同的表单
                if viewModel.publishMode == .recipe {
                    RecipeFormView(viewModel: viewModel)
                } else {
                    AchievementFormView(viewModel: viewModel)
                }
                
                Spacer()
            }
            .navigationTitle(localizedString(.publish))
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(localizedString(.publish)) {
                        viewModel.publish()
                    }
                    .disabled(!viewModel.canPublish)
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(localizedString(.cancel)) {
                        dismiss()
                    }
                }
            }
            .alert(localizedString(.publishSuccess), isPresented: $viewModel.showSuccessAlert) {
                Button(localizedString(.done)) {
                    dismiss()
                }
            }
            .alert(localizedString(.publishFailed), isPresented: $viewModel.showErrorAlert) {
                Button(localizedString(.done)) { }
            } message: {
                Text(viewModel.errorMessage)
            }
        }
    }
}

// 菜谱表单
struct RecipeFormView: View {
    @ObservedObject var viewModel: PublishViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 标题
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.recipeTitle))
                        .font(.headline)
                    
                    TextField(localizedString(.recipeTitle), text: $viewModel.recipeTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                // 描述
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.recipeDescription))
                        .font(.headline)
                    
                    TextField(localizedString(.recipeDescription), text: $viewModel.recipeDescription)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                // 主图
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.selectImage))
                        .font(.headline)
                    
                    Button(action: {
                        viewModel.selectImage()
                    }) {
                        if let image = viewModel.selectedImage {
                            Image(uiImage: image)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 200)
                                .clipped()
                                .cornerRadius(12)
                        } else {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 200)
                                .overlay(
                                    VStack {
                                        Image(systemName: "camera")
                                            .font(.largeTitle)
                                            .foregroundColor(.gray)
                                        Text(localizedString(.clickToSelectImage))
                                            .foregroundColor(.gray)
                                    }
                                )
                        }
                    }
                }
                
                // 配料
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                                            Text(localizedString(.ingredients))
                        .font(.headline)
                        
                        Spacer()
                        
                        Button(localizedString(.addIngredient)) {
                            viewModel.addIngredient()
                        }
                        .foregroundColor(.orange)
                    }
                    
                    ForEach(viewModel.ingredients.indices, id: \.self) { index in
                        IngredientInputRow(
                            ingredient: $viewModel.ingredients[index],
                            onDelete: {
                                viewModel.removeIngredient(at: index)
                            }
                        )
                    }
                }
                
                // 步骤
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(localizedString(.steps))
                            .font(.headline)
                        
                        Spacer()
                        
                        Button(localizedString(.addStep)) {
                            viewModel.addStep()
                        }
                        .foregroundColor(.orange)
                    }
                    
                    ForEach(viewModel.steps.indices, id: \.self) { index in
                        StepInputRow(
                            step: $viewModel.steps[index],
                            onDelete: {
                                viewModel.removeStep(at: index)
                            }
                        )
                    }
                }
                
                // 基本信息
                VStack(alignment: .leading, spacing: 15) {
                    Text("基本信息")
                        .font(.headline)
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("\(localizedString(.cookingTime))（\(localizedString(.minutes))）")
                                .font(.subheadline)
                            
                            TextField("30", value: $viewModel.cookingTime, format: .number)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.numberPad)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(localizedString(.servings))
                                .font(.subheadline)
                            
                            TextField("2", value: $viewModel.servings, format: .number)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.numberPad)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(localizedString(.difficulty))
                            .font(.subheadline)
                        
                        Picker(localizedString(.difficulty), selection: $viewModel.difficulty) {
                            ForEach(Recipe.Difficulty.allCases, id: \.self) { difficulty in
                                Text(difficulty.rawValue).tag(difficulty)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                }
            }
            .padding()
        }
    }
}

// 成果分享表单
struct AchievementFormView: View {
    @ObservedObject var viewModel: PublishViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 成品图
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.selectImage))
                        .font(.headline)
                    
                    Button(action: {
                        viewModel.selectImage()
                    }) {
                        if let image = viewModel.selectedImage {
                            Image(uiImage: image)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 250)
                                .clipped()
                                .cornerRadius(12)
                        } else {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 250)
                                .overlay(
                                    VStack {
                                        Image(systemName: "camera")
                                            .font(.largeTitle)
                                            .foregroundColor(.gray)
                                        Text(localizedString(.clickToSelectImage))
                                            .foregroundColor(.gray)
                                    }
                                )
                        }
                    }
                }
                
                // 描述
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.achievementDescription))
                        .font(.headline)
                    
                    TextField(localizedString(.achievementDescription), text: $viewModel.achievementDescription, axis: .vertical)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .lineLimit(4...6)
                }
                
                // 关联菜谱（可选）
                VStack(alignment: .leading, spacing: 8) {
                    Text(localizedString(.relatedRecipe))
                        .font(.headline)
                    
                    TextField(localizedString(.relatedRecipeSearch), text: $viewModel.relatedRecipeSearch)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
            .padding()
        }
    }
}

// 配料输入行
struct IngredientInputRow: View {
    @Binding var ingredient: Ingredient
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            TextField(localizedString(.ingredientName), text: $ingredient.name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            TextField(localizedString(.amount), text: $ingredient.amount)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(width: 80)
            
            TextField(localizedString(.unit), text: $ingredient.unit)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(width: 80)
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
        }
    }
}

// 步骤输入行
struct StepInputRow: View {
    @Binding var step: CookingStep
    let onDelete: () -> Void
    
    var body: some View {
        HStack(alignment: .top) {
            Text("\(step.order)")
                .font(.headline)
                .foregroundColor(.orange)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 8) {
                TextField(localizedString(.steps), text: $step.description, axis: .vertical)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .lineLimit(2...4)
                
                HStack {
                    TextField("\(localizedString(.cookingTime))（\(localizedString(.minutes))）", value: $step.time, format: .number)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .frame(width: 120)
                    
                    TextField(localizedString(.tips), text: Binding(
                        get: { step.tips ?? "" },
                        set: { step.tips = $0.isEmpty ? nil : $0 }
                    ))
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
        }
    }
}

#Preview {
    PublishView()
}
