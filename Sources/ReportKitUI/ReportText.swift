import Foundation

/// The words of `ReportSupportSheet`. Every language fills every field, so a missing translation does not compile.
struct ReportText: Equatable {
    let title: String
    let privacy: String
    let secrets: String
    let openForm: String
    let copyInfo: String
    let appInfo: String
    let version: String
    let build: String
    let system: String
    let device: String
    let errorCodes: String
    let storage: String
    let done: String
    let infoCopied: String
    let linkCopied: String
    let unavailable: String

    /// - Parameter language: A code such as `ko` or `zh-Hans`. nil follows the language the app is shown in. Unknown languages get English.
    static func words(for language: String? = nil) -> ReportText {
        let asked = language ?? Bundle.main.preferredLocalizations.first ?? "en"
        let found = Bundle.preferredLocalizations(from: Array(all.keys), forPreferences: [asked]).first ?? "en"
        return isSame(found, asked) ? all[found]! : all["en"]!
    }

    /// `preferredLocalizations` answers with some language even when none fits.
    private static func isSame(_ found: String, _ asked: String) -> Bool {
        let (a, b) = (Locale.Language(identifier: found), Locale.Language(identifier: asked))
        return a.languageCode == b.languageCode && a.script == b.script
    }

    static let all: [String: ReportText] = [
        "ko": ReportText(
            title: "문제 신고",
            privacy: "로그인 없이 보낼 수 있고, 내용은 공개되지 않습니다.",
            secrets: "비밀번호와 인증번호는 적지 마세요.",
            openForm: "신고 양식 열기",
            copyInfo: "앱 정보 복사",
            appInfo: "앱 정보",
            version: "버전",
            build: "빌드",
            system: "운영체제",
            device: "기종",
            errorCodes: "오류 번호",
            storage: "남은 저장 공간",
            done: "완료",
            infoCopied: "앱 정보를 복사했습니다.",
            linkCopied: "신고 양식을 열 수 없어 주소를 복사했습니다. 브라우저에 붙여 넣어 주세요.",
            unavailable: "신고 양식을 열 수 없습니다."
        ),
        "en": ReportText(
            title: "Report a Problem",
            privacy: "No sign-in needed. Your report is not made public.",
            secrets: "Please leave out passwords and verification codes.",
            openForm: "Open the Report Form",
            copyInfo: "Copy App Info",
            appInfo: "App Info",
            version: "Version",
            build: "Build",
            system: "System",
            device: "Device",
            errorCodes: "Error code",
            storage: "Free space",
            done: "Done",
            infoCopied: "App info copied.",
            linkCopied: "The report form couldn’t be opened, so its address was copied. Paste it into a browser.",
            unavailable: "The report form couldn’t be opened."
        ),
        "ja": ReportText(
            title: "問題を報告",
            privacy: "ログインなしで送信でき、内容は公開されません。",
            secrets: "パスワードや認証コードは書かないでください。",
            openForm: "報告フォームを開く",
            copyInfo: "アプリ情報をコピー",
            appInfo: "アプリ情報",
            version: "バージョン",
            build: "ビルド",
            system: "OS",
            device: "機種",
            errorCodes: "エラー番号",
            storage: "空き容量",
            done: "完了",
            infoCopied: "アプリ情報をコピーしました。",
            linkCopied: "報告フォームを開けないため、アドレスをコピーしました。ブラウザに貼り付けてください。",
            unavailable: "報告フォームを開けません。"
        ),
        "zh-Hans": ReportText(
            title: "报告问题",
            privacy: "无需登录即可发送，内容不会公开。",
            secrets: "请不要填写密码和验证码。",
            openForm: "打开反馈表单",
            copyInfo: "复制 App 信息",
            appInfo: "App 信息",
            version: "版本",
            build: "构建版本",
            system: "系统",
            device: "设备型号",
            errorCodes: "错误代码",
            storage: "剩余存储空间",
            done: "完成",
            infoCopied: "已复制 App 信息。",
            linkCopied: "无法打开反馈表单，已复制网址。请粘贴到浏览器中打开。",
            unavailable: "无法打开反馈表单。"
        ),
        "es": ReportText(
            title: "Informar un problema",
            privacy: "No necesitas iniciar sesión y tu mensaje no se hace público.",
            secrets: "No escribas contraseñas ni códigos de verificación.",
            openForm: "Abrir el formulario",
            copyInfo: "Copiar datos de la app",
            appInfo: "Datos de la app",
            version: "Versión",
            build: "Compilación",
            system: "Sistema",
            device: "Dispositivo",
            errorCodes: "Código de error",
            storage: "Espacio libre",
            done: "Listo",
            infoCopied: "Se copiaron los datos de la app.",
            linkCopied: "No se pudo abrir el formulario, así que se copió la dirección. Pégala en un navegador.",
            unavailable: "No se pudo abrir el formulario."
        ),
        "fr": ReportText(
            title: "Signaler un problème",
            privacy: "Aucune connexion requise. Votre message n’est pas rendu public.",
            secrets: "N’indiquez ni mot de passe ni code de vérification.",
            openForm: "Ouvrir le formulaire",
            copyInfo: "Copier les infos de l’app",
            appInfo: "Infos de l’app",
            version: "Version",
            build: "Build",
            system: "Système",
            device: "Appareil",
            errorCodes: "Code d’erreur",
            storage: "Espace libre",
            done: "Terminé",
            infoCopied: "Infos de l’app copiées.",
            linkCopied: "Impossible d’ouvrir le formulaire. Son adresse a été copiée : collez-la dans un navigateur.",
            unavailable: "Impossible d’ouvrir le formulaire."
        ),
        "de": ReportText(
            title: "Problem melden",
            privacy: "Keine Anmeldung nötig. Deine Meldung wird nicht veröffentlicht.",
            secrets: "Bitte keine Passwörter oder Bestätigungscodes angeben.",
            openForm: "Formular öffnen",
            copyInfo: "App-Infos kopieren",
            appInfo: "App-Infos",
            version: "Version",
            build: "Build",
            system: "System",
            device: "Gerät",
            errorCodes: "Fehlercode",
            storage: "Freier Speicher",
            done: "Fertig",
            infoCopied: "App-Infos kopiert.",
            linkCopied: "Das Formular ließ sich nicht öffnen. Die Adresse wurde kopiert. Füge sie in einen Browser ein.",
            unavailable: "Das Formular ließ sich nicht öffnen."
        ),
    ]
}
