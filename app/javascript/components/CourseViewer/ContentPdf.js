import React, { useState } from 'react'
//import { Document, Page } from 'react-pdf'
import { Document, Page } from 'react-pdf/dist/entry.webpack'
import 'react-pdf/dist/Page/AnnotationLayer.css'

const ContentPdf = (props) => {
  const [numPages, setNumPages] = useState(null)
  const [pageNumber, setPageNumber] = useState(1)
  const lection = props.lection

  function onDocumentLoadSuccess({ numPages }) {
    setNumPages(numPages)
  }
  
  return (
    <div>
      <Document
        file={lection.content.url}
        onLoadSuccess={onDocumentLoadSuccess}
        className="d-flex justify-content-center"
      >
        <Page pageNumber={pageNumber} />
      </Document>
      <div className="pd-20 d-flex align-items-center justify-content-center">
        <button className="btn btn-white btn-sm" disabled={pageNumber == 1} onClick={() => setPageNumber(pageNumber - 1)}>Prev page</button>
        <div className="mg-x-10 text-white">Page {pageNumber} of {numPages}</div>
        <button className="btn btn-white btn-sm" disabled={pageNumber == numPages} href="#" onClick={() => setPageNumber(pageNumber + 1)}>Next page</button>
      </div>
    </div>
  )
}

export default ContentPdf