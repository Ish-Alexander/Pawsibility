//
//  Cats.swift
//  Pawsibility
//
//  Created by Ishauna Marie Alexander on 2/27/26.
//

import SwiftUI

struct Cats: View{
    @State var recievedText: String = ""
    @State private var currentQuote: String = ""
    @State private var topImage: String = ""
    @State private var bottomImage: String = ""
    @State private var showWinPopup = false
    @State private var counter: Int = 0
    
    let quotes = ["Meow", "Purr", "Mau", "Miau", "Miaou", "Mjau", "Nyaa", "Meo Meo", "Mew", "Miao", "Muwaa", "Mjan"]
    
    let photos = ["cat1", "cat2", "cat3", "cat4", "cat5", "cat6", "cat7", "cat8", "cat9"]
    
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
                
                if !topImage.isEmpty {
                    Image(topImage)
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                if !bottomImage.isEmpty {
                    Image(bottomImage)
                        .resizable()
                        .scaledToFit()
                        .padding()
                }
                Text(currentQuote)
                    .font(.headline)
                    .padding()
                    .toolbar{
                        
                        ToolbarItem(placement: .bottomBar){
                            Button("Randomize Cat"){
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
                Button("Nice!"){
                    showWinPopup = false
                    counter = 0
                }
            }
        }
    }
}
