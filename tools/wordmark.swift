// wordmark.swift — turn text set in any installed font into pure SVG outlines (no font needed to view it).
// usage: swift wordmark.swift "Text" "Font PostScript or family name" [size=200] [tracking=0] [color=#111]
//   tracking is in thousandths of an em (−20 = tighter, like big display type). Prints the SVG to stdout.
// list fonts: swift wordmark.swift --list [filter]
import AppKit
import CoreText

let a = CommandLine.arguments
if a.count >= 2, a[1] == "--list" {
    let filter = a.count > 2 ? a[2].lowercased() : ""
    for n in NSFontManager.shared.availableFonts where filter.isEmpty || n.lowercased().contains(filter) { print(n) }
    exit(0)
}
guard a.count >= 3 else { print("usage: swift wordmark.swift \"Text\" \"Font\" [size] [tracking] [color]"); exit(1) }
let text = a[1], size = a.count > 3 ? CGFloat(Double(a[3]) ?? 200) : 200
let tracking = a.count > 4 ? CGFloat(Double(a[4]) ?? 0) / 1000 * size : 0
let color = a.count > 5 ? a[5] : "#111111"
let font = CTFontCreateWithName(a[2] as CFString, size, nil)
FileHandle.standardError.write("using font: \(CTFontCopyPostScriptName(font))\n".data(using: .utf8)!)

let line = CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: [.font: font, .kern: tracking]))
let path = CGMutablePath()
for run in CTLineGetGlyphRuns(line) as! [CTRun] {
    let n = CTRunGetGlyphCount(run)
    var glyphs = [CGGlyph](repeating: 0, count: n), pos = [CGPoint](repeating: .zero, count: n)
    CTRunGetGlyphs(run, CFRange(location: 0, length: n), &glyphs)
    CTRunGetPositions(run, CFRange(location: 0, length: n), &pos)
    let runFont = (CTRunGetAttributes(run) as NSDictionary)[kCTFontAttributeName] as! CTFont
    for i in 0..<n {
        if let g = CTFontCreatePathForGlyph(runFont, glyphs[i], nil) {
            path.addPath(g, transform: CGAffineTransform(translationX: pos[i].x, y: pos[i].y))
        }
    }
}
let box = path.boundingBoxOfPath
// Flip y (CoreText is y-up, SVG is y-down) and move to the origin.
var t = CGAffineTransform(a: 1, b: 0, c: 0, d: -1, tx: -box.minX, ty: box.maxY)
let flipped = path.copy(using: &t)!
func f(_ v: CGFloat) -> String { String(format: "%.2f", v).replacingOccurrences(of: ".00", with: "") }
var d = ""
flipped.applyWithBlock { el in
    let p = el.pointee.points
    switch el.pointee.type {
    case .moveToPoint: d += "M\(f(p[0].x)) \(f(p[0].y))"
    case .addLineToPoint: d += "L\(f(p[0].x)) \(f(p[0].y))"
    case .addQuadCurveToPoint: d += "Q\(f(p[0].x)) \(f(p[0].y)) \(f(p[1].x)) \(f(p[1].y))"
    case .addCurveToPoint: d += "C\(f(p[0].x)) \(f(p[0].y)) \(f(p[1].x)) \(f(p[1].y)) \(f(p[2].x)) \(f(p[2].y))"
    case .closeSubpath: d += "Z"
    @unknown default: break
    }
}
print("""
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 \(f(box.width)) \(f(box.height))" width="\(f(box.width))" height="\(f(box.height))">
  <path fill="\(color)" d="\(d)"/>
</svg>
""")
