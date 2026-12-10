import Cocoa
import SwiftUI
import QuartzCore
import ApplicationServices
import UniformTypeIdentifiers

// MARK: - Models & Enums

enum SpeedPreset: String, CaseIterable, Identifiable, Codable {
    case fast = "极速"
    case brisk = "较快"
    case normal = "标准"
    case slow = "偏慢（推荐）"
    case slower = "慢速"
    case slowest = "极慢"
    case custom = "自定义"

    var id: String { rawValue }

    static var selectablePresets: [SpeedPreset] {
        [.fast, .brisk, .normal, .slow, .slower, .slowest]
    }
}

enum AppearanceMode: String, CaseIterable, Identifiable, Codable {
    case system = "跟随系统"
    case light = "浅色"
    case dark = "深色"

    var id: String { rawValue }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }

    var nsAppearance: NSAppearance? {
        switch self {
        case .system: return nil
        case .light: return NSAppearance(named: .aqua)
        case .dark: return NSAppearance(named: .darkAqua)
        }
    }
}

enum AccentTheme: String, CaseIterable, Identifiable, Codable {
    case glacier = "冰川蓝"
    case twilight = "暮光靛"
    case nebula = "星云紫"
    case roseGold = "玫瑰金"
    case crimsonVelvet = "绯红丝绒"
    case amber = "落日琥珀"
    case champagne = "香槟金"
    case emerald = "翡翠青"
    case sageOlive = "鼠尾草绿"
    case cyberTeal = "深海钛青"
    case titanium = "钛金属"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .glacier:       return Color(red: 0.16, green: 0.47, blue: 0.95)
        case .twilight:      return Color(red: 0.34, green: 0.33, blue: 0.84)
        case .nebula:        return Color(red: 0.53, green: 0.34, blue: 0.94)
        case .roseGold:      return Color(red: 0.82, green: 0.38, blue: 0.52)
        case .crimsonVelvet: return Color(red: 0.76, green: 0.17, blue: 0.28)
        case .amber:         return Color(red: 0.85, green: 0.45, blue: 0.15)
        case .champagne:     return Color(red: 0.74, green: 0.59, blue: 0.33)
        case .emerald:       return Color(red: 0.08, green: 0.58, blue: 0.46)
        case .sageOlive:     return Color(red: 0.33, green: 0.51, blue: 0.38)
        case .cyberTeal:     return Color(red: 0.05, green: 0.62, blue: 0.70)
        case .titanium:      return Color(red: 0.40, green: 0.44, blue: 0.50)
        }
    }

    var glowColor: Color {
        switch self {
        case .glacier:       return Color(red: 0.42, green: 0.74, blue: 1.00)
        case .twilight:      return Color(red: 0.60, green: 0.58, blue: 0.98)
        case .nebula:        return Color(red: 0.76, green: 0.56, blue: 1.00)
        case .roseGold:      return Color(red: 0.96, green: 0.66, blue: 0.75)
        case .crimsonVelvet: return Color(red: 0.98, green: 0.46, blue: 0.55)
        case .amber:         return Color(red: 0.97, green: 0.72, blue: 0.40)
        case .champagne:     return Color(red: 0.95, green: 0.85, blue: 0.60)
        case .emerald:       return Color(red: 0.34, green: 0.86, blue: 0.71)
        case .sageOlive:     return Color(red: 0.61, green: 0.80, blue: 0.66)
        case .cyberTeal:     return Color(red: 0.36, green: 0.90, blue: 0.94)
        case .titanium:      return Color(red: 0.70, green: 0.74, blue: 0.80)
        }
    }

    var nsColor: NSColor { NSColor(color) }
    var nsGlowColor: NSColor { NSColor(glowColor) }

    var gradient: LinearGradient {
        LinearGradient(colors: [glowColor, color], startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    init(from decoder: Decoder) throws {
        let raw = try decoder.singleValueContainer().decode(String.self)
        if let exact = AccentTheme(rawValue: raw) {
            self = exact
            return
        }
        switch raw {
        case "极光蓝": self = .glacier
        case "深邃靛": self = .twilight
        case "星云紫": self = .nebula
        case "霓虹粉": self = .roseGold
        case "琥珀橙": self = .amber
        case "薄荷绿": self = .emerald
        case "赛博青": self = .cyberTeal
        case "极简灰": self = .titanium
        default:       self = .glacier
        }
    }
}

enum ProgressDisplayStyle: String, CaseIterable, Identifiable, Codable {
    case none = "无特效"
    case liquidLens = "液态棱镜"
    case auroraSweep = "极光流影"
    case springFloat = "丝滑浮跃"
    case starlightTrail = "星尘轨迹"
    case cyberLaser = "赛博光束"
    case quantumWave = "量子涟漪"
    case zenFocus = "静谧聚光"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .none:           return "纯净原文显示，不叠加动态光效"
        case .liquidLens:     return "液态玻璃胶囊顺滑滑行与渐变拖尾"
        case .auroraSweep:    return "柔和极光光带随字流淌，十字符渐进"
        case .springFloat:    return "零抖动弹簧浮起胶囊，轻盈跃出原文"
        case .starlightTrail: return "微光底线滑行，每字轻扬星尘微粒"
        case .cyberLaser:     return "深空暗幕叠加霓虹光束与扫描光带"
        case .quantumWave:    return "每敲一字原地释放 60fps 能量涟漪"
        case .zenFocus:       return "柔和当前行聚光，已敲正文渐隐淡化"
        }
    }

    var icon: String {
        switch self {
        case .none:           return "circle.slash"
        case .liquidLens:     return "drop.halffull"
        case .auroraSweep:    return "sparkles"
        case .springFloat:    return "arrow.up.and.down.text.horizontal"
        case .starlightTrail: return "wand.and.stars"
        case .cyberLaser:     return "waveform.path.ecg"
        case .quantumWave:    return "bolt.horizontal.fill"
        case .zenFocus:       return "flashlight.on.fill"
        }
    }

    init(from decoder: Decoder) throws {
        let raw = try decoder.singleValueContainer().decode(String.self)
        if let exact = ProgressDisplayStyle(rawValue: raw) {
            self = exact
            return
        }
        switch raw {
        case "经典高亮":                 self = .auroraSweep
        case "跳动字符", "跳动键帽":     self = .springFloat
        case "液态冰晶", "液态玻璃透镜": self = .liquidLens
        case "科幻霓虹", "科幻霓虹扫描": self = .cyberLaser
        case "量子充能", "量子聚焦 HUD": self = .quantumWave
        case "极简聚光", "极简聚光灯":   self = .zenFocus
        default:                         self = .liquidLens
        }
    }
}

struct TypingParams: Equatable, Codable {
    var charMin: Double = 0.11
    var charMax: Double = 0.29
    var spaceMin: Double = 0.17
    var spaceMax: Double = 0.39
    var commaMin: Double = 0.55
    var commaMax: Double = 1.15
    var sentenceMin: Double = 1.40
    var sentenceMax: Double = 2.80
    var paraBeforeMin: Double = 2.00
    var paraBeforeMax: Double = 3.80
    var paraAfterMin: Double = 1.00
    var paraAfterMax: Double = 2.00
    var thinkProb: Double = 15
    var speedVarMin: Double = 0.78
    var speedVarMax: Double = 1.65
    var enableTypos: Bool = true
    var typoProb: Double = 2.5

    static func forPreset(_ preset: SpeedPreset, keepTypoSettingFrom current: TypingParams? = nil) -> TypingParams {
        let base = TypingParams()
        let m: Double
        switch preset {
        case .fast:    m = 0.45
        case .brisk:   m = 0.68
        case .normal:  m = 0.85
        case .slow:    m = 1.00
        case .slower:  m = 1.35
        case .slowest: m = 1.75
        case .custom:  return current ?? base
        }
        return TypingParams(
            charMin: round2(base.charMin * m),
            charMax: round2(base.charMax * m),
            spaceMin: round2(base.spaceMin * m),
            spaceMax: round2(base.spaceMax * m),
            commaMin: round2(base.commaMin * m),
            commaMax: round2(base.commaMax * m),
            sentenceMin: round2(base.sentenceMin * m),
            sentenceMax: round2(base.sentenceMax * m),
            paraBeforeMin: round2(base.paraBeforeMin * m),
            paraBeforeMax: round2(base.paraBeforeMax * m),
            paraAfterMin: round2(base.paraAfterMin * m),
            paraAfterMax: round2(base.paraAfterMax * m),
            thinkProb: base.thinkProb,
            speedVarMin: base.speedVarMin,
            speedVarMax: base.speedVarMax,
            enableTypos: current?.enableTypos ?? base.enableTypos,
            typoProb: current?.typoProb ?? base.typoProb
        )
    }

    private static func round2(_ v: Double) -> Double {
        (v * 100).rounded() / 100
    }
}

struct AutoTyperProfile: Codable {
    var profileName: String = "默认配置"
    var countdownSeconds: Int = 3
    var speedPreset: SpeedPreset = .slow
    var params: TypingParams = TypingParams.forPreset(.slow)
    var appearanceMode: AppearanceMode = .system
    var accentTheme: AccentTheme = .glacier
    var progressStyle: ProgressDisplayStyle = .liquidLens
    var editorFontSize: Double = 16
    var alwaysOnTop: Bool = false
    var playFinishSound: Bool = true
}

private let qwertyNeighbors: [Character: [Character]] = [
    "a": ["s", "q", "w", "z"], "b": ["v", "g", "h", "n"], "c": ["x", "d", "f", "v"],
    "d": ["s", "e", "r", "f", "c"], "e": ["w", "r", "d", "s"], "f": ["d", "r", "t", "g", "v"],
    "g": ["f", "t", "y", "h", "b"], "h": ["g", "y", "u", "j", "n"], "i": ["u", "o", "k", "j"],
    "j": ["h", "u", "i", "k", "m"], "k": ["j", "i", "o", "l", "m"], "l": ["k", "o", "p"],
    "m": ["n", "j", "k"], "n": ["b", "h", "j", "m"], "o": ["i", "p", "l", "k"],
    "p": ["o", "l"], "q": ["w", "a"], "r": ["e", "t", "f", "d"],
    "s": ["a", "w", "e", "d", "x"], "t": ["r", "y", "g", "f"], "u": ["y", "i", "j", "h"],
    "v": ["c", "f", "g", "b"], "w": ["q", "e", "s", "a"], "x": ["z", "s", "d", "c"],
    "y": ["t", "u", "h", "g"], "z": ["a", "s", "x"]
]

// MARK: - ViewModel

