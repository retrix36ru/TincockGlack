//
//  RegisterView.swift
//  tincockGlack
//
//  Created by User on 12.09.2026.
//

import SwiftUI
import SwiftData
import PhotosUI

struct RegisterView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) var colorScheme
    @Environment(ProfileManager.self) private var profileManager
    @FocusState private var nickNameFocus: Bool
    @FocusState private var passwordFocus: Bool
    @Binding var screenManager: ScreenManager
    @Binding var nowProfile: Profile?
    @State private var nickName: String = ""
    @State private var password: String = ""
    @State private var photoPickerModel  = PhotoPickerModel()
    @State private var gender = Gender.none
    @State private var isShowErrorAlert = false
    @State private var errorModel = ErrorModel(name: "Ошибка", error: "")

    var body: some View {
        VStack(alignment: .leading){
            Text("Введите имя")
                .font(Font.custom("Neue Haas Unica W1G", size: 40))
                .fontWeight(.bold)
                .padding(.bottom, 9)
            Text("Чтобы стать клиентом")
                .font(Font.custom("Neue Haas Unica W1G", size: 18))
                .foregroundStyle(.gray)
            TextField("Никнейм", text: $nickName)
                .focused($nickNameFocus)
                .onAppear{
                    nickNameFocus = true
                }
                .onSubmit {
                    passwordFocus = true
                }
                .padding(.vertical, 12)
                   .padding(.horizontal, 16)
                   .background {
                       RoundedRectangle(cornerRadius: 8)
                           .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                   }
                   .frame(width: 300)
                .padding(.bottom, 9)
            SecureField("Пароль", text: $password)
                .focused($passwordFocus)
                .padding(.vertical, 12)
                   .padding(.horizontal, 16)
                   .background {
                       RoundedRectangle(cornerRadius: 8)
                           .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                   }
                   .frame(width: 300)
                .padding(.bottom, 9)
            HStack{
                Text("Выбрать пол: ")
                Spacer()
                Menu{
                    Button("Мужчина") {
                        gender = .male
                    }
                    Button("Женщина") {
                        gender = .female
                    }
                    Button("Фурри") {
                        gender = .furry
                    }
                } label: {
                    switch gender {
                    case .none:
                        Image(systemName: "figure.stand.dress.line.vertical.figure")
                    case .male:
                        Image(systemName: "figure.stand")
                    case .female:
                        Image(systemName: "figure.stand.dress")
                    case .furry:
                        Image(systemName: "cat.fill")
                    }
                }
                .foregroundStyle(colorScheme == .light ? .black : .white)
            }
            .frame(width: 300)
            HStack{
                PhotosPicker(selection: $photoPickerModel.imageSelection, matching: .images) {
                          Text("Выбрать картинку")
                        .foregroundStyle(.gray)
                        }
    
                .padding(.horizontal, 4)
                .padding(.vertical, 6)
                .background {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                }
                Spacer()
                if let image = photoPickerModel.selectedImage {
                    Image(uiImage: image)
                        .resizable()
                        .clipShape(Circle())
                        .frame(width: 60,height: 60)
                        .shadow(radius: 4)
                        
                } else {
                    Image(systemName: "person.fill")
                        .resizable()
                        .padding()
                        .frame(width: 60,height: 60)
                        .background(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                
            }
            .frame(width: 300, height: 120)
            Button {
                if nickName == "" || password == "" || gender == Gender.none || photoPickerModel.selectedImage == nil {
                    errorModel.error = "Не все параметры выбраны"
                    isShowErrorAlert = true
                } else {
                    if profileManager.isNicknameAvailable(nickName: nickName) {
                        if let profile = profileManager.addAcc(nickname: nickName, password: password, avatar: (photoPickerModel.selectedImage?.pngData())!, sex: gender){
                            nowProfile = profile
                            screenManager.screenState = .home
                        } else{
                            errorModel.error = "Аккаунт не удалось сохранить, проверьте правильность вводимых данных"
                            isShowErrorAlert = true
                        }
                    } else {
                        errorModel.error = "Такое ник уже используется"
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
        }
        .padding(.trailing, 34)
        Spacer()
    }
}

#Preview {
    @Previewable @State var screenManager = ScreenManager(screenState: .registration)
    @Previewable @State var nowProfile: Profile? = nil
    let preview = PreviewModel()
    preview.addPrevAcc()
    return RegisterView(screenManager: $screenManager, nowProfile: $nowProfile)
        .environment(ProfileManager(modelContext: preview.modelContainer.mainContext))
        .modelContainer(preview.modelContainer)
}
