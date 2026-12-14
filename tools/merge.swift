import PDFKit

// Appends the pages of each extra PDF to the body PDF and sets the metadata.
// Usage: swift merge.swift body.pdf out.pdf extra.pdf...
let args = CommandLine.arguments
let body = PDFDocument(url: URL(fileURLWithPath: args[1]))!
for path in args.dropFirst(3) {
    let extra = PDFDocument(url: URL(fileURLWithPath: path))!
    for i in 0..<extra.pageCount {
        body.insert(extra.page(at: i)!, at: body.pageCount)
    }
}
body.documentAttributes = [
    PDFDocumentAttribute.titleAttribute: "Gustavo Campos — CV",
    PDFDocumentAttribute.authorAttribute: "Gustavo Campos",
]
body.write(to: URL(fileURLWithPath: args[2]))
print("\(args[2]): \(body.pageCount) pages")
