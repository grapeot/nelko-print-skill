import CoreGraphics
import Foundation
import PDFKit

let directory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let inchSize = CGRect(x: 0, y: 0, width: 288, height: 432)
let metricSize = CGRect(x: 0, y: 0, width: 100 * 72 / 25.4, height: 150 * 72 / 25.4)

func fixture(_ name: String, box: CGRect, pages: Int = 1, info: CFDictionary? = nil) throws {
    var media = box
    let url = directory.appendingPathComponent(name)
    guard let context = CGContext(url as CFURL, mediaBox: &media, info) else {
        throw CocoaError(.fileWriteUnknown)
    }
    for _ in 0..<pages {
        context.beginPDFPage(nil)
        context.setFillColor(CGColor(gray: 0, alpha: 1))
        context.fill(CGRect(x: 20, y: 20, width: 40, height: 60))
        context.endPDFPage()
    }
    context.closePDF()
}

try fixture("fixture 4x6.pdf", box: inchSize)
try fixture("metric.PDF", box: metricSize)
try fixture("landscape.pdf", box: CGRect(x: 0, y: 0, width: 432, height: 288))
try fixture("two-pages.pdf", box: inchSize, pages: 2)
try fixture("letter.pdf", box: CGRect(x: 0, y: 0, width: 612, height: 792))
let passwordOptions = [
    kCGPDFContextOwnerPassword: "example-fixture-owner",
    kCGPDFContextUserPassword: "example-fixture-reader",
] as CFDictionary
try fixture("encrypted.pdf", box: inchSize, info: passwordOptions)

let source = directory.appendingPathComponent("fixture 4x6.pdf")
let edited = PDFDocument(url: source)!
let page = edited.page(at: 0)!
page.rotation = 90
precondition(edited.write(to: directory.appendingPathComponent("rotated.pdf")))
page.rotation = 0
page.setBounds(CGRect(x: 5, y: 5, width: 278, height: 422), for: .cropBox)
precondition(edited.write(to: directory.appendingPathComponent("cropped.pdf")))
