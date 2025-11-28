//
//  Created by Jose Maria Mata Ojeda on 27/11/25.
//

import Foundation
import Shared

extension Kotlinx_datetimeLocalDate{
    func toDate() -> Date? {
        return Calendar.current.date(from: DateComponents(year: Int(self.year), month: Int(self.monthNumber), day: Int(self.day)))
    }
}

extension Date{
    func toFormattedString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter.string(from: self)
    }
}