@MainActor
final class TyperViewModel: ObservableObject {
    @Published var inputText: String = "" {
        didSet {
            if inputText != lastTypedSourceText {
                resumeOffset = 0
            }
        }
    }
    @Published var profileName: String = "默认配置" { didSet { saveSettings() } }
    @Published var countdownSeconds: Int = 3 { didSet { saveSettings() } }
    @Published var speedPreset: SpeedPreset = .slow { didSet { saveSettings() } }
    @Published var params: TypingParams = TypingParams.forPreset(.slow) { didSet { saveSettings() } }
    @Published var appearanceMode: AppearanceMode = .system {
        didSet { applyAppearance(); saveSettings() }
    }
    @Published var accentTheme: AccentTheme = .glacier { didSet { saveSettings() } }
    @Published var progressStyle: ProgressDisplayStyle = .liquidLens { didSet { saveSettings() } }
    @Published var editorFontSize: Double = 16 { didSet { saveSettings() } }
    @Published var alwaysOnTop: Bool = false {
        didSet { updateWindowLevel(); saveSettings() }
    }
    @Published var playFinishSound: Bool = true { didSet { saveSettings() } }

    @Published var isRunning: Bool = false
    @Published var countdownRemaining: Int = 0
    @Published var statusText: String = "粘贴文本后点击「开始输入」或按 ⌘↩，切到目标窗口点好光标"
    @Published var progress: Double = 0
    @Published var showTuningSheet: Bool = false
    @Published var showPersonalizeSheet: Bool = false
    @Published var resumeOffset: Int = 0
    @Published var remainingSecondsEst: Int = 0
    @Published var liveWPM: Int = 0
    @Published var pulseTick: Int = 0

    @Published var previewOffset: Int = 18
    @Published var previewTick: Int = 0
    @Published var previewPlaying: Bool = true

    private var isBootstrapping = true
    private var lastTypedSourceText: String = ""
    private var typingTask: Task<Void, Never>?
    private var previewTask: Task<Void, Never>?
    private var escPollTask: Task<Void, Never>?
    private var localKeyMonitor: Any?
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    private var typingStartTime: Date?

    private let defaultsKeyProfile = "AutoTyper.profile.stable"

    var normalizedText: String {
        inputText.replacingOccurrences(of: "\r\n", with: "\n")
    }

    var charCount: Int { inputText.count }
    var wordCount: Int {
        inputText.split { $0.isWhitespace || $0.isNewline }.count
    }

    var canResume: Bool {
        !isRunning && resumeOffset > 0 && resumeOffset < normalizedText.count
    }

    var remainingChars: Int {
        max(0, normalizedText.count - resumeOffset)
    }

    var estimatedTotalSeconds: Int {
        estimateDuration(for: normalizedText)
    }

