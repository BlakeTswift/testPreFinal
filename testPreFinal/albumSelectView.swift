//
//  albumSelectView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 11/18/25.
//

import SwiftUI
import CSV
struct albumSelectView: View {
    @Binding var filename: String
    
    @Binding var albums: [Album]
    @Binding var selectedAlbums: [Album]
    
    @Binding var searchTerm: String
    @Binding var suggestions: [Album]
    @Binding var selectedAlbum: Album?
    var body: some View {
        NavigationStack {
            VStack {
                Text("DEMO\n \(String(describing: selectedAlbum))")
                    .multilineTextAlignment(.center)
                VStack {
                    if searchTerm.isEmpty {
                        Text("Search Something to get Started")
                            .frame(width: 200, height: 60, alignment: .center)
                            .font(.system(size: 20, weight: .bold, design: .default))
                            .padding(30)
                            .multilineTextAlignment(.center)
                    }
                    
                    else {
                        List(suggestions) { suggestion in
                            ForEach(suggestions) { suggestion in
                                NavigationLink(destination: albumView(album: suggestion)) {
                                    Text(suggestion.title)
                                    
                                }
                            }
                            
                        }

                        Button("Add") {
                            let lcCompare = searchTerm.lowercased()
                            selectedAlbums = albums.filter { $0.artist.lowercased() == lcCompare }
                            
                            
                        }
                        
                        .frame(width: 100, height: 30, alignment: .center)
                        .font(.system(size: 40, weight: .bold, design: .default))
                        .buttonStyle(.borderedProminent,)
                        .padding(30)
                    }
                    
                    
                }
                
            }
            .searchable(text: $searchTerm)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.red.opacity(0.70))
            
            .onAppear {
                readFile( )
            }
            .onChange(of: albums) { _, _ in
                if !albums.isEmpty {
                    selectedAlbums = [albums[0]]
                }
                
            }
            .onChange(of: searchTerm) { _, newValue in
                if searchTerm.isEmpty {
                    suggestions = []
                }
                else {
                    suggestions = albums.filter { $0.title.lowercased().contains(searchTerm.lowercased())
                    }
                }
            }
        }
        
        
    }
    
    func readFile()
    
    {
        Task.detached {
            print("Reading file...")
            var myAlbums: [Album] = []
            let url = await Bundle.main.url(forResource: filename, withExtension: "csv")!
            if let stream = InputStream(url: url) {
                let csv = try! CSVReader(stream: stream)
                while let row = csv.next() {
                    // print("\(row)")
                    if let id = Int(row[0]) {
                        let album = Album(id: id, title: row[1], artist: row[2],genres: row[4])
                        print(album)
                        myAlbums.append(album)
                    }
                    
                }
                
            }
            DispatchQueue.main.async {
                self.albums = myAlbums
            }
        }
    }
    
}

#Preview {
    
    @Previewable @State var albums: [Album] = []
    @Previewable @State var selectedAlbums: [Album] = []
    @Previewable @State var searchTerm: String = ""
    @Previewable @State var suggestions: [Album] = []
    @Previewable @State var selectedAlbum: Album? = nil
    
    albumSelectView(filename: .constant("demo"), albums: $albums, selectedAlbums: $selectedAlbums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum)
}
