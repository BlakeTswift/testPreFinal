//
//  ContentView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 11/11/25.
//

import SwiftUI
import CSV

//Look into web scrapping / getting URL scource

struct Album: Identifiable, Equatable , Hashable {
    let id: Int
    var title: String
    var artist: String
    var genres: String
    var url: String

    static var empty: Album {
        Album(id: 0, title: "", artist: "", genres: "", url: "")
    }
    
    // 1,To Pimp a Butterfly,Kendrick Lamar,"March 15, 2015","Conscious Hip Hop, Jazz Rap, West Coast Hip Hop",95,"28,594 ratings",https://www.albumoftheyear.org/album/29250-kendrick-lamar-to-pimp-a-butterfly.php

    static var butterfly: Album {
        Album(id: 1, title: "To Pimp a Butterfly", artist: "Kendrick Lamar", genres: "Conscious Hip Hop, Jazz Rap, West Coast Hip Hop", url: "https://www.albumoftheyear.org/album/29250-kendrick-lamar-to-pimp-a-butterfly.php")
    }
    //3,In Rainbows,Radiohead,"October 10, 2007","Art Rock, Alternative Rock",94,"19,366 ratings",https://www.albumoftheyear.org/album/363-radiohead-in-rainbows.php
    static var rainbows: Album {
        Album(id: 3, title: "In Rainbows", artist: "Radiohead", genres: "Art Rock, Alternative Rock", url: "https://www.albumoftheyear.org/album/363-radiohead-in-rainbows.php")
    }
}



struct ContentView: View {
    var filename: String
    
    @State private var path = NavigationPath()
    
    @State var albums: [Album] = [Album(id: 1, title: "test1", artist: "", genres: "", url: ""), Album(id: 1, title: "test2", artist: "", genres: "", url: "")]
    @State var selectedAlbums: [Album] = [.empty, .empty, .empty, .empty, .empty, .empty]
    
    @State var searchTerm: String = ""
    @State var suggestions: [Album] = []
    @State var selectedAlbum: Album? = nil
    
    @State var noNil: Int = 0
    let columns = [
        //even numbers are the 1st person odd are the 2nd person
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                Button("debug") {
                    noNil = 6
                    
                }
                if noNil == 6 {
                    NavigationLink {
                        LoadingView(selectedAlbums: $selectedAlbums, albums: $albums)
                    } label: {
                        Text("next")
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                LazyVGrid(columns: columns , spacing: 20) {
                    ForEach(0..<selectedAlbums.count, id: \.self) { index in
                        let album = selectedAlbums[index]
                        NavigationLink {
                            albumSelectView(index: index, selectedAlbums: $selectedAlbums, filename: filename, albums: $albums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
                        } label: {
                            albumCard(album: album)
                        }
                        .onAppear {
                            if album != .empty {
                                noNil += 1
                                
                            
                        }
                    }
                    
                }
            }
            .onAppear {
                noNil = 0
                
                }
                
            }
            
            .frame(maxWidth:.infinity, maxHeight: .infinity)
            .ignoresSafeArea(.all)
            .background(.black)
            
        }
        
    }
    
    
    @ViewBuilder
    func albumCard (album: Album?) -> some View
    {
        
        VStack {
            if album != .empty {
            if let urlString = album?.url, let url = URL(string: urlString) {
                    AsyncImage(url: url)
                    .frame(width: 110, height: 110)
            } else {
                Image("placeHolder")
                    .resizable()
                    .frame(width: 110, height: 110)
            }
            // .cornerRadius(20)
            //                .overlay {
            //                    RoundedRectangle(cornerRadius: 10)
            //                        .stroke(Color.black, lineWidth: 2)
            //                }
            if album == nil  {
                Text("Empty")
                    .frame(maxWidth: .infinity,maxHeight: 50, alignment: .center, )
                    .aspectRatio(contentMode: .fit)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 13))
                    .fontWeight(.medium)
                    .padding(.horizontal)
                
            }
            
                VStack{
                    if let album = album  {
                        Text(album.title)
                        
                            .multilineTextAlignment(.center)
                            .font(.system(size: 10))
                            .fontWeight(.bold)
                            .lineLimit(2)
                            .padding(.top, 12)
                        
                        
                        Text(album.artist)
                            .frame(maxWidth: .infinity,maxHeight: 50, alignment: .leading, )
                            .aspectRatio(contentMode: .fit)
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 10))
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
            else {
                Text("Empty")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundStyle(.cyan)
                
                    
            }
            
        }
        
        .frame(width: 125, height: 200)
        .frame(maxWidth: 125, maxHeight: 200)
        .aspectRatio(contentMode: .fit)
        .background(Color.white.opacity(0.55))
        .cornerRadius(20)
        .shadow(radius: 10)
        
    }
}



#Preview {
    ContentView(
        filename: "demo")
}