    init() {
        loadSettings()
        isBootstrapping = false
        applyAppearance()
        localKeyMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] event in
            guard let self else { return event }
            if event.keyCode == 53 {
                Task { @MainActor in
                    self.stop(reason: "已按 Esc 停止（可点「续敲」或按 ⇧⌘↩ 继续）")
                }
                return event
            }
            let isReturn = (event.keyCode == 36 || event.keyCode == 76)
            if isReturn {
                let mods = event.modifierFlags.intersection(.deviceIndependentFlagsMask)
                let isStartShortcut = (mods == [.command])
                let isResumeShortcut = (mods == [.command, .shift])
                if isStartShortcut || isResumeShortcut {
                    let consumed: Bool = MainActor.assumeIsolated {
                        if self.showTuningSheet || self.showPersonalizeSheet || self.isRunning {
                            return false
                        }
                        if isResumeShortcut {
                            if self.canResume {
                                self.start(fromResume: true)
                            } else {
                                self.statusText = "当前没有可续敲的断点，按 ⌘↩ 可从头开始输入"
                            }
                            return true
                        } else {
                            self.start(fromResume: false)
                            return true
                        }
                    }
                    return consumed ? nil : event
                }
            }
            return event
        }
    }

    func startPreviewLoop(sampleLength: Int) {
        stopPreviewLoop()
        previewPlaying = true
        previewTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 210_000_000)
                if Task.isCancelled { return }
                guard let self else { return }
                if self.previewPlaying {
                    self.previewOffset = (self.previewOffset + 1) % max(1, sampleLength)
                    self.previewTick &+= 1
                }
            }
        }
    }

    func stopPreviewLoop() {
        previewTask?.cancel()
        previewTask = nil
    }

    func currentProfile() -> AutoTyperProfile {
        AutoTyperProfile(
            profileName: profileName,
            countdownSeconds: countdownSeconds,
            speedPreset: speedPreset,
            params: params,
            appearanceMode: appearanceMode,
            accentTheme: accentTheme,
            progressStyle: progressStyle,
            editorFontSize: editorFontSize,
            alwaysOnTop: alwaysOnTop,
            playFinishSound: playFinishSound
        )
    }

    func applyProfile(_ p: AutoTyperProfile) {
        isBootstrapping = true
        profileName = p.profileName
        countdownSeconds = p.countdownSeconds
        speedPreset = p.speedPreset
        params = p.params
        appearanceMode = p.appearanceMode
        accentTheme = p.accentTheme
        progressStyle = p.progressStyle
        editorFontSize = max(14, min(24, p.editorFontSize))
        alwaysOnTop = p.alwaysOnTop
        playFinishSound = p.playFinishSound
        isBootstrapping = false
        applyAppearance()
        updateWindowLevel()
        saveSettings()
    }

    private func saveSettings() {
        guard !isBootstrapping else { return }
        if let data = try? JSONEncoder().encode(currentProfile()) {
            UserDefaults.standard.set(data, forKey: defaultsKeyProfile)
        }
    }

    private func loadSettings() {
        if let data = UserDefaults.standard.data(forKey: defaultsKeyProfile),
           let decoded = try? JSONDecoder().decode(AutoTyperProfile.self, from: data) {
            applyProfile(decoded)
        }
    }

    func exportProfileToFile() {
        let panel = NSSavePanel()
        panel.title = "导出 AutoTyper 配置文件"
        panel.allowedContentTypes = [.json]
        panel.nameFieldStringValue = "\(profileName.isEmpty ? "AutoTyper-Profile" : profileName).json"
        if panel.runModal() == .OK, let url = panel.url {
            do {
                let encoder = JSONEncoder()
                encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
                let data = try encoder.encode(currentProfile())
                try data.write(to: url)
                statusText = "已导出配置到：\(url.lastPathComponent)"
            } catch {
                statusText = "导出配置失败：\(error.localizedDescription)"
            }
        }
    }

    func importProfileFromFile() {
        let panel = NSOpenPanel()
        panel.title = "导入 AutoTyper 配置文件"
        panel.allowedContentTypes = [.json]
        panel.allowsMultipleSelection = false
        if panel.runModal() == .OK, let url = panel.url {
            do {
                let data = try Data(contentsOf: url)
                let decoded = try JSONDecoder().decode(AutoTyperProfile.self, from: data)
                applyProfile(decoded)
                statusText = "已加载配置「\(decoded.profileName)」"
            } catch {
                statusText = "导入失败：配置文件格式不正确"
            }
        }
    }

    func applyAppearance() {
        let target = appearanceMode.nsAppearance
        NSApp.appearance = target
        for window in NSApp.windows {
            window.appearance = target
        }
    }

    func updateWindowLevel() {
        for window in NSApplication.shared.windows {
            window.level = alwaysOnTop ? .floating : .normal
        }
    }

    func selectPreset(_ preset: SpeedPreset) {
        speedPreset = preset
        if preset != .custom {
            params = TypingParams.forPreset(preset, keepTypoSettingFrom: params)
        }
    }

    func markCustom() {
        if speedPreset != .custom {
            speedPreset = .custom
        }
    }

    func resetParamsToRecommended() {
        speedPreset = .slow
        params = TypingParams.forPreset(.slow)
    }

    func pasteFromClipboard() {
        if let str = NSPasteboard.general.string(forType: .string) {
            inputText = str
            resumeOffset = 0
            progress = 0
            statusText = "已粘贴剪贴板文本（\(wordCount) 词 / \(charCount) 字符）"
        }
    }

    func estimateDuration(for text: String) -> Int {
        guard !text.isEmpty else { return 0 }
        let p = params
        let avgSpeed = (p.speedVarMin + p.speedVarMax) / 2.0
        let avgChar = ((p.charMin + p.charMax) / 2.0) * avgSpeed
        let avgSpace = ((p.spaceMin + p.spaceMax) / 2.0) * avgSpeed
        let avgComma = (p.commaMin + p.commaMax) / 2.0
        let avgSentence = (p.sentenceMin + p.sentenceMax) / 2.0
        let avgPara = (p.paraBeforeMin + p.paraBeforeMax + p.paraAfterMin + p.paraAfterMax) / 2.0

        var total = 0.0
        for ch in text {
            if ch == "\n" {
                total += avgPara
            } else if ch == "." || ch == "?" || ch == "!" || ch == "。" || ch == "？" || ch == "！" {
                total += avgSentence
            } else if [",", ":", ";", "(", ")", "，", "；", "："].contains(ch) {
                total += avgComma
            } else if ch == " " {
                let thinkWeight = p.thinkProb / 100.0
                total += avgSpace * (1.0 - thinkWeight) + avgComma * thinkWeight
            } else {
                total += avgChar
                if p.enableTypos {
                    total += (p.typoProb / 100.0) * 0.72
                }
            }
        }
        return max(1, Int(total.rounded()))
    }

    func formatDuration(_ seconds: Int) -> String {
        if seconds <= 0 { return "0秒" }
        let m = seconds / 60
        let s = seconds % 60
        if m == 0 { return "\(s)秒" }
        return "\(m)分\(String(format: "%02d", s))秒"
    }

    func checkAccessibility(prompt: Bool) -> Bool {
        let key = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
        let options = [key: prompt] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }

    private func startGlobalEscWatch() {
        stopGlobalEscWatch()

        escPollTask = Task { [weak self] in
            while !Task.isCancelled {
                if CGEventSource.keyState(.combinedSessionState, key: 53) {
                    self?.stop(reason: "已按 Esc 全局停止（可点「续敲」或按 ⇧⌘↩ 继续）")
                    return
                }
                try? await Task.sleep(nanoseconds: 25_000_000)
            }
        }

        let mask = CGEventMask(1 << CGEventType.keyDown.rawValue)
        let refcon = Unmanaged.passUnretained(self).toOpaque()
        if let tap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: mask,
            callback: { _, type, event, userInfo in
                if type == .keyDown && event.getIntegerValueField(.keyboardEventKeycode) == 53 {
                    if let userInfo {
                        let vm = Unmanaged<TyperViewModel>.fromOpaque(userInfo).takeUnretainedValue()
                        Task { @MainActor in
                            vm.stop(reason: "已按 Esc 全局停止（可点「续敲」或按 ⇧⌘↩ 继续）")
                        }
                    }
                }
                return Unmanaged.passUnretained(event)
            },
            userInfo: refcon
        ) {
            let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
            CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
            CGEvent.tapEnable(tap: tap, enable: true)
            self.eventTap = tap
            self.runLoopSource = source
        }
    }

    private func stopGlobalEscWatch() {
        escPollTask?.cancel()
        escPollTask = nil
        if let tap = eventTap {
            CGEvent.tapEnable(tap: tap, enable: false)
        }
        if let source = runLoopSource {
            CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes)
        }
        eventTap = nil
        runLoopSource = nil
    }

    private func randRange(_ a: Double, _ b: Double) -> Double {
        let low = max(0.01, min(a, b))
        let high = max(low, max(a, b))
        return Double.random(in: low...high)
    }

    private func sleepSec(_ seconds: Double) async -> Bool {
        if Task.isCancelled { return false }
        try? await Task.sleep(nanoseconds: UInt64(max(0.01, seconds) * 1_000_000_000))
        return !Task.isCancelled
    }

    private func neighborTypo(for ch: Character) -> Character? {
        guard let lower = ch.lowercased().first,
              let neighbors = qwertyNeighbors[lower],
              let wrongBase = neighbors.randomElement() else {
            return nil
        }
        return ch.isUppercase ? Character(String(wrongBase).uppercased()) : wrongBase
    }

    private func updateProgress(done: Int, total: Int, startOffset: Int, totalEstSec: Double) {
        resumeOffset = done
        pulseTick &+= 1
        progress = Double(done) / Double(total)
        let fracLeft = Double(total - done) / Double(max(1, total - startOffset))
        remainingSecondsEst = max(0, Int((totalEstSec * fracLeft).rounded()))
        if let start = typingStartTime {
            let elapsed = max(1.0, Date().timeIntervalSince(start))
            let charsTypedThisRun = max(1, done - startOffset)
            liveWPM = Int(((Double(charsTypedThisRun) / 5.0) / (elapsed / 60.0)).rounded())
        }
        let pct = Int((progress * 100).rounded())
        statusText = "正在输入 \(done) / \(total)（\(pct)%）· \(liveWPM) WPM · 剩余约 \(formatDuration(remainingSecondsEst))"
    }

    func start(fromResume: Bool = false) {
        guard !inputText.isEmpty else {
            statusText = "请先输入或粘贴需要打字的文本"
            return
        }

        if !checkAccessibility(prompt: true) {
            statusText = "请先在「系统设置 → 隐私与安全性 → 辅助功能」中勾选 AutoTyper，再点开始"
            return
        }

        stop(reason: nil)
        isRunning = true

        let fullNormalized = normalizedText
        lastTypedSourceText = inputText
        let startOffset = fromResume ? min(resumeOffset, fullNormalized.count) : 0
        if !fromResume {
            resumeOffset = 0
        }

        let allChars = Array(fullNormalized)
        let totalChars = max(1, allChars.count)
        let remainingSlice = String(allChars[startOffset...])
        let totalEstSec = Double(estimateDuration(for: remainingSlice))
        remainingSecondsEst = Int(totalEstSec)
        progress = Double(startOffset) / Double(totalChars)
        liveWPM = 0

        let waitSecs = countdownSeconds
        let p = params
        startGlobalEscWatch()

        typingTask = Task {
            for sec in stride(from: waitSecs, through: 1, by: -1) {
                if Task.isCancelled { return }
                countdownRemaining = sec
                statusText = "\(sec) 秒后\(fromResume ? "继续" : "开始")，请切到目标窗口点好光标…"
                if !(await sleepSec(1.0)) { return }
            }
            countdownRemaining = 0

            if Task.isCancelled { return }
            typingStartTime = Date()

            var speedFactor = randRange(max(0.5, p.speedVarMin), max(0.6, p.speedVarMax))
            var wordCounter = 0
            var nextShift = Int.random(in: 2...6)
            var idx = startOffset

            while idx < allChars.count {
                if Task.isCancelled { return }
                let ch = allChars[idx]

                if ch == "\n" {
                    let beforeReturn = randRange(p.paraBeforeMin, p.paraBeforeMax)
                    if !(await sleepSec(beforeReturn)) { return }
                    postReturn()
                    idx += 1
                    updateProgress(done: idx, total: totalChars, startOffset: startOffset, totalEstSec: totalEstSec)
                    let afterReturn = randRange(p.paraAfterMin, p.paraAfterMax)
                    if !(await sleepSec(afterReturn)) { return }
                    continue
                }

                if p.enableTypos, ch.isLetter, Double.random(in: 0...100) < p.typoProb {
                    let roll = Int.random(in: 1...100)

                    if roll <= 15,
                       idx + 1 < allChars.count,
                       allChars[idx + 1].isLetter,
                       ch.lowercased() != allChars[idx + 1].lowercased() {
                        let nextCh = allChars[idx + 1]
                        postCharacter(nextCh)
                        if !(await sleepSec(Double.random(in: 0.08...0.17))) { return }
                        postCharacter(ch)
                        if !(await sleepSec(Double.random(in: 0.26...0.48))) { return }
                        postBackspace()
                        if !(await sleepSec(Double.random(in: 0.08...0.14))) { return }
                        postBackspace()
                        if !(await sleepSec(Double.random(in: 0.14...0.26))) { return }
                        postCharacter(ch)
                        if !(await sleepSec(Double.random(in: 0.09...0.20))) { return }
                        postCharacter(nextCh)
                        idx += 2
                        updateProgress(done: idx, total: totalChars, startOffset: startOffset, totalEstSec: totalEstSec)
                        if !(await sleepSec(randRange(p.charMin, p.charMax) * speedFactor)) { return }
                        continue
                    }

                    if roll > 15 && roll <= 45,
                       idx + 1 < allChars.count,
                       allChars[idx + 1].isLetter,
                       let wrongChar = neighborTypo(for: ch) {
                        let canTwo = (idx + 2 < allChars.count && allChars[idx + 2].isLetter && Bool.random())
                        let extraAhead = canTwo ? 2 : 1

                        postCharacter(wrongChar)
                        for k in 1...extraAhead {
                            if !(await sleepSec(Double.random(in: 0.08...0.17))) { return }
                            postCharacter(allChars[idx + k])
                        }
                        if !(await sleepSec(Double.random(in: 0.30...0.56))) { return }
                        for _ in 0...extraAhead {
                            postBackspace()
                            if !(await sleepSec(Double.random(in: 0.07...0.13))) { return }
                        }
                        if !(await sleepSec(Double.random(in: 0.12...0.24))) { return }
                        for k in 0...extraAhead {
                            postCharacter(allChars[idx + k])
                            if k < extraAhead {
                                if !(await sleepSec(Double.random(in: 0.09...0.20))) { return }
                            }
                        }
                        idx += (1 + extraAhead)
                        updateProgress(done: idx, total: totalChars, startOffset: startOffset, totalEstSec: totalEstSec)
                        if !(await sleepSec(randRange(p.charMin, p.charMax) * speedFactor)) { return }
                        continue
                    }

                    if roll > 45 && roll <= 60 {
                        postCharacter(ch)
                        if !(await sleepSec(Double.random(in: 0.05...0.11))) { return }
                        postCharacter(ch)
                        if !(await sleepSec(Double.random(in: 0.18...0.36))) { return }
                        postBackspace()
                        idx += 1
                        updateProgress(done: idx, total: totalChars, startOffset: startOffset, totalEstSec: totalEstSec)
                        if !(await sleepSec(Double.random(in: 0.12...0.25))) { return }
                        continue
                    }

                    if let wrongChar = neighborTypo(for: ch) {
                        postCharacter(wrongChar)
                        if !(await sleepSec(Double.random(in: 0.16...0.34))) { return }
                        postBackspace()
                        if !(await sleepSec(Double.random(in: 0.09...0.20))) { return }
                    }
                }

                postCharacter(ch)
                idx += 1
                updateProgress(done: idx, total: totalChars, startOffset: startOffset, totalEstSec: totalEstSec)

                let delaySeconds: Double
                if ch == "." || ch == "?" || ch == "!" || ch == "。" || ch == "？" || ch == "！" {
                    delaySeconds = randRange(p.sentenceMin, p.sentenceMax)
                    speedFactor = randRange(p.speedVarMin, p.speedVarMax)
                } else if [",", ":", ";", "(", ")", "，", "；", "："].contains(ch) {
                    delaySeconds = randRange(p.commaMin, p.commaMax)
                } else if ch == " " {
                    wordCounter += 1
                    if wordCounter >= nextShift {
                        speedFactor = randRange(p.speedVarMin, p.speedVarMax)
                        wordCounter = 0
                        nextShift = Int.random(in: 2...6)
                    }
                    if Double.random(in: 0...100) < p.thinkProb {
                        delaySeconds = randRange(p.commaMin, p.commaMax * 1.25)
                    } else {
                        delaySeconds = randRange(p.spaceMin, p.spaceMax) * speedFactor
                    }
                } else {
                    var extraDelay = 0.0
                    if ch.isUppercase || ch.isNumber || ch == "'" || ch == "-" {
                        extraDelay = Double.random(in: 0.04...0.12)
                    }
                    if Int.random(in: 1...100) <= 4 {
                        delaySeconds = randRange(p.charMax * 1.15, p.charMax * 2.2)
                    } else {
                        delaySeconds = randRange(p.charMin, p.charMax) * speedFactor + extraDelay
                    }
                }

                if !(await sleepSec(delaySeconds)) { return }
            }

            if !Task.isCancelled {
                stopGlobalEscWatch()
                isRunning = false
                countdownRemaining = 0
                resumeOffset = 0
                progress = 1.0
                remainingSecondsEst = 0
                statusText = "输入完成（共 \(totalChars) 字符）"
                if playFinishSound {
                    NSSound(named: "Glass")?.play()
                }
            }
        }
    }

    func stop(reason: String? = "已停止") {
        typingTask?.cancel()
        typingTask = nil
        stopGlobalEscWatch()
        countdownRemaining = 0
        if isRunning {
            isRunning = false
            if let reason {
                statusText = reason
            }
        }
    }

    private func postCharacter(_ ch: Character) {
        let utf16 = Array(String(ch).utf16)
        guard let source = CGEventSource(stateID: .hidSystemState),
              let keyDown = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: true),
              let keyUp = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: false) else {
            return
        }
        keyDown.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: utf16)
        keyUp.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: utf16)
        keyDown.post(tap: .cghidEventTap)
        usleep(12_000)
        keyUp.post(tap: .cghidEventTap)
    }

    private func postReturn() { postVirtualKey(36) }
    private func postBackspace() { postVirtualKey(51) }

    private func postVirtualKey(_ keyCode: CGKeyCode) {
        guard let source = CGEventSource(stateID: .hidSystemState),
              let keyDown = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: true),
              let keyUp = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: false) else {
            return
        }
        keyDown.post(tap: .cghidEventTap)
        usleep(12_000)
        keyUp.post(tap: .cghidEventTap)
    }
}

// MARK: - High-Readability Liquid Glass & Crisp Toggle Modifiers

