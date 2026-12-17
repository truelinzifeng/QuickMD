import AppKit
import Foundation
let assetDirectory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let sizes: [(String, Int)] = [("icon_16x16.png",16),("icon_16x16@2x.png",32),("icon_32x32.png",32),("icon_32x32@2x.png",64),("icon_128x128.png",128),("icon_128x128@2x.png",256),("icon_256x256.png",256),("icon_256x256@2x.png",512),("icon_512x512.png",512),("icon_512x512@2x.png",1024)]
let image = NSImage(size: NSSize(width: 1024, height: 1024))
image.lockFocus()
let body = NSBezierPath(roundedRect: NSRect(x: 78, y: 79, width: 868, height: 868), xRadius: 190, yRadius: 190)
let bodyShadow = NSShadow(); bodyShadow.shadowColor = NSColor(calibratedWhite: 0, alpha: 0.24); bodyShadow.shadowBlurRadius = 24; bodyShadow.shadowOffset = NSSize(width: 0, height: -12); bodyShadow.set()
NSGradient(starting: NSColor(calibratedRed: 0.31, green: 0.32, blue: 0.34, alpha: 1), ending: NSColor(calibratedRed: 0.17, green: 0.18, blue: 0.20, alpha: 1))!.draw(in: body, angle: -85)
NSShadow().set()
NSColor(calibratedWhite: 0.78, alpha: 0.45).setStroke(); body.lineWidth = 4; body.stroke()
let inner = NSBezierPath(roundedRect: NSRect(x: 112, y: 112, width: 800, height: 800), xRadius: 158, yRadius: 158)
NSColor(calibratedRed: 0.20, green: 0.21, blue: 0.23, alpha: 1).setFill(); inner.fill()
NSColor(calibratedWhite: 0.75, alpha: 0.18).setStroke(); inner.lineWidth = 3; inner.stroke()
let sheet = NSBezierPath(roundedRect: NSRect(x: 202, y: 174, width: 620, height: 680), xRadius: 54, yRadius: 54)
let sheetShadow = NSShadow(); sheetShadow.shadowColor = NSColor(calibratedWhite: 0, alpha: 0.22); sheetShadow.shadowBlurRadius = 16; sheetShadow.shadowOffset = NSSize(width: 0, height: -8); sheetShadow.set()
NSGradient(starting: NSColor(calibratedRed: 0.975, green: 0.971, blue: 0.953, alpha: 1), ending: NSColor(calibratedRed: 0.87, green: 0.88, blue: 0.87, alpha: 1))!.draw(in: sheet, angle: -85)
NSShadow().set()
NSColor(calibratedWhite: 1, alpha: 0.62).setStroke(); sheet.lineWidth = 3; sheet.stroke()
let seam = NSBezierPath(roundedRect: NSRect(x: 218, y: 193, width: 10, height: 640), xRadius: 5, yRadius: 5)
NSColor(calibratedRed: 0.60, green: 0.65, blue: 0.68, alpha: 0.45).setFill(); seam.fill()
let title = "M" as NSString
let font = NSFont.systemFont(ofSize: 386, weight: .semibold)
let titleAttributes: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: NSColor(calibratedRed: 0.20, green: 0.23, blue: 0.26, alpha: 1)]
let titleSize = title.size(withAttributes: titleAttributes)
title.draw(at: NSPoint(x: 512 - titleSize.width / 2, y: 322), withAttributes: titleAttributes)
let rule = NSBezierPath(roundedRect: NSRect(x: 366, y: 296, width: 292, height: 12), xRadius: 6, yRadius: 6)
NSColor(calibratedRed: 0.54, green: 0.60, blue: 0.64, alpha: 0.72).setFill(); rule.fill()
image.unlockFocus()
for (name, size) in sizes {
    let target = NSImage(size: NSSize(width: size, height: size))
    target.lockFocus()
    image.draw(in: NSRect(x: 0, y: 0, width: size, height: size), from: NSRect(x: 0, y: 0, width: 1024, height: 1024), operation: .copy, fraction: 1)
    target.unlockFocus()
    let bitmap = NSBitmapImageRep(data: target.tiffRepresentation!)!
    try bitmap.representation(using: .png, properties: [:])!.write(to: assetDirectory.appendingPathComponent(name))
}
