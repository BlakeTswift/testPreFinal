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
    
    static var empty: Album {
        Album(id: 0, title: "", artist: "", genres: "")
    }
}



struct ContentView: View {
    var filename: String
    
    @State private var path = NavigationPath()
    
    @State var albums: [Album] = [Album(id: 1, title: "test1", artist: "", genres: ""), Album(id: 1, title: "test2", artist: "", genres: "")]
    @State var selectedAlbums: [Album] = [.empty, .empty, .empty, .empty, .empty, .empty]
    
    @State var searchTerm: String = ""
    @State var suggestions: [Album] = []
    @State var selectedAlbum: Album? = nil
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                LazyVGrid(columns: columns , spacing: 20) {
                    ForEach(0..<selectedAlbums.count, id: \.self) { index in
                        let album = selectedAlbums[index]
                        NavigationLink {
                            albumSelectView(index: index, selectedAlbums: $selectedAlbums, filename: filename, albums: $albums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
                        } label: {
                            albumCard(album: album)
                        }
                        // .border(Color.red)
                    }
                }
                // .border(Color.blue)
            }
            //            if let selectedAlbum = selectedAlbum {
            //                albumCard(album: selectedAlbum)
            //            } else {
            //                HStack {
            //                    VStack {
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                    }
            //                    .padding()
            //
            //                    Spacer()
            //                    VStack {
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                        Spacer()
            //                        NavigationLink {
            //                            albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
            //                        } label: {
            //                            albumCard(album: nil)
            //                        }
            //                    }
            //                    .padding()
            //                }
            //                Button ("Finished"){
            //                    //evaluation
            //                }
            //                .buttonStyle(.borderedProminent)
            //                .font(.system(size: 40, weight: .bold, design: .default))
            //
            //            }
            //        }
            
            
        }
    }
    
    @ViewBuilder
    func albumCard (album: Album?) -> some View
    {
        
        VStack {
            Image("placeHolder")
                .resizable()
                .frame(width: 110, height: 110)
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
        .frame(width: 125, height: 200)
        .frame(maxWidth: 125, maxHeight: 200)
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