extension View {
    @ViewBuilder
    func glassChromeBar(cornerRadius: CGFloat = 16) -> some View {
        if #available(macOS 26.0, *) {
            self.glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
        } else {
            self.background(.regularMaterial, in: RoundedRectangle(cornerRadius: cornerRadius))
        }
    }

    @ViewBuilder
    func readableSurfaceCard(cornerRadius: CGFloat = 16) -> some View {
        self
            .background(Color(NSColor.textBackgroundColor).opacity(0.86), in: RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.primary.opacity(0.12), lineWidth: 1)
            )
    }

    @ViewBuilder
    func sheetSectionCard(cornerRadius: CGFloat = 14) -> some View {
        self
            .background(Color(NSColor.controlBackgroundColor).opacity(0.78), in: RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.primary.opacity(0.10), lineWidth: 1)
            )
    }

    @ViewBuilder
    func glassCapsuleBadge() -> some View {
        if #available(macOS 26.0, *) {
            self.glassEffect(.regular, in: .capsule)
        } else {
            self.background(.regularMaterial, in: Capsule())
        }
    }

    @ViewBuilder
    func glassSecondaryButton() -> some View {
        if #available(macOS 26.0, *) {
            self.buttonStyle(.glass)
        } else {
            self.buttonStyle(.bordered)
        }
    }

    @ViewBuilder
    func glassPrimaryButton(tint: Color = .accentColor) -> some View {
        if #available(macOS 26.0, *) {
            self.buttonStyle(.glassProminent).tint(tint)
        } else {
            self.buttonStyle(.borderedProminent).tint(tint)
        }
    }
}

struct ThemeTogglePill: View {
    let title: String?
    let activeIcon: String
    let inactiveIcon: String
    let isOn: Bool
    let theme: AccentTheme
    let disabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Image(systemName: isOn ? activeIcon : inactiveIcon)
                    .font(.system(size: 12, weight: .semibold))
                if let title {
                    Text(title)
                        .font(.system(size: 12.5, weight: isOn ? .semibold : .medium))
                }
            }
            .foregroundColor(isOn ? .white : .secondary.opacity(0.75))
            .padding(.horizontal, title == nil ? 9 : 11)
            .padding(.vertical, 6)
            .background {
                if isOn {
                    Capsule().fill(theme.gradient)
                } else {
                    Capsule().fill(Color.primary.opacity(0.07))
                }
            }
            .overlay {
                Capsule().stroke(
                    isOn ? theme.glowColor.opacity(0.65) : Color.primary.opacity(0.14),
                    lineWidth: 1
                )
            }
            .shadow(color: isOn ? theme.color.opacity(0.35) : .clear, radius: 5, y: 1.5)
        }
        .buttonStyle(.plain)
        .disabled(disabled)
        .opacity(disabled ? 0.55 : 1.0)
        .animation(.easeInOut(duration: 0.16), value: isOn)
    }
}

struct CrispToolbarMenuLabel: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 11.5, weight: .medium))
                .foregroundColor(.primary.opacity(0.82))
            Text(text)
                .font(.system(size: 12.5, weight: .medium))
                .foregroundColor(.primary)
                .lineLimit(1)
            Image(systemName: "chevron.up.chevron.down")
                .font(.system(size: 9, weight: .semibold))
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color(NSColor.controlBackgroundColor).opacity(0.72), in: Capsule())
        .overlay(Capsule().stroke(Color.primary.opacity(0.16), lineWidth: 1))
    }
}

// MARK: - Silky 60fps CoreAnimation Inline Text Progress Engine (Zero Reflow!)

final class SilkyTextOverlayCoordinator {
    let scrollView = NSScrollView()
    let textView = NSTextView()

    let lineAuraLayer = CAGradientLayer()
    let auroraRibbonLayer = CAGradientLayer()
    let charPillLayer = CALayer()
    let underlineBeamLayer = CAGradientLayer()
    let caretLayer = CAGradientLayer()
    let floatPillLayer = CALayer()
    let floatTextLayer = CATextLayer()
    let particleContainer = CALayer()

    private var lastText: String = ""
    private var lastFontSize: Double = -1
    private var lastStyle: ProgressDisplayStyle?
    private var lastTheme: AccentTheme?
    private var lastOffset: Int = -1
    private var lastTick: Int = -1
    private var lastWidth: CGFloat = -1
    private var hasPositionedOnce = false

    init() {
        scrollView.hasVerticalScroller = true
        scrollView.hasHorizontalScroller = false
        scrollView.autohidesScrollers = true
        scrollView.drawsBackground = false
        scrollView.borderType = .noBorder

        textView.isEditable = false
        textView.isSelectable = false
        textView.drawsBackground = false
        textView.textContainerInset = NSSize(width: 16, height: 16)
        textView.autoresizingMask = [.width]
        textView.isHorizontallyResizable = false
        textView.isVerticallyResizable = true
        textView.textContainer?.widthTracksTextView = true
        textView.textContainer?.lineFragmentPadding = 2
        textView.wantsLayer = true

        scrollView.documentView = textView

        let scale = NSScreen.main?.backingScaleFactor ?? 2.0

        lineAuraLayer.cornerRadius = 8
        lineAuraLayer.startPoint = CGPoint(x: 0, y: 0.5)
        lineAuraLayer.endPoint = CGPoint(x: 1, y: 0.5)
        lineAuraLayer.zPosition = -3

        auroraRibbonLayer.cornerRadius = 10
        auroraRibbonLayer.startPoint = CGPoint(x: 0, y: 0.5)
        auroraRibbonLayer.endPoint = CGPoint(x: 1, y: 0.5)
        auroraRibbonLayer.locations = [0.0, 0.35, 0.72, 1.0]
        auroraRibbonLayer.zPosition = -2

        charPillLayer.cornerRadius = 6
        charPillLayer.zPosition = 2

        underlineBeamLayer.cornerRadius = 1.5
        underlineBeamLayer.startPoint = CGPoint(x: 0, y: 0.5)
        underlineBeamLayer.endPoint = CGPoint(x: 1, y: 0.5)
        underlineBeamLayer.zPosition = 3

        caretLayer.cornerRadius = 1.5
        caretLayer.startPoint = CGPoint(x: 0.5, y: 0)
        caretLayer.endPoint = CGPoint(x: 0.5, y: 1)
        caretLayer.zPosition = 5

        floatPillLayer.cornerRadius = 7
        floatPillLayer.zPosition = 6

        floatTextLayer.contentsScale = scale
        floatTextLayer.alignmentMode = .center
        floatTextLayer.truncationMode = .none
        floatTextLayer.zPosition = 7

        particleContainer.zPosition = 4

        if let host = textView.layer {
            host.addSublayer(lineAuraLayer)
            host.addSublayer(auroraRibbonLayer)
            host.addSublayer(particleContainer)
            host.addSublayer(charPillLayer)
            host.addSublayer(underlineBeamLayer)
            host.addSublayer(caretLayer)
            host.addSublayer(floatPillLayer)
            host.addSublayer(floatTextLayer)
        }
    }

    func update(
        text: String,
        offset: Int,
        style: ProgressDisplayStyle,
        theme: AccentTheme,
        fontSize: Double,
        tick: Int,
        appearanceMode: AppearanceMode
    ) {
        textView.appearance = appearanceMode.nsAppearance
        let contentWidth = scrollView.contentSize.width
        let widthChanged = contentWidth > 20 && abs(contentWidth - lastWidth) > 1.0
        if widthChanged {
            lastWidth = contentWidth
            textView.frame.size.width = contentWidth
            textView.textContainer?.containerSize = NSSize(width: max(40, contentWidth - 32), height: .greatestFiniteMagnitude)
        }

        let styleChanged = (lastStyle != style)
        let themeChanged = (lastTheme != theme)
        let textChanged = (lastText != text) || (lastFontSize != fontSize)
        let offsetChanged = (lastOffset != offset) || (lastTick != tick)

        if textChanged {
            lastText = text
            lastFontSize = fontSize
            hasPositionedOnce = false
        }

        if styleChanged || themeChanged {
            lastStyle = style
            lastTheme = theme
            configureLayerStyles(style: style, theme: theme, fontSize: fontSize)
        }

        let safeCharOffset = max(0, min(offset, text.count))

        if textChanged || styleChanged || themeChanged || offsetChanged || widthChanged {
            applyStyledAttributedText(
                text: text,
                charOffset: safeCharOffset,
                style: style,
                theme: theme,
                fontSize: fontSize
            )
            updateOverlays(
                text: text,
                charOffset: safeCharOffset,
                style: style,
                theme: theme,
                fontSize: fontSize,
                animate: hasPositionedOnce && !styleChanged && !textChanged && !widthChanged,
                spawnEffects: hasPositionedOnce && offsetChanged && !styleChanged && !textChanged && !widthChanged
            )
            lastOffset = offset
            lastTick = tick
            if contentWidth > 20 {
                hasPositionedOnce = true
            }
        }
    }

    private func resolvedFont(style: ProgressDisplayStyle, fontSize: Double, weight: NSFont.Weight = .regular) -> NSFont {
        if style == .cyberLaser {
            return NSFont.monospacedSystemFont(ofSize: fontSize, weight: weight)
        }
        return NSFont.systemFont(ofSize: fontSize, weight: weight)
    }

