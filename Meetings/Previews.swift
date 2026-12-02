#if DEBUG
import SwiftUI

#Preview("Upcoming") {
    RootView()
        .environment(AppStore.preview(.upcoming))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
        .appChrome()
}

#Preview("Recording") {
    RootView()
        .environment(AppStore.preview(.recording))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
        .appChrome()
}

#Preview("Finished meeting") {
    RootView()
        .environment(AppStore.preview(.finished))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
        .appChrome()
}

#Preview("Upcoming, light") {
    RootView()
        .environment(AppStore.preview(.upcoming))
        .tint(Theme.blue)
        .preferredColorScheme(.light)
        .appChrome()
}

#Preview("Menu bar") {
    MenuBarView()
        .environment(AppStore.preview(.upcoming))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
        .focusEffectDisabled()
}

#Preview("Menu bar, recording") {
    MenuBarView()
        .environment(AppStore.preview(.recording))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
        .focusEffectDisabled()
}

#Preview("Menu bar, recording, light") {
    MenuBarView()
        .environment(AppStore.preview(.recording))
        .tint(Theme.blue)
        .preferredColorScheme(.light)
        .focusEffectDisabled()
}

#Preview("Settings") {
    SettingsView()
        .environment(AppStore.preview(.upcoming))
        .tint(Theme.blue)
        .preferredColorScheme(.dark)
}

#Preview("Settings, light") {
    SettingsView()
        .environment(AppStore.preview(.upcoming))
        .tint(Theme.blue)
        .preferredColorScheme(.light)
}
#endif
