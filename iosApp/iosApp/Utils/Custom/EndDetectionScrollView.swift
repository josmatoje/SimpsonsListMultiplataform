//
//  Created by Jose Maria Mata Ojeda on 27/11/25.
//

import SwiftUI


struct OffsetPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = .zero
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {}
}

struct EndDetectionScrollView<Content: View>: View {
    
    let axis: Axis.Set
    let showsIndicators: Bool
    let showBounce: Bool
    
    @Binding var hasScrolledToEnd: Bool
    
    @State private var visibleContentHeight: CGFloat = 0
    @State private var totalContentHeight: CGFloat = 0
    
    let content: () -> Content
    
    init(axis: Axis.Set, showsIndicators: Bool, showBounce: Bool, hasScrolledToEnd: Binding<Bool>, content: @escaping () -> Content) {
        self.axis = axis
        self.showsIndicators = showsIndicators
        self.showBounce = showBounce
        self.content = content
        self._hasScrolledToEnd = hasScrolledToEnd
    }
    
    var body: some View {
        ScrollView(axis, showsIndicators: showsIndicators) {
            offsetReader
            content()
                .overlay {
                    GeometryReader { geometry in
                        Color.clear.onChange(of: geometry.frame(in: .global).height) {
                            self.totalContentHeight = geometry.frame(in: .global).height //Get the total height of the scroll
                        }
                    }
                }
        }
        .ignoresSafeArea()
        .background(.clear)
        .overlay {
            GeometryReader { geometry in
                Color.clear.onChange(of: geometry.frame(in: .global).height) {
                    self.visibleContentHeight = geometry.frame(in: .global).height //Get the total height of the scroll
                }
            }
        }
        .coordinateSpace(.named("EndDetector"))
        .onPreferenceChange(OffsetPreferenceKey.self, perform: { offset in //Returns the position respect the screen everytime it change
            
//            print("(Total \(totalContentHeight) - visible: \(visibleContentHeight)) + offset: \(offset) = \((totalContentHeight - visibleContentHeight) + offset)")
                        
            if totalContentHeight < visibleContentHeight {
                hasScrolledToEnd = false
                return
            }
            if totalContentHeight != 0 && visibleContentHeight != 0 {
                if (totalContentHeight - visibleContentHeight) + offset <= 0 {
                    hasScrolledToEnd = true
                } else {
                    hasScrolledToEnd = false
                }
            } else {
                hasScrolledToEnd = false
            }
        })
        .onAppear{
            UIScrollView.appearance().bounces = showBounce
        }
    }
    
    //Allow send the value due a PreferenceKey of the position on de named contecxt of the maxY (the higest vertical position)
    private var offsetReader: some View {
          GeometryReader { geometry in
              Color.clear
                  .preference(
                      key: OffsetPreferenceKey.self,
                      value: geometry.frame(in: .named("EndDetector")).maxY
                  )
          }
          .frame(height: 0)
    }
}
