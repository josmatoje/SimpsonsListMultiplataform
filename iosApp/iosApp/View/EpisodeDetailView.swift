//
// Created by Jose Maria Mata Ojeda on 26/11/25.
//

import SwiftUI
import Shared

struct EpisodeDetailView: View {
    var episode: EpisodeBO
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                ScrollView {
                    RemoteImage(url: URL(string: episode.imagePath))
                        .frame(width: geometry.size.width, height: geometry.size.height/2)
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Air date:")
                                .bold()
                                .padding(.trailing, 10)
                                .padding(.leading, 1)
                                .padding(.vertical, 1)
                            
                            Text(episode.airdate?.toDate()?.toFormattedString() ?? "Not available")
                            Spacer()
                        }
                        VStack(alignment: .leading) {
                            Text("Synopsis:")
                                .underline()
                                .padding(.leading, 1)
                            Text(episode.synopsis)
                                .multilineTextAlignment(.leading)
                            Spacer()
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                    }
                }
                .onAppear{
                    UIScrollView.appearance().bounces = false
                }
            }
            .padding(8)
            .statusBarHidden(true)
            .navigationBarTitle("\(episode.name)", displayMode: .inline)
        }
    }
}
