import SwiftUI

struct SettingsView: View {
    @StateObject private var languageManager = LanguageManager.shared
    @State private var showLanguageSettings = false
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    // 语言设置
                    Button(action: {
                        showLanguageSettings = true
                    }) {
                        HStack {
                            Image(systemName: "globe")
                                .foregroundColor(.orange)
                                .frame(width: 24)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("语言")
                                    .font(.body)
                                    .foregroundColor(.primary)
                                
                                Text("\(languageManager.currentLanguage.flag) \(languageManager.currentLanguage.displayName)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    // 关于应用
                    HStack {
                        Image(systemName: "info.circle")
                            .foregroundColor(.blue)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("关于BibiPlate")
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            Text("版本 1.0.0")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                    
                    // 帮助与反馈
                    HStack {
                        Image(systemName: "questionmark.circle")
                            .foregroundColor(.green)
                            .frame(width: 24)
                        
                        Text("帮助与反馈")
                            .font(.body)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                } header: {
                    Text("应用设置")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                
                Section {
                    // 隐私政策
                    HStack {
                        Image(systemName: "hand.raised")
                            .foregroundColor(.purple)
                            .frame(width: 24)
                        
                        Text("隐私政策")
                            .font(.body)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    // 使用条款
                    HStack {
                        Image(systemName: "doc.text")
                            .foregroundColor(.indigo)
                            .frame(width: 24)
                        
                        Text("使用条款")
                            .font(.body)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                } header: {
                    Text("法律信息")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                
                Section {
                    // 清除缓存
                    Button(action: {
                        // TODO: 实现清除缓存功能
                    }) {
                        HStack {
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                                .frame(width: 24)
                            
                            Text("清除缓存")
                                .font(.body)
                                .foregroundColor(.red)
                            
                            Spacer()
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                } header: {
                    Text("数据管理")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
            }
            .navigationTitle("设置")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showLanguageSettings) {
                LanguageSettingsView()
            }
        }
    }
}

#Preview {
    SettingsView()
}
