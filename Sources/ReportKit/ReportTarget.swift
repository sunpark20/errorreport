import Foundation

public struct ReportTarget: Equatable, Sendable {
    /// The sign-in-free report form shared by every app.
    public static let formURL = "https://ninjaturtle.win/report"
    public static let issueURL = "https://github.com/sunpark20/errorreport/issues/new"

    public let appID: String
    public let displayName: String
    public let template: String

    public init(appID: String, displayName: String, template: String) {
        self.appID = appID
        self.displayName = displayName
        self.template = template
    }

    /// A link to the report form with this app, its version, and the system filled in.
    /// The form has no field for `diagnostics`, so it is left out.
    /// Error codes and free space go after `#`, which a browser does not send to the server:
    /// free space may leave the device only when the person submits the report.
    public func report(metadata: ReportMetadata) -> ReportLink? {
        guard var components = URLComponents(string: Self.formURL) else { return nil }
        components.queryItems = [
            URLQueryItem(name: "app", value: appID),
            URLQueryItem(name: "version", value: metadata.version),
            URLQueryItem(name: "build", value: metadata.build),
            URLQueryItem(name: "os", value: metadata.os),
            URLQueryItem(name: "device", value: metadata.device),
        ]
        // URLComponents leaves "+" as is, and the form reads it back as a space.
        components.percentEncodedQuery = components.percentEncodedQuery?
            .replacingOccurrences(of: "+", with: "%2B")
        let unsent = [("errors", metadata.errorCodes), ("storage", metadata.storage)]
            .compactMap { name, value in value.map { URLQueryItem(name: name, value: $0) } }
        if !unsent.isEmpty {
            var fragment = URLComponents()
            fragment.queryItems = unsent
            components.percentEncodedFragment = fragment.percentEncodedQuery?
                .replacingOccurrences(of: "+", with: "%2B")
        }
        guard let url = components.url else { return nil }
        return ReportLink(url: url, fallbackText: url.absoluteString)
    }

    @available(*, deprecated, message: "Use report(metadata:). The GitHub form needs a GitHub account and is public.")
    public func github(metadata: ReportMetadata) -> ReportLink? {
        guard var components = URLComponents(string: Self.issueURL) else { return nil }

        var queryItems = [
            URLQueryItem(name: "template", value: template),
            URLQueryItem(name: "version", value: metadata.version),
            URLQueryItem(name: "build", value: metadata.build),
            URLQueryItem(name: "os", value: metadata.os),
            URLQueryItem(name: "device", value: metadata.deviceKind),
        ]

        if let diagnostics = limitedDiagnostics(metadata.diagnostics) {
            queryItems.append(URLQueryItem(name: "diagnostics", value: diagnostics))
        }

        components.queryItems = queryItems
        guard let url = components.url else { return nil }
        return ReportLink(url: url, fallbackText: url.absoluteString)
    }

    private func limitedDiagnostics(_ diagnostics: String?) -> String? {
        guard let trimmed = diagnostics?.trimmingCharacters(in: .whitespacesAndNewlines),
              !trimmed.isEmpty else { return "unknown" }
        return String(trimmed.prefix(200))
    }
}
