//
//  LoadingView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 12/5/25.
//

import SwiftUI

// Mock Album struct definition for completeness and to make the code runnable
// Ensure this matches your actual Album definition (or is imported).

struct LoadingView: View {
    @Binding var selectedAlbums: [Album]
    
    // Define the grid layout for the LazyVGrids
    // This creates one column that grows to fill the available space
    let gridLayout = [GridItem(.flexible())]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Person 1")
                .font(.headline)
                .padding(.horizontal)
            
            // First section for even indices
            ScrollView(.horizontal) {
                LazyVGrid(columns: gridLayout, alignment: .leading) {
                    // Use enumerated() to get both index and album
                    ForEach(Array(selectedAlbums.enumerated()), id: \.element.id) { index, album in
                        // Check if the index is even
                        if index % 2 == 0 {
                            AlbumRowView(album: album, index: index)
                        }
                    }
                }
                .padding(.horizontal)
            }
            
            Divider()
            
            Text("Person 2")
                .font(.headline)
                .padding(.horizontal)
            
            // Second section for odd indices
            ScrollView(.horizontal) {
                LazyVGrid(columns: gridLayout, alignment: .leading) {
                    // Use enumerated() again for the odd index loop
                    ForEach(Array(selectedAlbums.enumerated()), id: \.element.id) { index, album in
                        // Check if the index is odd
                        if index % 2 != 0 {
                            AlbumRowView(album: album, index: index)
                        }
                    }
                }
                .padding(.horizontal)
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
                Text("Index \(index): \(album)")
                Spacer()
            }
            .padding(8)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(5)
        }
    }
    

}
#Preview {
    @Previewable @State var selectedAlbums: [Album] = []
    
    LoadingView(selectedAlbums: $selectedAlbums)
}
