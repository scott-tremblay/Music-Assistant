import SwiftUI

struct LibraryContainer: View {
    // @State var  = Movie.previewData
    @State var displayState: LibraryDisplayState = .playlist
  //@State var hideSpoilers: Bool = false
  
  enum LibraryDisplayState {
    case playlist
    case song
  }
  
    var body: some View {
      VStack {
        Picker("displayState", selection: $displayState) {
          Text("Playlist").tag(LibraryDisplayState.playlist)
          Text("Song").tag(LibraryDisplayState.song)
        }.pickerStyle(.segmented)
          .padding()
        switch displayState {
        case .playlist: PlaylistList()
        case .song: SongList()
        }
      }
    }
}

#Preview {
    return NavigationStack {
        LibraryContainer()
            .modelContainer (ModelData.preview)
    }
}

