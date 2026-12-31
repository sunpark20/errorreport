import Foundation

#if canImport(UIKit)
import UIKit
#endif

public struct ReportMetadata: Equatable, Sendable {
    public let version: String
    public let build: String
    public let os: String
    /// The model, such as `iPhone 13 mini`. `Mac` on a Mac.
    public let device: String
    public let diagnostics: String?
    /// Codes only, such as `11`. Never messages or raw logs. nil when there are none.
    public let errorCodes: String?
    /// Free space such as `12.3GB`. nil on a Mac or when it cannot be read.
    public let storage: String?

    public init(
        version: String,
        build: String,
        os: String,
        device: String,
        diagnostics: String? = nil,
        errorCodes: [String] = [],
        storage: String? = nil
    ) {
        self.version = Self.normalized(version)
        self.build = Self.normalized(build)
        self.os = Self.normalized(os)
        self.device = Self.normalized(device)
        self.diagnostics = diagnostics
        self.errorCodes = Self.joined(errorCodes)
        self.storage = storage
    }

    /// `device` without the model, for places anyone can read.
    var deviceKind: String { DeviceModel.kind(of: device) }

    public static func current(diagnostics: String? = nil, errorCodes: [String] = []) -> Self {
        let info = Bundle.main.infoDictionary
        let version = info?["CFBundleShortVersionString"] as? String ?? "unknown"
        let build = info?["CFBundleVersion"] as? String ?? "unknown"

        #if canImport(UIKit)
        let device = UIDevice.current
        return Self(
            version: version,
            build: build,
            os: "\(device.systemName) \(device.systemVersion)",
            device: ProcessInfo.processInfo.isiOSAppOnMac
                ? device.model
                : DeviceModel.name(code: DeviceModel.currentCode, kind: device.model),
            diagnostics: diagnostics,
            errorCodes: errorCodes,
            storage: freeSpace()
        )
        #else
        let system = ProcessInfo.processInfo.operatingSystemVersion
        return Self(
            version: version,
            build: build,
            os: "macOS \(system.majorVersion).\(system.minorVersion).\(system.patchVersion)",
            device: "Mac",
            diagnostics: diagnostics,
            errorCodes: errorCodes
        )
        #endif
    }

    #if canImport(UIKit)
    /// The same number Settings shows. Declared in `PrivacyInfo.xcprivacy` as 7D9E.1: shown to the person
    /// and sent only with a report they choose to submit.
    private static func freeSpace() -> String? {
        let home = URL(fileURLWithPath: NSHomeDirectory())
        let values = try? home.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
        guard let bytes = values?.volumeAvailableCapacityForImportantUsage else { return nil }
        return gigabytes(bytes)
    }
    #endif

    static func gigabytes(_ bytes: Int64) -> String? {
        guard bytes >= 0 else { return nil }
        let tenths = bytes / 100_000_000
        return "\(tenths / 10).\(tenths % 10)GB"
    }

    /// Up to five different codes, 120 characters in all.
    private static func joined(_ codes: [String]) -> String? {
        var kept: [String] = []
        for code in codes.map({ $0.trimmingCharacters(in: .whitespacesAndNewlines) })
        where !code.isEmpty && !kept.contains(code) && kept.count < 5 {
            kept.append(code)
        }
        return kept.isEmpty ? nil : String(kept.joined(separator: ", ").prefix(120))
    }

    private static func normalized(_ value: String) -> String {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "unknown" : trimmed
    }
}