    private func configureLayerStyles(style: ProgressDisplayStyle, theme: AccentTheme, fontSize: Double) {
        textView.effectiveAppearance.performAsCurrentDrawingAppearance {
            let main = theme.nsColor
            let glow = theme.nsGlowColor
            let isDark = textView.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua

            CATransaction.begin()
            CATransaction.setDisableActions(true)

            lineAuraLayer.isHidden = true
            auroraRibbonLayer.isHidden = true
            charPillLayer.isHidden = true
            underlineBeamLayer.isHidden = true
            caretLayer.isHidden = true
            floatPillLayer.isHidden = true
            floatTextLayer.isHidden = true
            particleContainer.isHidden = (style != .quantumWave && style != .starlightTrail)

            switch style {
            case .none:
                break

            case .liquidLens:
                lineAuraLayer.isHidden = false
                lineAuraLayer.colors = [
                    glow.withAlphaComponent(isDark ? 0.08 : 0.06).cgColor,
                    main.withAlphaComponent(isDark ? 0.04 : 0.03).cgColor,
                    NSColor.clear.cgColor
                ]

                charPillLayer.isHidden = false
                charPillLayer.cornerRadius = 7
                charPillLayer.backgroundColor = glow.withAlphaComponent(isDark ? 0.28 : 0.22).cgColor
                charPillLayer.borderWidth = 1.0
                charPillLayer.borderColor = NSColor.white.withAlphaComponent(isDark ? 0.50 : 0.78).cgColor
                charPillLayer.shadowColor = glow.cgColor
                charPillLayer.shadowRadius = 7
                charPillLayer.shadowOpacity = isDark ? 0.65 : 0.42
                charPillLayer.shadowOffset = .zero

                caretLayer.isHidden = false
                caretLayer.colors = [glow.cgColor, main.cgColor]
                caretLayer.shadowColor = glow.cgColor
                caretLayer.shadowRadius = 4
                caretLayer.shadowOpacity = 0.7
                caretLayer.shadowOffset = .zero

            case .auroraSweep:
                auroraRibbonLayer.isHidden = false
                auroraRibbonLayer.colors = [
                    NSColor.clear.cgColor,
                    glow.withAlphaComponent(isDark ? 0.28 : 0.22).cgColor,
                    main.withAlphaComponent(isDark ? 0.34 : 0.26).cgColor,
                    NSColor.clear.cgColor
                ]
                auroraRibbonLayer.shadowColor = glow.cgColor
                auroraRibbonLayer.shadowRadius = 10
                auroraRibbonLayer.shadowOpacity = 0.45
                auroraRibbonLayer.shadowOffset = .zero

                caretLayer.isHidden = false
                caretLayer.colors = [glow.cgColor, main.cgColor]
                caretLayer.shadowColor = glow.cgColor
                caretLayer.shadowRadius = 5
                caretLayer.shadowOpacity = 0.8
                caretLayer.shadowOffset = .zero

            case .springFloat:
                lineAuraLayer.isHidden = false
                lineAuraLayer.colors = [
                    main.withAlphaComponent(isDark ? 0.09 : 0.06).cgColor,
                    NSColor.clear.cgColor
                ]

                floatPillLayer.isHidden = false
                floatPillLayer.backgroundColor = main.cgColor
                floatPillLayer.borderWidth = 1.0
                floatPillLayer.borderColor = glow.withAlphaComponent(0.75).cgColor
                floatPillLayer.shadowColor = main.cgColor
                floatPillLayer.shadowRadius = 9
                floatPillLayer.shadowOpacity = 0.55
                floatPillLayer.shadowOffset = CGSize(width: 0, height: 3)

                floatTextLayer.isHidden = false
                floatTextLayer.foregroundColor = NSColor.white.cgColor

            case .starlightTrail:
                underlineBeamLayer.isHidden = false
                underlineBeamLayer.colors = [
                    NSColor.clear.cgColor,
                    glow.cgColor,
                    main.cgColor,
                    NSColor.clear.cgColor
                ]
                underlineBeamLayer.shadowColor = glow.cgColor
                underlineBeamLayer.shadowRadius = 6
                underlineBeamLayer.shadowOpacity = 0.85
                underlineBeamLayer.shadowOffset = .zero

                caretLayer.isHidden = false
                caretLayer.colors = [NSColor.white.cgColor, glow.cgColor]
                caretLayer.shadowColor = glow.cgColor
                caretLayer.shadowRadius = 6
                caretLayer.shadowOpacity = 0.9
                caretLayer.shadowOffset = .zero

            case .cyberLaser:
                lineAuraLayer.isHidden = false
                lineAuraLayer.colors = [
                    main.withAlphaComponent(0.24).cgColor,
                    glow.withAlphaComponent(0.10).cgColor,
                    NSColor.clear.cgColor
                ]

                charPillLayer.isHidden = false
                charPillLayer.cornerRadius = 4
                charPillLayer.backgroundColor = glow.withAlphaComponent(0.26).cgColor
                charPillLayer.borderWidth = 1.0
                charPillLayer.borderColor = glow.withAlphaComponent(0.85).cgColor
                charPillLayer.shadowColor = glow.cgColor
                charPillLayer.shadowRadius = 8
                charPillLayer.shadowOpacity = 0.90
                charPillLayer.shadowOffset = .zero

                caretLayer.isHidden = false
                caretLayer.colors = [NSColor.white.cgColor, glow.cgColor, main.cgColor]
                caretLayer.shadowColor = glow.cgColor
                caretLayer.shadowRadius = 9
                caretLayer.shadowOpacity = 1.0
                caretLayer.shadowOffset = .zero

            case .quantumWave:
                charPillLayer.isHidden = false
                charPillLayer.cornerRadius = 6
                charPillLayer.backgroundColor = main.withAlphaComponent(isDark ? 0.28 : 0.18).cgColor
                charPillLayer.borderWidth = 1.0
                charPillLayer.borderColor = glow.withAlphaComponent(0.65).cgColor
                charPillLayer.shadowColor = glow.cgColor
                charPillLayer.shadowRadius = 6
                charPillLayer.shadowOpacity = 0.55
                charPillLayer.shadowOffset = .zero

                caretLayer.isHidden = false
                caretLayer.colors = [glow.cgColor, main.cgColor]
                caretLayer.shadowColor = glow.cgColor
                caretLayer.shadowRadius = 6
                caretLayer.shadowOpacity = 0.85
                caretLayer.shadowOffset = .zero

            case .zenFocus:
                lineAuraLayer.isHidden = false
                lineAuraLayer.colors = [
                    main.withAlphaComponent(isDark ? 0.12 : 0.08).cgColor,
                    glow.withAlphaComponent(isDark ? 0.06 : 0.04).cgColor,
                    NSColor.clear.cgColor
                ]

                caretLayer.isHidden = false
                caretLayer.colors = [main.cgColor, glow.cgColor]
                caretLayer.shadowColor = main.cgColor
                caretLayer.shadowRadius = 3
                caretLayer.shadowOpacity = 0.45
                caretLayer.shadowOffset = .zero
            }

            CATransaction.commit()
        }
    }

    private func applyStyledAttributedText(
        text: String,
        charOffset: Int,
        style: ProgressDisplayStyle,
        theme: AccentTheme,
        fontSize: Double
    ) {
        textView.effectiveAppearance.performAsCurrentDrawingAppearance {
            let font = resolvedFont(style: style, fontSize: fontSize)
            let pStyle = NSMutableParagraphStyle()
            pStyle.lineSpacing = fontSize * 0.40
            pStyle.paragraphSpacing = fontSize * 0.55

            let isCyber = (style == .cyberLaser)
            let baseTextColor: NSColor = isCyber
                ? NSColor.white.withAlphaComponent(0.72)
                : NSColor.labelColor.withAlphaComponent(0.92)

            let attr = NSMutableAttributedString(
                string: text,
                attributes: [
                    .font: font,
                    .foregroundColor: baseTextColor,
                    .paragraphStyle: pStyle
                ]
            )

            if style == .none || text.isEmpty {
                textView.textStorage?.setAttributedString(attr)
                return
            }

            let main = theme.nsColor
            let glow = theme.nsGlowColor
            let safeOffset = max(0, min(charOffset, text.count))
            let swiftPos = text.index(text.startIndex, offsetBy: safeOffset)
            let doneUTF16Len = text.utf16.distance(from: text.startIndex, to: swiftPos)

            if doneUTF16Len > 0 {
                let doneRange = NSRange(location: 0, length: doneUTF16Len)
                switch style {
                case .none:
                    break
                case .liquidLens:
                    attr.addAttribute(.foregroundColor, value: main.withAlphaComponent(0.90), range: doneRange)
                case .auroraSweep:
                    attr.addAttribute(.foregroundColor, value: main.withAlphaComponent(0.88), range: doneRange)
                case .springFloat:
                    attr.addAttribute(.foregroundColor, value: main.withAlphaComponent(0.92), range: doneRange)
                case .starlightTrail:
                    attr.addAttribute(.foregroundColor, value: main.withAlphaComponent(0.86), range: doneRange)
                case .cyberLaser:
                    attr.addAttribute(.foregroundColor, value: glow.withAlphaComponent(0.94), range: doneRange)
                case .quantumWave:
                    attr.addAttribute(.foregroundColor, value: main.withAlphaComponent(0.92), range: doneRange)
                case .zenFocus:
                    attr.addAttribute(.foregroundColor, value: NSColor.secondaryLabelColor.withAlphaComponent(0.46), range: doneRange)
                }

                let trailCount = (style == .auroraSweep || style == .starlightTrail) ? 10 : 7
                let trailStartChar = max(0, safeOffset - trailCount)
                for step in trailStartChar..<safeOffset {
                    let frac = Double(step - trailStartChar + 1) / Double(max(1, safeOffset - trailStartChar))
                    let cStart = text.index(text.startIndex, offsetBy: step)
                    let cEnd = text.index(after: cStart)
                    let loc = text.utf16.distance(from: text.startIndex, to: cStart)
                    let len = text.utf16.distance(from: cStart, to: cEnd)
                    let r = NSRange(location: loc, length: len)

                    switch style {
                    case .liquidLens, .auroraSweep, .quantumWave, .starlightTrail:
                        let blended = main.blended(withFraction: CGFloat(frac * 0.68), of: glow) ?? main
                        attr.addAttribute(.foregroundColor, value: blended, range: r)
                    case .cyberLaser:
                        let blended = glow.blended(withFraction: CGFloat(frac * 0.55), of: .white) ?? glow
                        attr.addAttribute(.foregroundColor, value: blended, range: r)
                    case .zenFocus:
                        let alpha = 0.46 + frac * 0.44
                        attr.addAttribute(.foregroundColor, value: NSColor.labelColor.withAlphaComponent(CGFloat(alpha)), range: r)
                    case .springFloat:
                        let blended = main.blended(withFraction: CGFloat(frac * 0.45), of: glow) ?? main
                        attr.addAttribute(.foregroundColor, value: blended, range: r)
                    case .none:
                        break
                    }
                }
            }

            if swiftPos < text.endIndex {
                let nextPos = text.index(after: swiftPos)
                let loc = text.utf16.distance(from: text.startIndex, to: swiftPos)
                let len = text.utf16.distance(from: swiftPos, to: nextPos)
                let activeRange = NSRange(location: loc, length: len)

                switch style {
                case .springFloat:
                    attr.addAttribute(.foregroundColor, value: NSColor.clear, range: activeRange)
                case .cyberLaser:
                    attr.addAttribute(.foregroundColor, value: NSColor.white, range: activeRange)
                case .liquidLens, .quantumWave, .auroraSweep, .zenFocus, .starlightTrail:
                    attr.addAttribute(.foregroundColor, value: isCyber ? NSColor.white : NSColor.labelColor, range: activeRange)
                case .none:
                    break
                }
            }

            textView.textStorage?.setAttributedString(attr)
        }
    }

