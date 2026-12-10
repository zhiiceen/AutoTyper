import Cocoa

let outIcns = CommandLine.arguments[1]
let px = 1024
let rep = NSBitmapImageRep(
    bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
    colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
let s = CGFloat(px)
let inset = s * 0.08
let rect = NSRect(x: inset, y: inset, width: s - inset * 2, height: s - inset * 2)
let path = NSBezierPath(roundedRect: rect, xRadius: rect.width * 0.225, yRadius: rect.height * 0.225)

let grad = NSGradient(colors: [
    NSColor(calibratedRed: 0.20, green: 0.52, blue: 0.98, alpha: 1.0),
    NSColor(calibratedRed: 0.34, green: 0.32, blue: 0.92, alpha: 1.0),
    NSColor(calibratedRed: 0.16, green: 0.20, blue: 0.58, alpha: 1.0)
])!
grad.draw(in: path, angle: -55)

NSColor.white.withAlphaComponent(0.35).setStroke()
path.lineWidth = s * 0.018
path.stroke()

if let sym = NSImage(systemSymbolName: "keyboard", accessibilityDescription: nil)?
    .withSymbolConfiguration(.init(pointSize: s * 0.38, weight: .medium)) {
    let tinted = NSImage(size: sym.size)
    tinted.lockFocus()
    NSColor.white.set()
    let symRect = NSRect(origin: .zero, size: sym.size)
    sym.draw(in: symRect)
    symRect.fill(using: .sourceAtop)
    tinted.unlockFocus()
    tinted.draw(in: NSRect(x: (s - sym.size.width) / 2, y: (s - sym.size.height) / 2, width: sym.size.width, height: sym.size.height))
}
NSGraphicsContext.restoreGraphicsState()

let pngData = rep.representation(using: .png, properties: [:])!
func bigEndian(_ v: UInt32) -> Data {
    var be = v.bigEndian
    return Data(bytes: &be, count: 4)
}
let chunkSize = UInt32(8 + pngData.count)
let totalSize = UInt32(8 + chunkSize)
var icns = Data()
icns.append("icns".data(using: .ascii)!)
icns.append(bigEndian(totalSize))
icns.append("ic10".data(using: .ascii)!)
icns.append(bigEndian(chunkSize))
icns.append(pngData)
try icns.write(to: URL(fileURLWithPath: outIcns))
