// render.swift — rasterize an SVG to PNG(s) so a design can be looked at.
// usage: swift render.swift in.svg out.png [size ...]      (sizes in px, default 512)
//        several sizes → out-16.png, out-32.png … plus a contact sheet out.png
import AppKit

let args = CommandLine.arguments
guard args.count >= 3, let image = NSImage(contentsOf: URL(fileURLWithPath: args[1])) else {
    FileHandle.standardError.write("usage: swift render.swift in.svg out.png [size ...]\n".data(using: .utf8)!); exit(1)
}
let sizes = args.count > 3 ? args.dropFirst(3).compactMap { Int($0) } : [512]
let base = URL(fileURLWithPath: args[2])

func draw(_ px: Int, background: NSColor? = nil) -> NSBitmapImageRep {
    let aspect = image.size.height / max(image.size.width, 1)
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: Int((Double(px) * aspect).rounded()),
                               bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                               colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let rect = NSRect(x: 0, y: 0, width: rep.pixelsWide, height: rep.pixelsHigh)
    if let background { background.setFill(); rect.fill() }
    image.draw(in: rect)
    NSGraphicsContext.restoreGraphicsState()
    return rep
}
func save(_ rep: NSBitmapImageRep, _ url: URL) { try! rep.representation(using: .png, properties: [:])!.write(to: url) }

if sizes.count == 1 { save(draw(sizes[0]), base); print(base.path); exit(0) }

// Several sizes: one file each, plus a contact sheet showing every size at 1:1 on light and dark.
let stem = base.deletingPathExtension().path
for s in sizes { save(draw(s), URL(fileURLWithPath: "\(stem)-\(s).png")) }
let aspect = image.size.height / max(image.size.width, 1)
let pad = 24, maxS = Int((Double(sizes.max()!) * aspect).rounded()), width = sizes.reduce(pad) { $0 + $1 + pad }, height = (maxS + pad) * 2 + pad
let sheet = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: width, pixelsHigh: height, bitsPerSample: 8, samplesPerPixel: 4,
                             hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: sheet)
NSColor(white: 0.97, alpha: 1).setFill(); NSRect(x: 0, y: maxS + pad + pad / 2, width: width, height: maxS + pad * 3 / 2).fill()
NSColor(white: 0.08, alpha: 1).setFill(); NSRect(x: 0, y: 0, width: width, height: maxS + pad + pad / 2).fill()
var x = pad
for s in sizes {
    let h = Int((Double(s) * aspect).rounded())
    for y in [maxS + pad * 2, pad] {
        image.draw(in: NSRect(x: x, y: y, width: s, height: h), from: .zero, operation: .sourceOver, fraction: 1)
    }
    x += s + pad
}
NSGraphicsContext.restoreGraphicsState()
save(sheet, base); print(base.path)
