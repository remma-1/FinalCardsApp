import SwiftUI

// Centralized app color palette.
// Prefer using asset catalog colors to match your design system.
enum AppPalette {
    // If you have these in Assets, use the names exactly.
    static let background: Color = Color("Background") // fallback could be .white
    static let lightBlue: Color  = Color("LightBlue")  // define in Assets or change to a fixed color
    static let darkBlue: Color   = Color("DarkBlue")   // define in Assets or change to a fixed color
}
