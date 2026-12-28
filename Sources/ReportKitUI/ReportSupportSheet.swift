import ReportKit
import SwiftUI

@MainActor
public struct ReportSupportSheet: View {
    private let target: ReportTarget
    private let diagnostics: String?
    private let text: ReportText

    @Environment(\.dismiss) private var dismiss
    @State private var message: String?

    /// - Parameter language: Pass the chosen code (`ko`, `zh-Hans`) only when the app has its own language setting. nil follows the app's language.
    public init(target: ReportTarget, diagnostics: String? = nil, language: String? = nil) {
        self.target = target
        self.diagnostics = diagnostics
        text = .words(for: language)
    }

    private var metadata: ReportMetadata {
        .current(diagnostics: diagnostics)
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text(text.privacy)
                    Text(text.secrets)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section {
                    Button(action: openReport) {
                        Label(text.openForm, systemImage: "ladybug")
                    }
                    Button(action: copyAppInfo) {
                        Label(text.copyInfo, systemImage: "doc.on.doc")
                    }
                }

                Section(text.appInfo) {
                    LabeledContent(text.version, value: metadata.version)
                    LabeledContent(text.build, value: metadata.build)
                    LabeledContent(text.system, value: metadata.os)
                    LabeledContent(text.device, value: metadata.device)
                    if let diagnostics, !diagnostics.isEmpty {
                        Text(diagnostics)
                            .font(.caption.monospaced())
                            .textSelection(.enabled)
                    }
                }

                if let message {
                    Section {
                        Text(message)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle(text.title)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(text.done) { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func openReport() {
        guard let link = target.report(metadata: metadata) else {
            message = text.unavailable
            return
        }
        message = switch ReportOpener.open(link) {
        case .opened: nil
        case .copiedToClipboard: text.linkCopied
        case .unavailable: text.unavailable
        }
    }

    private func copyAppInfo() {
        message = ReportOpener.copy(appInfoText) == .copiedToClipboard ? text.infoCopied : text.unavailable
    }

    private var appInfoText: String {
        var lines = [
            "App: \(target.displayName)",
            "Version: \(metadata.version)",
            "Build: \(metadata.build)",
            "OS: \(metadata.os)",
            "Device: \(metadata.device)",
        ]
        if let diagnostics, !diagnostics.isEmpty {
            lines.append("Diagnostics: \(diagnostics)")
        }
        return lines.joined(separator: "\n")
    }
}
