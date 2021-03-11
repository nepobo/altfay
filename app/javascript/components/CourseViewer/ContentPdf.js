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
        <button className="btn btn-white btn-sm" disabled={pageNumber == 1} onClick={() => setPageNumber(pageNumber - 1)}><i className="fas fa-chevron-left"></i></button>
        <div className="mg-x-10 text-white">{ window.t('course_viewer.page') } {pageNumber} { window.t('course_viewer.of') } {numPages}</div>
        <button className="btn btn-white btn-sm" disabled={pageNumber == numPages} href="#" onClick={() => setPageNumber(pageNumber + 1)}><i className="fas fa-chevron-right"></i></button>
      </div>
    </div>
  )
}

export default ContentPdf