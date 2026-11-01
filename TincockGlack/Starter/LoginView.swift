//
//  LoginView.swift
//  tincockGlack
//
//  Created by User on 12.09.2026.
//

import SwiftUI
import SwiftData
struct LoginView: View {
    @Environment(ProfileManager.self) private var profileManager
    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) var colorScheme
    @Binding var screenManager: ScreenManager
    @Binding var nowProfile: Profile?
    @State private var errorModel = ErrorModel(name: "Ошибка", error: "")
    @State private var nickName: String = ""
    @State private var password: String = ""
    @State private var showPassword = false
    @State private var isShowErrorAlert = false
    @State private var isFieldDisabled = false
    var body: some View {
        VStack(alignment: .leading) {
            Text("Введите имя")
                .font(Font.custom("Neue Haas Unica W1G", size: 40))
                .fontWeight(.bold)
                .padding(.bottom, 9)
            Text("Чтобы войти или стать клиентом")
                .font(Font.custom("Neue Haas Unica W1G", size: 18))
                .foregroundStyle(.gray)
            if showPassword {
                nowProfile!.avatarImage(colorScheme: colorScheme)
                    .frame(width: 60,height: 60)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            TextField("Никнейм", text: $nickName)
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
                .background {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                }
                .frame(width: 300)
                .padding(.bottom, 9)
                .foregroundStyle(isFieldDisabled == true ? .gray : colorScheme == .light ? .black : .white)
                .disabled(isFieldDisabled)
            if showPassword {
                SecureField("Пароль", text: $password)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)
                    .background {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                    }
                    .frame(width: 300)
                    .padding(.bottom, 9)
            }
            Button {
                if showPassword{
                    if nickName != "" && password != ""{
                        if nowProfile!.password == password {
                            screenManager.screenState = .home
                        } else {
                            errorModel.error = "Неверный пароль"
                            isShowErrorAlert = true
                        }
                    }
                    else{
                        errorModel.error = "Пустое имя"
                        isShowErrorAlert = true
                    }
                } else {
                    if nickName != ""{
                        if !profileManager.isNicknameAvailable(nickName: nickName) {
                            showPassword = true
                            isFieldDisabled = true
                            nowProfile = profileManager.getModel(nickName: nickName)
                        } else {
                            errorModel.error = "Не найдено"
                            isShowErrorAlert = true
                        }
                    }
                    else{
                        errorModel.error = "Пустое имя"
                        isShowErrorAlert = true
                    }
                }
            } label: {
                Text("Продолжить")
                    .foregroundStyle(.black)
            }
            .alert(Text(errorModel.name), isPresented: $isShowErrorAlert, actions: {
                Button("Ok") {}
                
            }, message: {
                Text(errorModel.error)
            })
            .frame(width: 300)
            .padding(.vertical, 16)
            .background {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.lsBackgroundcolor)
            }
            Spacer()
            Button("Зарегистрироваться"){
                screenManager.screenState = .registration
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .frame(width: 300)
        Spacer()
    }
}

#Preview {
    @Previewable @State var screenManager = ScreenManager(screenState: .login)
    @Previewable @State var nowProfile: Profile? = nil
    let preview = PreviewModel()
    preview.addPrevAcc()
    return LoginView(screenManager: $screenManager, nowProfile: $nowProfile)
        .environment(ProfileManager(modelContext: preview.modelContainer.mainContext))
        .modelContainer(preview.modelContainer)
}
