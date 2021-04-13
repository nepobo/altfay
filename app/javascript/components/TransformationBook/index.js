import React, { Component } from 'react'
import DocViewer, { DocViewerRenderers } from 'react-doc-viewer'

class TransformationBook extends Component { 
  
  constructor(props) {
    super(props)
    
    this.state = {
      book: props.book
    }
  }
  
  componentDidMount() {
  }
  
  render() {
    const { book } = this.state
        
    return (
      <div>
        { book && book.status === 'generating' && 
          <div className="row">
            <div className="col-12 text-center">
              <div>Book is generating</div>
              <div className="spinner-border text-primary" role="status">
                <span className="visually-hidden">Loading...</span>
              </div>
            </div>
          </div>
        }
        
        { book && book.status === 'ready' &&
          <DocViewer 
            pluginRenderers={ DocViewerRenderers } 
            documents={[{ uri: book.url }]}
            style={{minHeight: '400px'}}
            config={{
              header: {
                disableHeader: true,
                disableFileName: true,
                retainURLParams: false
              }
            }}
          />
        }
        
        { book && book.status === 'failed' && 
          <div className="row">
            <div className="col-12 text-center">
              <div className="alert alert-danger">Unable to generate a book</div>
            </div>
          </div>
        }
      </div>
    )
  }
}

export default TransformationBook