import PDFKit

// Writes the last page of a PDF to a new file.  Usage: swift extract.swift in.pdf out.pdf
let args = CommandLine.arguments
let src = PDFDocument(url: URL(fileURLWithPath: args[1]))!
let out = PDFDocument()
out.insert(src.page(at: src.pageCount - 1)!, at: 0)
out.write(to: URL(fileURLWithPath: args[2]))
