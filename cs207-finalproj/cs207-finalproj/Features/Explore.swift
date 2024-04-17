//
//  WhatsHotNew.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import MusicKit
import SwiftData

struct Explore: View {
    @Query(sort: \Song.name) var alreadyAddedSongs: [Song]
    let topChartLoader = TopChartLoader()
    
    var body: some View {
        
        VStack {
            Text("Explore")
                .font(.title)
            
            Spacer()
            
            VStack(alignment: .leading) {
                switch topChartLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let topChartSongs):
                    TopChartView(topChartSongs: topChartSongs,
                    alreadyAddedSongs: alreadyAddedSongs)
                }
            }
            .task {
                await topChartLoader.loadTopChartsSongs()
            }
            
        }
        
    }
}

struct TopChartView: View {
    let topChartSongs: MusicCatalogChartsResponse
    var alreadyAddedSongs: [Song]
    
    var body: some View {
        Text("Top Charts")
            .font(.title2)
            .fontWeight(.bold)
                
        ForEach(topChartSongs.songCharts) {chart in
            Text("Top 10 Played Songs in the US")
                .font(.title3)
            
            List(chart.items) {song in
                SongRow(alreadyAdded: isAlreadyAdded(song: song, songs: alreadyAddedSongs), song: song)
            }
        }
    }
}

#Preview {
    Explore()
}

