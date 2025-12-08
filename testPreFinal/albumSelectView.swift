//
//  albumSelectView.swift
//  testPreFinal
//
//  Created by Trytten, Blake - Student on 11/18/25.
//

import SwiftUI
import CSV
struct albumSelectView: View {
    var index: Int
    @Binding var selectedAlbums: [Album]
    
    var filename: String
    
    @Binding var albums: [Album]
    
    @Binding var searchTerm: String
    @Binding var suggestions: [Album]
    @Binding var selectedAlbum: Album?
    @Binding var path: NavigationPath

    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        // NavigationStack {
            VStack {
                Text("albums: \(albums.count)")
                Text("selectedAlbums: \(selectedAlbums.count)")
                Text("suggestions: \(suggestions.count)")
                VStack {
                    if let selectedAlbum = selectedAlbum {
                        albumView(album: selectedAlbum)
                            .frame(width: 400, height: 400, alignment: .center)
                            .padding(.vertical, 50)
                            
                    }
                    
                    if searchTerm.isEmpty && selectedAlbum == nil  {
                        Text("Search Something to get Started")
                            .frame(maxWidth: 300, maxHeight: .infinity, alignment: .center)
                            .font(.system(size: 50, weight: .bold, design: .default))
                            .padding(30)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                            .shadow(radius: 5, x: 5, y: 5)
                    }
                    
                    else if selectedAlbum == nil {
                        List {
                            ForEach(suggestions) { suggestion in
                                Button {
                                    selectedAlbum = suggestion
                                    searchTerm = ""
                                } label: {
                                    Text(suggestion.title)
                                      //  .listRowBackground(.yellow)
                                }
//                                NavigationLink(destination: albumView(album: suggestion)) {
//                                    Text(suggestion.title)
//                                    
//                                }
                            }
                            
                        }
                        .scrollContentBackground(.hidden)
                        .tint(.black)
                        .listRowSpacing(5)
                        
                        .frame(maxWidth: 300)
                        
                        
                        

                    }
                    else {
                        // NavigationLink(destination: ContentView(filename: "demo")) {
                            Button {
                                if let selectedAlbum = selectedAlbum {
                                    selectedAlbums[index] = selectedAlbum
                                }
        
//                                let lcCompare = searchTerm.lowercased()
//                                selectedAlbums = albums.filter { $0.artist.lowercased() == lcCompare }
//                                // path = NavigationPath()
                                searchTerm = ""
                                selectedAlbum = nil
                                dismiss()
                            } label: {
                                Text("Add")
                                    .frame(width: 100, height: 30, alignment: .center)
                                    .font(.system(size: 40, weight: .bold, design: .default))
                                    .buttonStyle(.borderedProminent,)
                                    .padding(30)
                            }
                        // }
                    }
                    
                }
                
            }
            .searchable(text: $searchTerm)
        //    .tint(.white)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.red.opacity(0.70))
            
            .onAppear {
                readFile( )
            }
//            .onChange(of: albums) { _, _ in
//                if !albums.isEmpty {
//                    selectedAlbums = [albums[0]]
//                }
//                
//            }
            .onChange(of: searchTerm) { _, newValue in
                let personID = index % 2
                if searchTerm.isEmpty {
                    suggestions = []
                }
                else {
                    var start = albums.filter { $0.title.lowercased().contains(searchTerm.lowercased())
                    }
                    if personID == 0 {
                        for i in 0..<3 {
                            let locIndex = 2 * i
                            let locAlbum = selectedAlbums[locIndex]
                            if locAlbum != Album.empty {
                                if start.contains(locAlbum) {
                                    start.removeAll(where: { $0 == locAlbum })
                                }
                            }
                        }
                    } else {
                        for i in 0..<3 {
                            let locIndex = 2 * i + 1
                            let locAlbum = selectedAlbums[locIndex]
                            if locAlbum != Album.empty {
                                if start.contains(locAlbum) {
                                    start.removeAll(where: { $0 == locAlbum })
                                }
                            }
                        }

                    }
                    suggestions = start
                }
            }
         // }
        
        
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
                        let album = Album(id: id, title: row[1], artist: row[2],genres: row[4], url: row[7])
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
    @Previewable @State var path = NavigationPath()

    NavigationStack {
        albumSelectView(index: 0, selectedAlbums: $selectedAlbums, filename: "demo", albums: $albums, searchTerm: $searchTerm, suggestions: $suggestions, selectedAlbum: $selectedAlbum, path: $path)
    }
}