    private func updateOverlays(
        text: String,
        charOffset: Int,
        style: ProgressDisplayStyle,
        theme: AccentTheme,
        fontSize: Double,
        animate: Bool,
        spawnEffects: Bool
    ) {
        guard let lm = textView.layoutManager, let tc = textView.textContainer else { return }
        lm.ensureLayout(for: tc)

        let totalGlyphs = lm.numberOfGlyphs
        guard totalGlyphs > 0 else { return }

        let safeOffset = max(0, min(charOffset, max(0, text.count - 1)))
        let swiftPos = text.index(text.startIndex, offsetBy: safeOffset)
        let nextPos = swiftPos < text.endIndex ? text.index(after: swiftPos) : swiftPos
        let utf16Loc = text.utf16.distance(from: text.startIndex, to: swiftPos)
        let utf16Len = max(1, text.utf16.distance(from: swiftPos, to: nextPos))

        let nsLen = (text as NSString).length
        let clampedLoc = min(utf16Loc, max(0, nsLen - 1))
        let clampedLen = min(utf16Len, max(1, nsLen - clampedLoc))
        let charRange = NSRange(location: clampedLoc, length: clampedLen)
        let glyphRange = lm.glyphRange(forCharacterRange: charRange, actualCharacterRange: nil)
        let safeGlyphIdx = min(max(0, glyphRange.location), totalGlyphs - 1)

        var charRect = lm.boundingRect(forGlyphRange: glyphRange, in: tc)
        var lineRect = lm.lineFragmentRect(forGlyphAt: safeGlyphIdx, effectiveRange: nil)

        let origin = textView.textContainerOrigin
        charRect.origin.x += origin.x
        charRect.origin.y += origin.y
        lineRect.origin.x += origin.x
        lineRect.origin.y += origin.y

        let minW = max(fontSize * 0.56, charRect.width)
        let minH = max(fontSize * 1.24, charRect.height)
        charRect.size.width = minW
        charRect.size.height = minH

        let visibleRect = scrollView.documentVisibleRect
        let targetScrollRect = NSRect(
            x: 0,
            y: max(0, lineRect.minY - visibleRect.height * 0.35),
            width: max(1, textView.bounds.width),
            height: max(lineRect.height + 60, visibleRect.height * 0.70)
        )
        if !visibleRect.contains(lineRect) {
            NSAnimationContext.runAnimationGroup { ctx in
                ctx.duration = 0.22
                ctx.timingFunction = CAMediaTimingFunction(name: .easeOut)
                textView.scrollToVisible(targetScrollRect)
            }
        }

        if style == .none { return }

        let activeCharStr: String = {
            if charOffset < text.count {
                let ch = text[swiftPos]
                if ch == "\n" { return "↵" }
                if ch == " " { return " " }
                return String(ch)
            }
            return ""
        }()

        let fullLineWidth = max(40, textView.bounds.width - origin.x * 2)
        let targetLineFrame = CGRect(
            x: origin.x - 6,
            y: lineRect.minY - 2,
            width: fullLineWidth + 12,
            height: lineRect.height + 4
        )

        let padX: CGFloat = (style == .springFloat) ? 4.5 : 3.5
        let padY: CGFloat = 2.0
        let targetPillFrame = CGRect(
            x: charRect.minX - padX,
            y: charRect.minY - padY,
            width: charRect.width + padX * 2,
            height: charRect.height + padY * 2
        )

        let caretWidth: CGFloat = (style == .cyberLaser) ? 2.6 : 2.2
        let targetCaretFrame = CGRect(
            x: charRect.maxX + 1.0,
            y: charRect.minY - 1.0,
            width: caretWidth,
            height: charRect.height + 2.0
        )

        let ribbonWidth: CGFloat = 110
        let targetAuroraFrame = CGRect(
            x: charRect.midX - ribbonWidth * 0.65,
            y: charRect.minY - 3,
            width: ribbonWidth,
            height: charRect.height + 6
        )

        let beamW: CGFloat = max(42, charRect.width * 3.4)
        let targetUnderlineFrame = CGRect(
            x: charRect.midX - beamW * 0.55,
            y: charRect.maxY + 1.0,
            width: beamW,
            height: 2.6
        )

        if animate {
            let springFrame = { (layer: CALayer, target: CGRect, stiffness: CGFloat, damping: CGFloat) in
                let oldBounds = layer.presentation()?.bounds ?? layer.bounds
                let oldPos = layer.presentation()?.position ?? layer.position
                let newPos = CGPoint(x: target.midX, y: target.midY)
                let newBounds = CGRect(origin: .zero, size: target.size)

                let posAnim = CASpringAnimation(keyPath: "position")
                posAnim.fromValue = NSValue(point: oldPos)
                posAnim.toValue = NSValue(point: newPos)
                posAnim.stiffness = stiffness
                posAnim.damping = damping
                posAnim.mass = 0.85
                posAnim.duration = posAnim.settlingDuration

                let boundsAnim = CASpringAnimation(keyPath: "bounds")
                boundsAnim.fromValue = NSValue(rect: oldBounds)
                boundsAnim.toValue = NSValue(rect: newBounds)
                boundsAnim.stiffness = stiffness
                boundsAnim.damping = damping
                boundsAnim.mass = 0.85
                boundsAnim.duration = boundsAnim.settlingDuration

                CATransaction.begin()
                CATransaction.setDisableActions(true)
                layer.position = newPos
                layer.bounds = newBounds
                CATransaction.commit()

                layer.add(posAnim, forKey: "silkyPos")
                layer.add(boundsAnim, forKey: "silkyBounds")
            }

            if !lineAuraLayer.isHidden {
                springFrame(lineAuraLayer, targetLineFrame, 210, 26)
            }
            if !auroraRibbonLayer.isHidden {
                springFrame(auroraRibbonLayer, targetAuroraFrame, 190, 24)
            }
            if !charPillLayer.isHidden {
                springFrame(charPillLayer, targetPillFrame, 280, 25)
            }
            if !underlineBeamLayer.isHidden {
                springFrame(underlineBeamLayer, targetUnderlineFrame, 240, 24)
            }
            if !caretLayer.isHidden {
                springFrame(caretLayer, targetCaretFrame, 320, 27)
            }
            if !floatPillLayer.isHidden {
                let liftedPill = targetPillFrame.offsetBy(dx: 0, dy: -3.5)
                springFrame(floatPillLayer, liftedPill, 300, 22)

                let floatFont = resolvedFont(style: style, fontSize: fontSize, weight: .bold)
                CATransaction.begin()
                CATransaction.setDisableActions(true)
                floatTextLayer.font = floatFont
                floatTextLayer.fontSize = fontSize
                floatTextLayer.string = activeCharStr
                floatTextLayer.frame = CGRect(
                    x: liftedPill.minX,
                    y: liftedPill.minY + 1.0,
                    width: liftedPill.width,
                    height: liftedPill.height
                )
                CATransaction.commit()

                if spawnEffects {
                    let pop = CASpringAnimation(keyPath: "transform.scale")
                    pop.fromValue = 0.88
                    pop.toValue = 1.06
                    pop.stiffness = 380
                    pop.damping = 18
                    pop.duration = pop.settlingDuration
                    floatPillLayer.add(pop, forKey: "pop")
                    floatTextLayer.add(pop, forKey: "pop")
                }
            }
        } else {
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            lineAuraLayer.frame = targetLineFrame
            auroraRibbonLayer.frame = targetAuroraFrame
            charPillLayer.frame = targetPillFrame
            underlineBeamLayer.frame = targetUnderlineFrame
            caretLayer.frame = targetCaretFrame
            let liftedPill = targetPillFrame.offsetBy(dx: 0, dy: -3.5)
            floatPillLayer.frame = liftedPill
            floatTextLayer.font = resolvedFont(style: style, fontSize: fontSize, weight: .bold)
            floatTextLayer.fontSize = fontSize
            floatTextLayer.string = activeCharStr
            floatTextLayer.frame = CGRect(
                x: liftedPill.minX,
                y: liftedPill.minY + 1.0,
                width: liftedPill.width,
                height: liftedPill.height
            )
            CATransaction.commit()
        }

        if style == .quantumWave && spawnEffects {
            spawnQuantumRipple(around: charRect, theme: theme)
        } else if style == .starlightTrail && spawnEffects {
            spawnStarlightSparks(around: charRect, theme: theme)
        }
    }

    private func spawnQuantumRipple(around rect: CGRect, theme: AccentTheme) {
        textView.effectiveAppearance.performAsCurrentDrawingAppearance {
            let ring = CAShapeLayer()
            let diameter = max(rect.width, rect.height) * 1.15
            let ringBounds = CGRect(x: 0, y: 0, width: diameter, height: diameter)
            ring.bounds = ringBounds
            ring.position = CGPoint(x: rect.midX, y: rect.midY)
            ring.path = CGPath(ellipseIn: ringBounds, transform: nil)
            ring.fillColor = NSColor.clear.cgColor
            ring.strokeColor = theme.nsGlowColor.cgColor
            ring.lineWidth = 1.8
            ring.shadowColor = theme.nsGlowColor.cgColor
            ring.shadowRadius = 5
            ring.shadowOpacity = 0.8
            ring.shadowOffset = .zero

            particleContainer.addSublayer(ring)

            let scaleAnim = CABasicAnimation(keyPath: "transform.scale")
            scaleAnim.fromValue = 0.55
            scaleAnim.toValue = 2.45

            let fadeAnim = CABasicAnimation(keyPath: "opacity")
            fadeAnim.fromValue = 0.85
            fadeAnim.toValue = 0.0

            let widthAnim = CABasicAnimation(keyPath: "lineWidth")
            widthAnim.fromValue = 2.0
            widthAnim.toValue = 0.3

            let group = CAAnimationGroup()
            group.animations = [scaleAnim, fadeAnim, widthAnim]
            group.duration = 0.52
            group.timingFunction = CAMediaTimingFunction(name: .easeOut)
            group.isRemovedOnCompletion = false
            group.fillMode = .forwards

            CATransaction.begin()
            CATransaction.setCompletionBlock {
                ring.removeFromSuperlayer()
            }
            ring.add(group, forKey: "quantumRipple")
            CATransaction.commit()
        }
    }

    private func spawnStarlightSparks(around rect: CGRect, theme: AccentTheme) {
        textView.effectiveAppearance.performAsCurrentDrawingAppearance {
            let count = Int.random(in: 2...3)
            for i in 0..<count {
                let mote = CALayer()
                let size = CGFloat.random(in: 2.8...5.0)
                mote.bounds = CGRect(x: 0, y: 0, width: size, height: size)
                mote.cornerRadius = size / 2
                let startPt = CGPoint(
                    x: rect.midX + CGFloat.random(in: -5...5),
                    y: rect.midY + CGFloat.random(in: -3...4)
                )
                mote.position = startPt
                mote.backgroundColor = (i == 0 ? NSColor.white : theme.nsGlowColor).cgColor
                mote.shadowColor = theme.nsGlowColor.cgColor
                mote.shadowRadius = 4.5
                mote.shadowOpacity = 0.95
                mote.shadowOffset = .zero

                particleContainer.addSublayer(mote)

                let endPt = CGPoint(
                    x: startPt.x + CGFloat.random(in: -14...14),
                    y: startPt.y - CGFloat.random(in: 14...28)
                )

                let move = CABasicAnimation(keyPath: "position")
                move.fromValue = NSValue(point: startPt)
                move.toValue = NSValue(point: endPt)

                let fade = CABasicAnimation(keyPath: "opacity")
                fade.fromValue = 0.95
                fade.toValue = 0.0

                let shrink = CABasicAnimation(keyPath: "transform.scale")
                shrink.fromValue = 1.15
                shrink.toValue = 0.2

                let group = CAAnimationGroup()
                group.animations = [move, fade, shrink]
                group.duration = Double.random(in: 0.48...0.72)
                group.timingFunction = CAMediaTimingFunction(name: .easeOut)
                group.isRemovedOnCompletion = false
                group.fillMode = .forwards

                CATransaction.begin()
                CATransaction.setCompletionBlock {
                    mote.removeFromSuperlayer()
                }
                mote.add(group, forKey: "starlightMote")
                CATransaction.commit()
            }
        }
    }
}

