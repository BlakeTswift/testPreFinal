//
//  LoadingView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 12/5/25.
//

import SwiftUI

struct LoadingView: View {
    @Binding var selectedAlbums: [Album]
    @Binding var albums: [Album]

    @State private var dict : [String: Int] = [:]
    @State private var genres : [String] = ["Hip Hop", "Jazz", "Rap", "Pop", "Rock", "Classical"]

    let gridLayout = [GridItem(.flexible())]
    
    var body: some View {
Button("debug")
        {
            FinalAlbumRecommendation(selectedAlbums: selectedAlbums)
        }
        VStack(alignment: .leading) {
            Text("Person 1")
                .font(.headline)
                .padding(.horizontal)
            ScrollView(.horizontal) {
                HStack {
                    ForEach(Array(selectedAlbums.enumerated()), id: \.offset) { index, album in
                        if index % 2 == 0 {
                            AlbumRowView(album: album, index: index)
                        }
                    }
                }
            }
            .padding(.horizontal)
            
            
            Text("Person 2")
                .font(.headline)
                .padding(.horizontal)
            ScrollView(.horizontal) {
                HStack {
                    ForEach(Array(selectedAlbums.enumerated()), id: \.offset) { index, album in
                        if index % 2 != 0 {
                            AlbumRowView(album: album, index: index)
                        }
                    }
                }
            }
        }
    }
}

    struct AlbumRowView: View {
        let album: Album
        let index: Int
        
        var body: some View {
            HStack {
                Image(systemName: index % 2 == 0 ? "e.square.fill" : "o.square.fill")
                    .foregroundColor(index % 2 == 0 ? .blue : .purple)
                Text("\(album.title)")
                Spacer()
            }
            .padding(8)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(5)
        }
    }

extension LoadingView {
    func getHighestGenre() -> String {
        var highestGenre: String = ""
        var highestCount: Int = 0
        for (genre, count) in dict {
            if count > highestCount {
                highestGenre = genre
                highestCount = count
            }
        }
        return highestGenre
    }
    
    func FinalAlbumRecommendation(selectedAlbums: [Album]) //-> Album
    
    {
        
        //Find The Generas
        dict = [:]
        print("\(String(describing: selectedAlbums.first?.genres))")
        for album in selectedAlbums {
            for genre in genres {
                if album.genres.contains(genre) {
                    if let value = dict[genre] {
                        dict[genre] = value + 1
                    } else {
                        dict[genre] = 1
                    }
                }
            }
        }
        print(dict)
        let highestGenre = getHighestGenre()
        print(highestGenre)
        var start = albums.filter { $0.genres.contains(highestGenre) }
        for locAlbum in selectedAlbums {
            if locAlbum != Album.empty {
                if start.contains(locAlbum) {
                    start.removeAll(where: { $0 == locAlbum })
                }
            }
        }
        
        
        print(start)

        //Return that as an album type and send it to the last screen where you can see the results
        
    }
}


#Preview {
    @Previewable @State var selectedAlbums: [Album] = [.butterfly, .rainbows]
    
    LoadingView(selectedAlbums: $selectedAlbums, albums: $selectedAlbums)
}
