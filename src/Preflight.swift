import Foundation
import PDFKit

struct LabelStock {
    let name: String
    let width: CGFloat
    let height: CGFloat

    func matches(_ box: CGRect) -> Bool {
        // PDF generators can round metric page sizes to whole points.
        abs(width - box.width) <= 1 && abs(height - box.height) <= 1
    }
}

func fail(_ message: String, status: Int32 = 1) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(status)
}

let arguments = Array(CommandLine.arguments.dropFirst())
let usage = "Usage: ./scripts/preflight label.pdf"
if arguments == ["--help"] || arguments == ["-h"] {
    print(usage)
    exit(0)
}
guard arguments.count == 1 else {
    fail(usage, status: 2)
}

let url = URL(fileURLWithPath: arguments[0])
guard url.pathExtension.lowercased() == "pdf",
    let values = try? url.resolvingSymlinksInPath().resourceValues(forKeys: [.isRegularFileKey]),
    values.isRegularFile == true,
    let document = PDFDocument(url: url)
else {
    fail("Cannot open a regular PDF file.")
}
guard !document.isEncrypted else {
    fail("Choose an unlocked, unencrypted PDF.")
}
guard document.pageCount == 1, let page = document.page(at: 0) else {
    fail("Choose a PDF with exactly one page.")
}

let media = page.bounds(for: .mediaBox)
let crop = page.bounds(for: .cropBox)
let labelStocks = [
    LabelStock(name: "4x6 in", width: 288, height: 432),
    LabelStock(name: "100x150 mm", width: 100 * 72 / 25.4, height: 150 * 72 / 25.4),
]
guard page.rotation % 180 == 0,
    let stock = labelStocks.first(where: { $0.matches(media) && $0.matches(crop) }),
    abs(media.minX - crop.minX) <= 1,
    abs(media.minY - crop.minY) <= 1
else {
    fail("Expected an uncropped portrait 4x6 in or 100x150 mm page.")
}

print("Ready for preview (\(stock.name), one page).")
