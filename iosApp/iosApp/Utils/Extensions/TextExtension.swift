//
//  Created by Jose Maria Mata Ojeda on 27/11/25.
//

import SwiftUI

extension Text {
    

    func simpleGray() -> some View {
        self
            .font(.custom("Bradley Hand", size: 20))
            .foregroundColor(Color.gray)
    }
    
    func titleBlack() -> some View {
        self
            .font(.system(size: 32, weight: .bold, design: .default))
            .foregroundColor(.black)
            .padding(22)
    }
    
}
