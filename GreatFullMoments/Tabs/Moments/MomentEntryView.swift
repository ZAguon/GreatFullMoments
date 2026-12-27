//
//  MomentEntryView.swift
//  GreatFullMoments
//
//  Created by Zachary Aguon on 12/19/26.
//

import SwiftUI
import PhotosUI
import SwiftData

struct MomentEntryView: View {
    @State private var title = ""
    @State private var note = ""
    @State private var imageData: Data?
    @State private var newImage: PhotosPickerItem?
    @State private var isShowingCancelConfirmation = false
    
    @State private var errorMessage = ""
    @State private var showError = false
    
    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer
    
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Grateful For")
            .toolbar {
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark") {
                        if title.isEmpty, note.isEmpty, imageData == nil {
                            dismiss()
                        } else {
                            isShowingCancelConfirmation = true
                        }
                    }
                    .confirmationDialog("Discard Moment", isPresented: $isShowingCancelConfirmation) {
                        Button("Discard Moment", role: .destructive) {
                            dismiss()
                        }
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "checkmark"){
                        let newMoment = Moment(
                            title: title, note: note,imageData: imageData, timestamp: .now
                        )
                        dataContainer.context.insert(newMoment)
                        do {
                            try dataContainer.badgeManager.unlockBadges(newMoment: newMoment)
                            try dataContainer.context.save()
                            dismiss()
                        } catch {
                            //Dont Dismiss
                        }
                        
                    }
                    .disabled(title.isEmpty)
                }
            }            .alert("Photo Error", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
        
        }
    }
    
    func showLoadError(_ message: String) {
       errorMessage = message
       showError = true
       newImage = nil   // lets the user pick the same photo again
   }
    private var photoPicker: some View {
        PhotosPicker(selection: $newImage) {
            Group {
                if let imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    
                    } else {
                        Image(systemName: "photo.badge.plus.fill")
                            .font(.largeTitle)
                            .frame(height: 250)
                            .frame(maxWidth: .infinity)
                            .background(Color(white:0.4, opacity: 0.32))
                    }
            }
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        
            .onChange(of: newImage) {
            guard let item = newImage else {return}
            Task {
                do {
                    let data = try await item.loadTransferable(type: Data.self)
                    
                    //Ignore if user picked a different photo
                    guard newImage == item else {return}
                    
                    if let data {
                        imageData = data
                    } else {
                        //nothing was thrown, but no data came back
                        showLoadError("Photo Format is unsupported")
                    }
                    
                } catch {
                    guard newImage == item else {return }
                    print("Photo load failed: \(error)")
                    showLoadError("Unable to Load photo")
                }
                
            }
        }
    }
    
    var contentStack: some View {
        VStack(alignment: .leading) {
            TextField(text: $title) {
                Text("Title (Required)")
            }
            
            .font(.title.bold())
            .padding(.top, 48)
            Divider()
            
            TextField("Log your small wins", text: $note, axis: .vertical) .multilineTextAlignment(.leading).lineLimit(5...Int.max)
            
            photoPicker        }
        .padding()
    }
}

#Preview {
    MomentEntryView()
        .sampleDataContainer()
}
