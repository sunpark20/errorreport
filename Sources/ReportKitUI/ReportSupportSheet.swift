import ReportKit
import SwiftUI

@MainActor
public struct ReportSupportSheet: View {
    private let target: ReportTarget
    private let diagnostics: String?

    @Environment(\.dismiss) private var dismiss
    @State private var status: ReportOpener.Status?

    public init(target: ReportTarget, diagnostics: String? = nil) {
        self.target = target
        self.diagnostics = diagnostics
    }

    private var metadata: ReportMetadata {
        .current(diagnostics: diagnostics)
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text("로그인 없이 보낼 수 있습니다. 내용은 공개되지 않습니다.\nNo sign-in needed. Your report is not made public.")
                    Text("비밀번호와 인증번호는 적지 마세요. Please leave out passwords and verification codes.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section("문제 신고 / Report a problem") {
                    Button(action: openReport) {
                        Label("신고 양식 열기 / Open the report form", systemImage: "ladybug")
                    }
                    Button(action: copyAppInfo) {
                        Label("앱 정보 복사 / Copy app info", systemImage: "doc.on.doc")
                    }
                }

                Section("앱 정보 / App information") {
                    LabeledContent("버전 / Version", value: metadata.version)
                    LabeledContent("빌드 / Build", value: metadata.build)
                    LabeledContent("운영체제 / OS", value: metadata.os)
                    LabeledContent("기기 종류 / Device", value: metadata.device)
                    if let diagnostics, !diagnostics.isEmpty {
                        Text(diagnostics)
                            .font(.caption.monospaced())
                            .textSelection(.enabled)
                    }
                }

                if let message = status?.userMessage {
                    Section {
                        Text(message)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("앱 정보 및 문제 신고")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("완료 / Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func openReport() {
        guard let link = target.report(metadata: metadata) else {
            status = .unavailable
            return
        }
        status = ReportOpener.open(link)
    }

    private func copyAppInfo() {
        status = ReportOpener.copy(appInfoText)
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
