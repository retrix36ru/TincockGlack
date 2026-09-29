//
//  PhotoPicker.swift
//  tincockGlack
//
//  Created by User on 14.09.2026.
//

import SwiftUI
import PhotosUI
import Observation

@Observable
class PhotoPickerModel {
    private(set) var selectedImage: UIImage? = nil
    var imageSelection: PhotosPickerItem? = nil {
        didSet {
            setImage(from: imageSelection)
        }
    }
    
    private func setImage(from selection: PhotosPickerItem?){
        guard let selection else { return }
        
        Task{
            if let data = try? await selection.loadTransferable(type: Data.self){
                if let uiImage = UIImage(data: data) {
                    selectedImage = uiImage
                }
            }
        }
    }
}
