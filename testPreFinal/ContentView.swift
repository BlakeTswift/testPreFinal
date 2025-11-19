//
//  ContentView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 11/11/25.
//

import SwiftUI
import CSV



struct Album: Identifiable, Equatable {
    let id: Int
    var title: String
    var artist: String
    var genres: String
    
    
}

struct ContentView: View {
     var filename: String
    
    @State var albums: [Album] = []
    @State var selectedAlbums: [Album] = []
    
    @State var searchTerm: String = ""
    @State var suggestions: [Album] = []
    @State var selectedAlbum: Album? = nil
    var body: some View {
        NavigationStack {
            if let selectedAlbum = selectedAlbum {
                albumCard(album: selectedAlbum)
            } else {
                NavigationLink {
                    albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum)
                } label: {
                    albumCard(album: nil)
                }
            }
        }
        
        
        
    }
    
    @ViewBuilder
    func albumCard (album: Album?) -> some View
    {
        
        VStack {
            Image("placeHolder")
                .resizable()
                .frame(width: 200, height: 200)
                // .cornerRadius(20)
//                .overlay {
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(Color.black, lineWidth: 2)
//                }
            if album == nil  {
                 Text("No Album Selected For This Slot")
                    .frame(maxWidth: .infinity,maxHeight: 50, alignment: .leading, )
                    .aspectRatio(contentMode: .fit)
                    .multilineTextAlignment(.leading)
                    .font(.system(size: 25))
                    .fontWeight(.medium)
                    .padding(.horizontal)
                
            }
            VStack{
                if let album = album  {
                    Text(album.title)
                    
                        .multilineTextAlignment(.center)
                        .font(.system(size: 20))
                        .fontWeight(.bold)
                        .lineLimit(2)
                        .padding(.top, 10)
                    
                    
                    Text(album.artist)
                        .frame(maxWidth: .infinity,maxHeight: 50, alignment: .leading, )
                        .aspectRatio(contentMode: .fit)
                        .multilineTextAlignment(.leading)
                        .font(.system(size: 20))
                        .fontWeight(.medium)
                        .padding(.horizontal)
                }
                
            }
            .padding(.horizontal, 10)
            .foregroundStyle(.black)
            .background(Gradient(colors: [.gray.opacity(0.7), .white.opacity(0.7), .gray.opacity(0.7)]))
            .cornerRadius(20)
            .shadow(radius: 10)
                
        }
        .frame(maxWidth: 220, maxHeight: 350)
        .aspectRatio(contentMode: .fit)
        .background(Color.yellow.opacity(0.55))
        .cornerRadius(20)
        .shadow(radius: 10)
        
    }
        
}


#Preview {
    ContentView(
        filename: "demo")
}
