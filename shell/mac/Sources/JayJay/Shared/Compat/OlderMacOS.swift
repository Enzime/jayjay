import SwiftUI

extension View {
    /// Liquid Glass on macOS 26, the regular material before it.
    @ViewBuilder
    func glassEffectIfAvailable(interactive: Bool = false, in shape: some Shape) -> some View {
        if #available(macOS 26, *) {
            glassEffect(interactive ? .regular.interactive() : .regular, in: shape)
        } else {
            background(.regularMaterial, in: shape)
        }
    }
}

extension ToolbarContent {
    /// Hides the shared toolbar background that macOS 26 draws behind toolbar items.
    @ToolbarContentBuilder
    func sharedBackgroundHiddenIfAvailable() -> some ToolbarContent {
        if #available(macOS 26, *) {
            sharedBackgroundVisibility(.hidden)
        } else {
            self
        }
    }
}
