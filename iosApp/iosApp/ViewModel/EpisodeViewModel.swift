//
// Created by Jose Maria Mata Ojeda on 25/11/25.
//

import Foundation
import Shared
import KMPNativeCoroutinesAsync
import KMPNativeCoroutinesCore
import SwiftUI

@MainActor
class EpisodeViewModel: ObservableObject {
    @Published var episodes: [EpisodeBO] = []
    @Published var searching: Bool = true
    @Published var loadingEpisodes: Bool = false
    @Published var error: Error?
    
    private var nextPage: Int = 1
    
    init () {
        if episodes.isEmpty {
            loadEpisodes()
        }
    }

    func loadEpisodes() {
        
        guard !loadingEpisodes else { return }
        loadingEpisodes = true 
        Task {
            do {
                let sequence = asyncSequence(for: UseCaseEpisode().getEpisodesFrom(page: Int32(nextPage)))
                for try await episode in sequence {
                    try await Task.sleep(nanoseconds: 50000000) //Simulamos espera corta para cada elemento (si no hay más elementos no muestra loader)
                    self.episodes.append(episode)
                }
                nextPage += 1
                searching = false
                loadingEpisodes = false
            } catch {
                searching = false
                loadingEpisodes = false
                self.error = error
                print(error)
            }
        }
    }
    
}
