//
//  LoadingView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 12/5/25.
//

import SwiftUI

struct LoadingView: View {
    
    @State private var recommendedAlbum: Album? = nil
    
    @Binding var selectedAlbums: [Album]
    @Binding var albums: [Album]

    @State private var dict : [String: Int] = [:]
    @State private var genres : [String] = ["Hip Hop", "Jazz", "Rap", "Pop", "Rock", "Classical", "Soul", "R&B", "Country", "Emo", "Metal"]

    let gridLayout = [GridItem(.flexible())]
    
    @State private var ready: Bool = false
    
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack {
            if ready == true {

                albumCard(album: recommendedAlbum)
                    .padding(40)
                Spacer()
                Text("WOW great taste why don't you try again?")
                    .font(.system(size: 30))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .shadow(radius: 5)
                    .padding(20)
                    .fontWeight(.heavy)
                HStack {
                    Spacer()
                    Button{
                        dismiss()
                    }
                    label:{
                        Circle()
                            .frame(width: 100)
                            .foregroundStyle(.green)
                    }
                    .overlay {
                        Text("Back")
                            .font(.system(size: 30))
                            .fontWeight(.heavy)
                            .foregroundStyle(.white)
                    }
                    .padding(20)
                }
            }
            
            
            else {
              
                Button("Let's Go!")
                {
                    self.recommendedAlbum = FinalAlbumRecommendation(selectedAlbums: selectedAlbums)
                    ready.toggle()
                }
                .buttonStyle(.borderedProminent)
                .font(.system(size: 80))
            Text("Are you ready to see what we know you will love?")
                .font(.system(size: 50))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .shadow(radius: 5)
                .padding(.bottom, 100)
                .fontWeight(.heavy)
            
        }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.gray.opacity(0.5))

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
    
    func FinalAlbumRecommendation(selectedAlbums: [Album]) -> Album
    
    {
        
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
        if start.isEmpty {
            print("No suitable recommendation found. Returning empty album.")
            return Album.empty
        }
        if start.count > 20 {
            
            if start.count >= 20 {
                start = Array(start[10..<20]).shuffled()
            } else {
                
                start.shuffle()
            }
        }
        
        print(start)
        print("Winner")
        print(start[0])
        return (start[0])
        
    }
    
    @ViewBuilder
    func albumCard (album: Album?) -> some View
    {
        
        VStack {
            if album != .empty {
                if let urlString = album?.url, let url = URL(string: urlString) {
                    AsyncImage(url: url)
                        .frame(width: 220, height: 220)
                } else {
                    Image("placeHolder")
                        .resizable()
                        .frame(width: 220, height: 220)
                }
                
                if album == nil  {
                    Text("Empty")
                        .frame(maxWidth: .infinity,maxHeight: 100, alignment: .center, )
                        .aspectRatio(contentMode: .fit)
                        .multilineTextAlignment(.center)
                        .font(.system(size: 26))
                        .fontWeight(.medium)
                        .padding(.horizontal)
                    
                }
                
                VStack{
                    if let album = album  {
                        Text(album.title)
                        
                            .multilineTextAlignment(.center)
                            .font(.system(size: 20))
                            .fontWeight(.bold)
                            .lineLimit(4)
                            .padding(.top, 24)
                        
                        
                        Text(album.artist)
                            .frame(maxWidth: .infinity,maxHeight: 50, alignment: .leading, )
                            .aspectRatio(contentMode: .fit)
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 20))
                            .fontWeight(.medium)
                            .padding(.horizontal)
                    }
                    
                }
                .padding(.horizontal, 20)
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
        .frame(width: 250, height: 400)
        .aspectRatio(contentMode: .fit)
        .background(Color.white.opacity(0.55))
        .cornerRadius(20)
        .shadow(radius: 10)
        
    }
}

#Preview {
    @Previewable @State var selectedAlbums: [Album] = [.butterfly, .rainbows]
    
    LoadingView(selectedAlbums: $selectedAlbums, albums: $selectedAlbums)
}
