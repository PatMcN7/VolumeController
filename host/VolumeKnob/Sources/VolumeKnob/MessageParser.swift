import Foundation

enum KnobEvent {
    case button(pressed: Bool)
    case pot(Float)
}

func parseMessage(_ line: String) -> KnobEvent? {
   let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines) 
   let parts = trimmed.split(separator: ":")

   if (parts.count != 2) {
       return nil
   }

   if (parts[0] == "BUTTON") {
    if (parts[1] == "1") {
        return .button(pressed: true)
    } else if (parts[1] == "0") {
        return .button(pressed: false)
    }
   } else if (parts[0] == "POT") {
    if let val = Float(parts[1]) {
        if (val.isFinite && val >= 0.0 && val <= 1.0) {
            return .pot(val)
        }
    }
   }
   return nil
}
