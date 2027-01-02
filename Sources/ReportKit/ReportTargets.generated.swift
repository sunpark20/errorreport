// This file is generated from shipping.yml manifests.
// Run: uv run python scripts/generate.py
// Do not edit by hand.

public enum ReportTargets {
    public static let airmouse = ReportTarget(
        appID: "airmouse",
        displayName: "AirMouse - Hand Gesture",
        template: "airmouse-bug.yml"
    )

    public static let bip0039 = ReportTarget(
        appID: "bip0039",
        displayName: "BIP-0039 Mnemonic",
        template: "bip0039-bug.yml"
    )

    public static let book = ReportTarget(
        appID: "book",
        displayName: "Book",
        template: "book-bug.yml"
    )

    public static let breaklockTimer = ReportTarget(
        appID: "breaklock-timer",
        displayName: "Breaklock Timer",
        template: "breaklock-timer-bug.yml"
    )

    public static let callninja = ReportTarget(
        appID: "callninja",
        displayName: "CallNinja - Spam Call Blocker",
        template: "callninja-bug.yml"
    )

    public static let centuryiris = ReportTarget(
        appID: "centuryiris",
        displayName: "Century Iris",
        template: "centuryiris-bug.yml"
    )

    public static let coinflip = ReportTarget(
        appID: "coinflip",
        displayName: "Flip·coin",
        template: "coinflip-bug.yml"
    )

    public static let earth = ReportTarget(
        appID: "earth",
        displayName: "Earth: World Time & Sky",
        template: "earth-bug.yml"
    )

    public static let eatwater = ReportTarget(
        appID: "eatwater",
        displayName: "The Frog That Drinks Water",
        template: "eatwater-bug.yml"
    )

    public static let gnomon = ReportTarget(
        appID: "gnomon",
        displayName: "Gnomon",
        template: "gnomon-bug.yml"
    )

    public static let korea3d = ReportTarget(
        appID: "korea3d",
        displayName: "THE KOREA: 3D Landmark Map",
        template: "korea3d-bug.yml"
    )

    public static let longscreenshot = ReportTarget(
        appID: "longscreenshot",
        displayName: "LongScreenshot",
        template: "longscreenshot-bug.yml"
    )

    public static let memoryPalace = ReportTarget(
        appID: "memory-palace",
        displayName: "기억의궁전 뇌모닉",
        template: "memory-palace-bug.yml"
    )

    public static let musktalks = ReportTarget(
        appID: "musktalks",
        displayName: "Musk Talks",
        template: "musktalks-bug.yml"
    )

    public static let offlineplayer = ReportTarget(
        appID: "offlineplayer",
        displayName: "mm",
        template: "offlineplayer-bug.yml"
    )

    public static let quickQuit = ReportTarget(
        appID: "quick-quit",
        displayName: "Quick Quit",
        template: "quick-quit-bug.yml"
    )

    public static let recallbox = ReportTarget(
        appID: "recallbox",
        displayName: "RecallBox",
        template: "recallbox-bug.yml"
    )

    public static let rostersnap = ReportTarget(
        appID: "rostersnap",
        displayName: "List to Contacts",
        template: "rostersnap-bug.yml"
    )

    public static let snapcart = ReportTarget(
        appID: "snapcart",
        displayName: "SnapCart Grocery Calculator",
        template: "snapcart-bug.yml"
    )

    public static let spamcall070 = ReportTarget(
        appID: "spamcall070",
        displayName: "SpamCall070",
        template: "spamcall070-bug.yml"
    )

    public static let sumsori = ReportTarget(
        appID: "sumsori",
        displayName: "Breathtone",
        template: "sumsori-bug.yml"
    )

    public static let todayopen = ReportTarget(
        appID: "todayopen",
        displayName: "오늘열었나",
        template: "todayopen-bug.yml"
    )

    public static let vbt = ReportTarget(
        appID: "vbt",
        displayName: "VBT Pull-up",
        template: "vbt-bug.yml"
    )

    public static let ytBulkDownloader = ReportTarget(
        appID: "yt-bulk-downloader",
        displayName: "YT Chita",
        template: "yt-bulk-downloader-bug.yml"
    )

    public static let ytdi = ReportTarget(
        appID: "ytdi",
        displayName: "YTDI",
        template: "ytdi-bug.yml"
    )

    public static let all: [ReportTarget] = [
        airmouse,
        bip0039,
        book,
        breaklockTimer,
        callninja,
        centuryiris,
        coinflip,
        earth,
        eatwater,
        gnomon,
        korea3d,
        longscreenshot,
        memoryPalace,
        musktalks,
        offlineplayer,
        quickQuit,
        recallbox,
        rostersnap,
        snapcart,
        spamcall070,
        sumsori,
        todayopen,
        vbt,
        ytBulkDownloader,
        ytdi,
    ]

    public static func target(forAppID appID: String) -> ReportTarget? {
        switch appID {
        case "airmouse": return airmouse
        case "bip0039": return bip0039
        case "book": return book
        case "breaklock-timer": return breaklockTimer
        case "callninja": return callninja
        case "centuryiris": return centuryiris
        case "coinflip": return coinflip
        case "earth": return earth
        case "eatwater": return eatwater
        case "gnomon": return gnomon
        case "korea3d": return korea3d
        case "longscreenshot": return longscreenshot
        case "memory-palace": return memoryPalace
        case "musktalks": return musktalks
        case "offlineplayer": return offlineplayer
        case "quick-quit": return quickQuit
        case "recallbox": return recallbox
        case "rostersnap": return rostersnap
        case "snapcart": return snapcart
        case "spamcall070": return spamcall070
        case "sumsori": return sumsori
        case "todayopen": return todayopen
        case "vbt": return vbt
        case "yt-bulk-downloader": return ytBulkDownloader
        case "ytdi": return ytdi
        default: return nil
        }
    }
}
