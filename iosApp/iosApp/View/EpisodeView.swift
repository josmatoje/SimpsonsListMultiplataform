//
// Created by Jose Maria Mata Ojeda on 25/11/25.
//

import SwiftUI
import Shared

struct EpisodeView: View {
    @ObservedObject private var viewModel: EpisodeViewModel = EpisodeViewModel()
    
    @State var hasScrolledToEnd: Bool = false

    var body: some View {
        VStack {
            if viewModel.searching {
                VStack {
                    Spacer()
                    ProgressView()
                        .controlSize(.extraLarge)
                    Spacer()
                }
            } else if !viewModel.episodes.isEmpty {
                NavigationStack{
                    Text("Simpsons Episodes List")
                        .titleBlack()
                    EndDetectionScrollView(axis: .vertical, showsIndicators: false, showBounce: true, hasScrolledToEnd: $hasScrolledToEnd) {
                        LazyVStack(spacing: 0, pinnedViews: .sectionHeaders) {
                            Section {
                                VStack {
                                    ForEach(viewModel.episodes, id: \.id) { episode in
                                        NavigationLink {
                                            EpisodeDetailView(episode: episode)
                                        } label: {
                                            EpisodeCell(episode: episode)
                                        }
                                        .tint(.black)
                                    }
                                    if viewModel.loadingEpisodes {
                                        HStack{
                                            Spacer()
                                            ProgressView()
                                                .controlSize(.regular)
                                            Spacer()
                                        }
                                        .padding(.bottom, 8)
                                    }
                                }
                            }
                        }
                        .navigationDestination(for: EpisodeBO.self) {
                            EpisodeDetailView(episode: $0)
                        }
                        .onChange(of: hasScrolledToEnd) {
                            if hasScrolledToEnd {
                                viewModel.loadEpisodes()
                            }
                        }
                        
                    }
                    .padding(8)
                }
            } else {
                Text(viewModel.error?.localizedDescription ?? "err")
            }
        }
    }
    
    struct EpisodeCell: View {
        var episode: EpisodeBO
        
        
        var body: some View {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading) {
                    Text("#\(episode.id).")
                        .font(Font.system(size: 24, weight: .bold))
                    Text(episode.name)
                        .multilineTextAlignment(.leading)
                }
                .padding(12)
                Spacer()
                Text(episode.airdate?.toDate()?.toFormattedString() ?? "Not available")
                    .padding(5)
            }
            .background(Color.gray.opacity(0.2))
            .mask {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
            }
        }
    }
}