struct SmoothProgressTextView: NSViewRepresentable {
    let text: String
    let offset: Int
    let style: ProgressDisplayStyle
    let theme: AccentTheme
    let fontSize: Double
    let pulseTick: Int
    let appearanceMode: AppearanceMode

    func makeCoordinator() -> SilkyTextOverlayCoordinator {
        SilkyTextOverlayCoordinator()
    }

    func makeNSView(context: Context) -> NSScrollView {
        context.coordinator.update(
            text: text,
            offset: offset,
            style: style,
            theme: theme,
            fontSize: fontSize,
            tick: pulseTick,
            appearanceMode: appearanceMode
        )
        return context.coordinator.scrollView
    }

    func updateNSView(_ nsView: NSScrollView, context: Context) {
        context.coordinator.update(
            text: text,
            offset: offset,
            style: style,
            theme: theme,
            fontSize: fontSize,
            tick: pulseTick,
            appearanceMode: appearanceMode
        )
    }
}

struct InlineProgressCanvas: View {
    let text: String
    let offset: Int
    let style: ProgressDisplayStyle
    let theme: AccentTheme
    let fontSize: Double
    let pulseTick: Int
    let appearanceMode: AppearanceMode

    var body: some View {
        ZStack {
            canvasBackground
            SmoothProgressTextView(
                text: text,
                offset: offset,
                style: style,
                theme: theme,
                fontSize: fontSize,
                pulseTick: pulseTick,
                appearanceMode: appearanceMode
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    @ViewBuilder
    private var canvasBackground: some View {
        switch style {
        case .cyberLaser:
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.06, blue: 0.11),
                    theme.color.opacity(0.18),
                    Color(red: 0.04, green: 0.05, blue: 0.09)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .liquidLens:
            LinearGradient(
                colors: [
                    Color(NSColor.textBackgroundColor).opacity(0.86),
                    theme.glowColor.opacity(0.07),
                    Color(NSColor.textBackgroundColor).opacity(0.88)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .auroraSweep, .starlightTrail:
            LinearGradient(
                colors: [
                    Color(NSColor.textBackgroundColor).opacity(0.86),
                    theme.color.opacity(0.05),
                    Color(NSColor.textBackgroundColor).opacity(0.88)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        default:
            Color(NSColor.textBackgroundColor).opacity(0.86)
        }
    }
}

// MARK: - Personalization Sheet

struct PersonalizeSheet: View {
    @ObservedObject var vm: TyperViewModel
    @Environment(\.dismiss) private var dismiss
    private let previewSample = "Marketing Mix Theory helps businesses plan controllable decisions smoothly.\nEach character glides with fluid motion directly inside your original text."

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("个性化界面", systemImage: "paintbrush.pointed.fill")
                    .font(.title3.weight(.semibold))
                Spacer()
                Button("完成") { dismiss() }
                    .glassPrimaryButton(tint: vm.accentTheme.color)
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("外观模式")
                            .font(.subheadline.weight(.semibold))
                        Picker("外观模式", selection: $vm.appearanceMode) {
                            ForEach(AppearanceMode.allCases) { mode in
                                Text(mode.rawValue).tag(mode)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(12)
                    .sheetSectionCard(cornerRadius: 14)

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("主题色")
                                .font(.subheadline.weight(.semibold))
                            Spacer()
                            Text(vm.accentTheme.rawValue)
                                .font(.caption.weight(.medium))
                                .foregroundStyle(vm.accentTheme.color)
                        }
                        HStack(spacing: 10) {
                            ForEach(AccentTheme.allCases) { theme in
                                Button {
                                    vm.accentTheme = theme
                                } label: {
                                    ZStack {
                                        Circle()
                                            .fill(theme.gradient)
                                            .frame(width: 28, height: 28)
                                            .shadow(color: theme.color.opacity(0.35), radius: 4, y: 2)
                                        if vm.accentTheme == theme {
                                            Circle()
                                                .stroke(theme.glowColor, lineWidth: 2.5)
                                                .frame(width: 34, height: 34)
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 11, weight: .bold))
                                                .foregroundColor(.white)
                                        }
                                    }
                                    .frame(width: 34, height: 34)
                                }
                                .buttonStyle(.plain)
                                .help(theme.rawValue)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(12)
                    .sheetSectionCard(cornerRadius: 14)

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("文本框实时进度特效")
                                .font(.subheadline.weight(.semibold))
                            Spacer()
                            Button {
                                vm.previewPlaying.toggle()
                            } label: {
                                Label(vm.previewPlaying ? "暂停预览" : "继续预览", systemImage: vm.previewPlaying ? "pause.fill" : "play.fill")
                                    .font(.caption)
                            }
                            .glassSecondaryButton()
                        }

                        LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                            ForEach(ProgressDisplayStyle.allCases) { style in
                                Button {
                                    vm.progressStyle = style
                                } label: {
                                    HStack(spacing: 9) {
                                        Image(systemName: style.icon)
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(vm.progressStyle == style ? vm.accentTheme.color : .secondary)
                                            .frame(width: 22)
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(style.rawValue)
                                                .font(.caption.weight(.semibold))
                                                .foregroundColor(.primary)
                                                .lineLimit(1)
                                            Text(style.subtitle)
                                                .font(.system(size: 10.5))
                                                .foregroundColor(.secondary)
                                                .lineLimit(2)
                                                .fixedSize(horizontal: false, vertical: true)
                                        }
                                        Spacer(minLength: 0)
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 8)
                                    .frame(maxWidth: .infinity, minHeight: 58, maxHeight: 58, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 11)
                                            .fill(vm.progressStyle == style ? vm.accentTheme.color.opacity(0.16) : Color.primary.opacity(0.03))
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 11)
                                            .stroke(vm.progressStyle == style ? vm.accentTheme.color : Color.primary.opacity(0.13), lineWidth: vm.progressStyle == style ? 1.5 : 1)
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        InlineProgressCanvas(
                            text: previewSample,
                            offset: vm.previewOffset,
                            style: vm.progressStyle,
                            theme: vm.accentTheme,
                            fontSize: vm.editorFontSize,
                            pulseTick: vm.previewTick,
                            appearanceMode: vm.appearanceMode
                        )
                        .frame(height: 120)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.primary.opacity(0.12), lineWidth: 1))
                    }
                    .padding(12)
                    .sheetSectionCard(cornerRadius: 14)

                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("文本框字号")
                                .font(.subheadline.weight(.semibold))
                            Spacer()
                            Text("\(Int(vm.editorFontSize)) pt")
                                .font(.caption.monospacedDigit())
                                .foregroundColor(.primary)
                        }
                        Slider(value: $vm.editorFontSize, in: 14...24, step: 1)
                        Divider()
                        Toggle("全部输入完成后播放提示音", isOn: $vm.playFinishSound)
                            .font(.subheadline)
                    }
                    .padding(12)
                    .sheetSectionCard(cornerRadius: 14)
                }
            }
        }
        .padding(18)
        .frame(width: 575, height: 700)
        .preferredColorScheme(vm.appearanceMode.colorScheme)
        .tint(vm.accentTheme.color)
        .onAppear {
            vm.startPreviewLoop(sampleLength: previewSample.count)
        }
        .onDisappear {
            vm.stopPreviewLoop()
        }
    }
}

// MARK: - Tuning & Profile Sheet

struct TuningSheet: View {
    @ObservedObject var vm: TyperViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("参数与配置文件（Profile）")
                    .font(.title3.weight(.semibold))
                Spacer()
                Button("恢复推荐默认") {
                    vm.resetParamsToRecommended()
                }
                .glassSecondaryButton()
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Text("配置名称")
                        .font(.caption.weight(.medium))
                        .foregroundColor(.primary)
                    TextField("例如：论文慢速配置", text: $vm.profileName)
                        .textFieldStyle(.roundedBorder)
                        .font(.caption)

                    Button {
                        vm.importProfileFromFile()
                    } label: {
                        Label("上传配置", systemImage: "square.and.arrow.down")
                    }
                    .glassSecondaryButton()

                    Button {
                        vm.exportProfileToFile()
                    } label: {
                        Label("下载配置", systemImage: "square.and.arrow.up")
                    }
                    .glassPrimaryButton(tint: vm.accentTheme.color)
                }
                Text("导出为 .json 文件，可备份或分享全部速度、手误与个性化界面设置")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(12)
            .sheetSectionCard(cornerRadius: 12)

            ScrollView {
                VStack(spacing: 12) {
                    rangeCard(title: "普通字符间隔", minVal: $vm.params.charMin, maxVal: $vm.params.charMax, bounds: 0.02...0.80, step: 0.01)
                    rangeCard(title: "词间空格间隔", minVal: $vm.params.spaceMin, maxVal: $vm.params.spaceMax, bounds: 0.04...1.20, step: 0.01)
                    rangeCard(title: "逗号 / 冒号 / 分号停顿（, : ;）", minVal: $vm.params.commaMin, maxVal: $vm.params.commaMax, bounds: 0.10...2.50, step: 0.05)
                    rangeCard(title: "句末停顿（. ? !）", minVal: $vm.params.sentenceMin, maxVal: $vm.params.sentenceMax, bounds: 0.20...5.00, step: 0.05)
                    rangeCard(title: "段落结束停顿（回车前）", minVal: $vm.params.paraBeforeMin, maxVal: $vm.params.paraBeforeMax, bounds: 0.30...6.00, step: 0.10)
                    rangeCard(title: "换行后停顿（回车后）", minVal: $vm.params.paraAfterMin, maxVal: $vm.params.paraAfterMax, bounds: 0.20...4.00, step: 0.10)

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("拟真细节与变速")
                                .font(.subheadline.weight(.semibold))
                            Spacer()
                            Text(String(format: "%.2fx – %.2fx", vm.params.speedVarMin, vm.params.speedVarMax))
                                .font(.caption.monospacedDigit())
                                .foregroundColor(.primary)
                        }
                        HStack {
                            Text("波动下限").font(.caption).frame(width: 78, alignment: .leading)
                            Slider(value: Binding(
                                get: { vm.params.speedVarMin },
                                set: { vm.params.speedVarMin = min($0, vm.params.speedVarMax); vm.markCustom() }
                            ), in: 0.4...1.5, step: 0.02)
                        }
                        HStack {
                            Text("波动上限").font(.caption).frame(width: 78, alignment: .leading)
                            Slider(value: Binding(
                                get: { vm.params.speedVarMax },
                                set: { vm.params.speedVarMax = max($0, vm.params.speedVarMin); vm.markCustom() }
                            ), in: 0.8...2.5, step: 0.02)
                        }
                        HStack {
                            Text("词间思考概率").font(.caption).frame(width: 78, alignment: .leading)
                            Slider(value: Binding(
                                get: { vm.params.thinkProb },
                                set: { vm.params.thinkProb = $0; vm.markCustom() }
                            ), in: 0...40, step: 1)
                            Text("\(Int(vm.params.thinkProb))%")
                                .font(.caption.monospacedDigit())
                                .frame(width: 36, alignment: .trailing)
                        }
                        Divider().padding(.vertical, 2)
                        HStack {
                            Text("拟真手误频率").font(.caption).frame(width: 78, alignment: .leading)
                            Slider(value: $vm.params.typoProb, in: 0.5...6.0, step: 0.5)
                            Text(String(format: "%.1f%%", vm.params.typoProb))
                                .font(.caption.monospacedDigit())
                                .frame(width: 36, alignment: .trailing)
                        }
                        Text("包含：相邻键误触、多打1~2字后回删、双击重字、相邻字母颠倒四种真人习惯")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(12)
                    .sheetSectionCard(cornerRadius: 12)
                }
                .padding(.vertical, 2)
            }

            HStack {
                Text("所有参数退出后自动保存，下次打开直接生效")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Button("完成") {
                    dismiss()
                }
                .glassPrimaryButton(tint: vm.accentTheme.color)
            }
        }
        .padding(18)
        .frame(width: 520, height: 620)
        .preferredColorScheme(vm.appearanceMode.colorScheme)
        .tint(vm.accentTheme.color)
    }

    @ViewBuilder
    private func rangeCard(
        title: String,
        minVal: Binding<Double>,
        maxVal: Binding<Double>,
        bounds: ClosedRange<Double>,
        step: Double
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Text(String(format: "%.2fs – %.2fs", minVal.wrappedValue, maxVal.wrappedValue))
                    .font(.caption.monospacedDigit())
                    .foregroundColor(.primary)
            }
            HStack {
                Text("最短").font(.caption).foregroundColor(.secondary).frame(width: 32, alignment: .leading)
                Slider(value: Binding(
                    get: { minVal.wrappedValue },
                    set: { minVal.wrappedValue = min($0, maxVal.wrappedValue); vm.markCustom() }
                ), in: bounds, step: step)
            }
            HStack {
                Text("最长").font(.caption).foregroundColor(.secondary).frame(width: 32, alignment: .leading)
                Slider(value: Binding(
                    get: { maxVal.wrappedValue },
                    set: { maxVal.wrappedValue = max($0, minVal.wrappedValue); vm.markCustom() }
                ), in: bounds, step: step)
            }
        }
        .padding(12)
        .sheetSectionCard(cornerRadius: 12)
    }
}

