# Working on icon-tests

## Conformance checks

Before adding or changing a check under `conformance/checks`, read
"Writing a check" and "The rules for a check" in
`conformance/README.md`, and `doc/CONFORMANCE.md` for how to classify
it.  In short:

- Every check cites its authority (`#^`) and quotes it (`#"`),
  verbatim, from the page cited.  An implementation is never the
  authority for a `required`, `optional` or `sysdef` check.  Where the
  documents are silent, the check is `reference` (expects what `icont`
  does, citing its sources) or `sensible` (expects the plain reading,
  and says what `icont` does instead).
- The description says what is expected; the file's comments say why,
  and which implementations differ.
- Run `conformance/lint` (it must report no errors) and the check under
  `conformance/run icont` before committing.  Update the counts in
  `README.md` and the table in `conformance/README.md`.

The books are public: https://www2.cs.arizona.edu/icon/ftp/doc/lb1up.pdf
and, for graphics, https://www2.cs.arizona.edu/icon/ftp/doc/gb1up.pdf.
Page numbers in citations are the printed ones: the PDF page minus 22
in the book, minus 24 in the graphics book.  The graphics book's PDF is
a scan with poor OCR text; quote it from the page image, not the text.
