//
//  HomeView.swift
//  Pawsibility
//
//  Created by Ishauna Marie Alexander on 2/27/26.
//

import SwiftUI

struct HomeView: View{
    @State var recievedText: String = ""
    @State private var currentQuote: String = ""
    @State private var topImage: String = ""
    @State private var bottomImage: String = ""
    @State private var showWinPopup = false
    @State private var counter: Int = 0
    
    let quotes = ["Bark", "Woof", "Bork", "Boof", "Yip", "Yap", "Bow-Wow", "Awoo", "Bau Bau", "Blaf Blaf", "Woke Woke", "Bub Bub", "Gav Gav", "Arf Arf"]
    
    let photos = ["dog1", "dog2", "dog3", "dog4", "dog5", "dog6", "dog7", "dog8"]
    
    let action = LocalizedStringKey("")
    
    var randomQuote: String{
        quotes.randomElement() ?? ""
    }
    var randomImage: String{
        photos.randomElement() ?? ""
    }
    func createNewItem() {
        currentQuote = quotes.randomElement() ?? ""
        topImage = photos.randomElement() ?? ""
        bottomImage = photos.randomElement() ?? ""
    }
    
    var body: some View {
        ZStack{
            Color(.newBrown)
                .ignoresSafeArea()
            VStack{
                Text("Counter: \(counter)")
                    .font(.largeTitle)
                
                if !topImage.isEmpty{
                    Image(topImage)
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                
                if !bottomImage.isEmpty{
                    Image(bottomImage)
                        .resizable()
                        .scaledToFit()
                }
                Text(currentQuote)
                    .font(.headline)
                    .padding()
                    .toolbar{
                        
                        ToolbarItem(placement: .bottomBar){
                            Button("Randomize Dog"){
                                
                                counter += 1
                                
                                createNewItem()
                                if topImage == bottomImage{
                                    showWinPopup = true
                                }
                            }
                        }
                    }
            }
            .padding()
            .onAppear{
                createNewItem()
            }
            .alert("You Win!", isPresented: $showWinPopup){
                    Button("Nice!") {
                        showWinPopup = false
                        counter = 0
                    }
            }
        }
    }
}
