//
//  albumView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 11/17/25.
//

import SwiftUI

struct albumView: View {
    var album: Album
    
    var body: some View {
        VStack {
            HStack {
                VStack {
                Text(album.title)
                    .font(.system(size: 40, weight: .bold))
                    HStack {
                        Text(album.artist)
                            .font(.system(size: 20, weight: .bold))
                    }
                }
                Spacer()
            }
            .padding(15)
            .background()
            
            .cornerRadius(15)
            .padding(15)
            VStack {
                Text(album.genres)
                    .padding(15)
                    .font(.system(size: 15, weight: .bold))
                    .multilineTextAlignment(.center)
                    .lineSpacing(5)
                    .lineLimit(4)
                    .frame(maxWidth: 300)
                    .background(Color.white)
                
                    .cornerRadius(15)
                
                Spacer()
            }
            .padding(7)
        }
        .fontDesign(.monospaced)
        .cornerRadius(10)
        .background(Image("placeHolder").resizable().aspectRatio(contentMode: .fill).ignoresSafeArea())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        
        
    }
}

#Preview {
    @Previewable @State var album: Album = Album(id: 1, title: "My Album", artist: "XYZ", genres: "Rock, Pop, Jazz, Hip Hop, Soul, R&B, Funk, Soul, Jazz, Blues, Country, Gospel, World Music, Latin, World Music", url: "")
    albumView(album: album)
}
