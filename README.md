# BibiPlate - iOS美食分享应用

BibiPlate是一个专为美食爱好者设计的iOS应用，让用户可以分享菜谱、展示烹饪成果，并获取食材信息。

## 🌍 多语言支持

- **中文**：完整的中文界面，适合中文用户使用
- **English**：完整的英文界面，支持国际化用户
- **实时切换**：在设置页面可以随时切换语言，立即生效
- **本地存储**：语言选择会保存到本地，下次启动时自动应用

## 🍳 主要功能

### 1. 首页
- **最新菜谱分享**：浏览其他用户分享的菜谱，支持点赞和收藏
- **菜品成果**：查看用户的烹饪成果分享
- **卡片流设计**：美观的卡片式布局，便于浏览

### 2. 菜谱详情页
- **完整菜谱信息**：标题、描述、成品图、配料、步骤
- **互动功能**：点赞、收藏、添加到购物清单
- **食材信息**：点击食材可查看详细信息（别名、品牌、购买地点）

### 3. 发布页
- **新建菜谱**：创建包含标题、描述、图片、配料、步骤的完整菜谱
- **成果分享**：分享烹饪成果，可选择关联某菜谱
- **表单验证**：确保发布内容的完整性

### 4. 我的页面
- **用户信息**：头像、用户名、编辑资料
- **统计信息**：发布菜谱数、成果分享数、收藏数
- **我的发布**：查看和管理自己发布的内容
- **我的收藏**：管理收藏的菜谱

### 5. 设置页面
- **语言设置**：中英文切换，支持🇨🇳中文和🇺🇸English
- **应用信息**：版本信息、帮助反馈
- **数据管理**：清除缓存等选项

### 6. 食材信息页（支线功能）
- **食材详情**：名称、别名、分类
- **品牌信息**：常见品牌、特色、价格带
- **购买指南**：可在哪些商店购买
- **购物清单**：直接添加到购物清单

## 🛠 技术架构

- **框架**：SwiftUI
- **架构模式**：MVVM
- **数据管理**：ObservableObject + @Published
- **导航**：NavigationView + TabView
- **状态管理**：@StateObject + @State
- **本地化**：自定义本地化系统，支持中英文切换

## 📱 界面设计

- **现代UI**：采用iOS设计规范，界面简洁美观
- **响应式布局**：支持不同屏幕尺寸
- **交互反馈**：按钮状态、加载状态、错误提示
- **卡片设计**：信息层次清晰，视觉效果好
- **多语言适配**：界面元素根据语言自动调整

## 🚀 使用方法

### 安装和运行
1. 使用Xcode打开项目
2. 选择iOS模拟器或真机
3. 点击运行按钮

### 基本操作
1. **浏览菜谱**：在首页查看最新分享的菜谱
2. **查看详情**：点击菜谱卡片进入详情页
3. **发布内容**：点击底部"+"按钮创建菜谱或分享成果
4. **管理内容**：在"我的"页面查看和管理发布的内容
5. **切换语言**：在"设置"页面选择中文或英文

### 语言切换
1. 点击底部"设置"标签
2. 点击"语言"选项
3. 选择"中文"或"English"
4. 语言立即切换，无需重启应用

## 🔮 未来计划

- [ ] 图片上传功能
- [ ] 用户认证系统
- [ ] 评论和社交功能
- [ ] 搜索和筛选
- [ ] 购物清单管理
- [ ] 推送通知
- [ ] 数据持久化
- [ ] 网络API集成
- [ ] 更多语言支持（日语、韩语等）

## 📝 开发说明

### 项目结构
```
BibiPlate/
├── Localization.swift              # 本地化系统
├── Models.swift                    # 数据模型
├── MainTabView.swift               # 主界面TabView
├── HomeView.swift                  # 首页
├── HomeViewModel.swift             # 首页ViewModel
├── RecipeDetailView.swift          # 菜谱详情页
├── RecipeDetailViewModel.swift     # 菜谱详情ViewModel
├── IngredientInfoView.swift        # 食材信息页
├── IngredientInfoViewModel.swift   # 食材信息ViewModel
├── PublishView.swift               # 发布页
├── PublishViewModel.swift          # 发布页ViewModel
├── ProfileView.swift               # 我的页面
├── ProfileViewModel.swift          # 我的页面ViewModel
├── SettingsView.swift              # 设置页面
├── LanguageSettingsView.swift      # 语言设置页面
├── AchievementDetailView.swift     # 成果详情页
└── AchievementDetailViewModel.swift # 成果详情ViewModel
```

### 本地化系统
- **StringKey枚举**：定义所有需要本地化的字符串键
- **LanguageManager**：管理当前语言设置和切换
- **LocalizedString**：提供字符串本地化功能
- **UserDefaults存储**：保存用户的语言选择

### 数据流
1. ViewModel管理数据和业务逻辑
2. View通过@ObservedObject观察数据变化
3. 用户操作触发ViewModel方法
4. ViewModel更新数据，View自动刷新
5. 语言切换通过LanguageManager统一管理

## 🤝 贡献

欢迎提交Issue和Pull Request来改进这个应用！

## �� 许可证

本项目采用MIT许可证。
