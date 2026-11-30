import SwiftUI

// Auto-update is removed in this fork: this view only shows the version.
struct UpdateView: View {
  @AppLocalizationContext private var localized
  let version =
    Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 24.0) {
        GroupBox(label: AppLocalizedText("settings.update.title")) {
          VStack(alignment: .leading, spacing: 12.0) {
            AppLocalizedText("settings.update.version", arguments: ["version": version])
          }
          .padding()
          .frame(maxWidth: .infinity, alignment: .leading)
        }
      }
      .padding()
    }
  }
}