// MARK: - Main ContentView

struct ContentView: View {
    @StateObject private var vm = TyperViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Label("AutoTyper", systemImage: "keyboard")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(vm.accentTheme.gradient)

                Text("v1.0")
                    .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                    .foregroundStyle(vm.accentTheme.color)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(vm.accentTheme.color.opacity(0.12), in: Capsule())
                    .overlay(Capsule().stroke(vm.accentTheme.color.opacity(0.25), lineWidth: 0.8))

                ThemeTogglePill(
                    title: nil,
                    activeIcon: "pin.fill",
                    inactiveIcon: "pin",
                    isOn: vm.alwaysOnTop,
                    theme: vm.accentTheme,
                    disabled: false
                ) {
                    vm.alwaysOnTop.toggle()
                }
                .help(vm.alwaysOnTop ? "取消窗口置顶" : "窗口置顶")

                Button {
                    vm.showPersonalizeSheet = true
                } label: {
                    Label("个性化", systemImage: "paintbrush.pointed")
                        .font(.caption.weight(.medium))
                }
                .help("自定义外观、主题色与文本框实时进度特效")
                .glassSecondaryButton()

                Spacer()

                HStack(spacing: 10) {
                    Label("\(vm.wordCount) 词", systemImage: "text.word.spacing")
                    Divider().frame(height: 12)
                    Label("\(vm.charCount) 字符", systemImage: "character.cursor.ibeam")
                    if vm.charCount > 0 {
                        Divider().frame(height: 12)
                        Label("约 \(vm.formatDuration(vm.estimatedTotalSeconds))", systemImage: "clock")
                    }
                }
                .font(.caption.weight(.medium).monospacedDigit())
                .foregroundColor(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .glassCapsuleBadge()
            }

            ZStack(alignment: .topLeading) {
                if vm.isRunning || vm.canResume {
                    InlineProgressCanvas(
                        text: vm.normalizedText,
                        offset: vm.resumeOffset,
                        style: vm.progressStyle,
                        theme: vm.accentTheme,
                        fontSize: vm.editorFontSize,
                        pulseTick: vm.pulseTick,
                        appearanceMode: vm.appearanceMode
                    )

                    if vm.countdownRemaining > 0 {
                        VStack {
                            HStack {
                                Spacer()
                                Label("\(vm.countdownRemaining) 秒后开始…", systemImage: "timer")
                                    .font(.caption.weight(.semibold).monospacedDigit())
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(vm.accentTheme.gradient, in: Capsule())
                                    .shadow(color: vm.accentTheme.color.opacity(0.45), radius: 8, y: 2)
                                    .padding(14)
                            }
                            Spacer()
                        }
                    }

                    if vm.canResume {
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Button("返回编辑文本") {
                                    vm.resumeOffset = 0
                                    vm.progress = 0
                                }
                                .font(.caption.weight(.medium))
                                .glassSecondaryButton()
                                .padding(12)
                            }
                        }
                    }
                } else {
                    TextEditor(text: $vm.inputText)
                        .font(.system(size: vm.editorFontSize))
                        .lineSpacing(vm.editorFontSize * 0.40)
                        .scrollContentBackground(.hidden)
                        .padding(12)

                    if vm.inputText.isEmpty {
                        Text("在这里输入或粘贴要自动敲入的文本（支持多段落）…")
                            .font(.system(size: vm.editorFontSize))
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 16)
                            .allowsHitTesting(false)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .readableSurfaceCard(cornerRadius: 16)

            // Bottom Liquid Glass Floating Toolbar (Crisp Custom Menus + High-Contrast Toggles)
            HStack(spacing: 8) {
                Menu {
                    ForEach([3, 5, 8], id: \.self) { sec in
                        Button {
                            vm.countdownSeconds = sec
                        } label: {
                            if vm.countdownSeconds == sec {
                                Label("\(sec) 秒倒计时", systemImage: "checkmark")
                            } else {
                                Text("\(sec) 秒倒计时")
                            }
                        }
                    }
                } label: {
                    CrispToolbarMenuLabel(icon: "timer", text: "\(vm.countdownSeconds) 秒")
                }
                .menuStyle(.borderlessButton)
                .menuIndicator(.hidden)
                .fixedSize()
                .disabled(vm.isRunning)
                .opacity(vm.isRunning ? 0.55 : 1.0)
                .help("开始输入前的切换窗口倒计时")

                Menu {
                    ForEach(SpeedPreset.selectablePresets) { preset in
                        Button {
                            vm.selectPreset(preset)
                        } label: {
                            if vm.speedPreset == preset {
                                Label(preset.rawValue, systemImage: "checkmark")
                            } else {
                                Text(preset.rawValue)
                            }
                        }
                    }
                    if vm.speedPreset == .custom {
                        Divider()
                        Label(SpeedPreset.custom.rawValue, systemImage: "checkmark")
                    }
                } label: {
                    CrispToolbarMenuLabel(icon: "gauge.with.needle", text: vm.speedPreset.rawValue)
                }
                .menuStyle(.borderlessButton)
                .menuIndicator(.hidden)
                .fixedSize()
                .disabled(vm.isRunning)
                .opacity(vm.isRunning ? 0.55 : 1.0)
                .help("选择默认打字速度档位")

                ThemeTogglePill(
                    title: "拟真手误",
                    activeIcon: "sparkles",
                    inactiveIcon: "slash.circle",
                    isOn: vm.params.enableTypos,
                    theme: vm.accentTheme,
                    disabled: vm.isRunning
                ) {
                    vm.params.enableTypos.toggle()
                }
                .help(vm.params.enableTypos ? "拟真手误：已开启（点击关闭）" : "拟真手误：已关闭（点击开启）")

                Button {
                    vm.showTuningSheet = true
                } label: {
                    Label("参数", systemImage: "slider.horizontal.3")
                }
                .help("自定义速度参数与导入/导出配置 Profile")
                .glassSecondaryButton()
                .disabled(vm.isRunning)

                Spacer()

                if vm.isRunning {
                    Button {
                        vm.stop(reason: "已手动停止（可点「续敲」或按 ⇧⌘↩ 继续）")
                    } label: {
                        Label("停止 (全局 Esc)", systemImage: "stop.fill")
                    }
                    .glassPrimaryButton(tint: .red)
                } else {
                    Button {
                        vm.pasteFromClipboard()
                    } label: {
                        Image(systemName: "doc.on.clipboard")
                    }
                    .help("粘贴剪贴板")
                    .glassSecondaryButton()

                    Button("清空") {
                        vm.inputText = ""
                        vm.resumeOffset = 0
                        vm.progress = 0
                        vm.statusText = "粘贴文本后点击「开始输入」或按 ⌘↩，切到目标窗口点好光标"
                    }
                    .glassSecondaryButton()
                    .disabled(vm.inputText.isEmpty)

                    if vm.canResume {
                        Button {
                            vm.start(fromResume: true)
                        } label: {
                            Label("续敲 (\(vm.remainingChars))", systemImage: "forward.fill")
                        }
                        .keyboardShortcut(.return, modifiers: [.command, .shift])
                        .help("从上次暂停的位置继续输入 (⇧⌘↩)")
                        .glassPrimaryButton(tint: .orange)
                    }

                    Button {
                        vm.start(fromResume: false)
                    } label: {
                        Label("开始输入", systemImage: "play.fill")
                    }
                    .keyboardShortcut(.return, modifiers: .command)
                    .help("从头开始自动输入 (⌘↩)")
                    .glassPrimaryButton(tint: vm.accentTheme.color)
                    .disabled(vm.inputText.isEmpty)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .glassChromeBar(cornerRadius: 16)

            if vm.isRunning || vm.progress > 0 {
                ProgressView(value: vm.progress)
                    .tint(vm.isRunning ? vm.accentTheme.color : .orange)
            }

            HStack {
                Text(vm.statusText)
                    .font(.caption.weight(.medium))
                    .foregroundColor(.primary.opacity(0.88))
                    .lineLimit(1)
                Spacer()
                Text("⌘↩ 开始 · ⇧⌘↩ 续敲 · 全局 Esc 急停")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(18)
        .frame(minWidth: 760, minHeight: 500)
        .preferredColorScheme(vm.appearanceMode.colorScheme)
        .tint(vm.accentTheme.color)
        .onAppear {
            vm.applyAppearance()
            vm.updateWindowLevel()
        }
        .sheet(isPresented: $vm.showTuningSheet) {
            TuningSheet(vm: vm)
        }
        .sheet(isPresented: $vm.showPersonalizeSheet) {
            PersonalizeSheet(vm: vm)
        }
    }
}

@main
struct AutoTyperApp: App {
    init() {
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate(ignoringOtherApps: true)
    }

    var body: some Scene {
        WindowGroup("AutoTyper") {
            ContentView()
                .containerBackground(.regularMaterial, for: .window)
        }
        .defaultSize(width: 800, height: 540)
    }
}
