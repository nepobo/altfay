import React, { Component } from 'react'
import { Modal, Button, OverlayTrigger } from 'react-bootstrap'
import Cropper from 'react-cropper'
import { client } from '../Client'
import 'cropperjs/dist/cropper.css'

class ImageCropper extends Component {

  state = {
    showModal: false,
    canSubmit: false,
    src: '',
    cropResult: null,
  }

  onChange = (e) => {
    e.preventDefault()
    let files
    if (e.dataTransfer) {
      files = e.dataTransfer.files
    } else if (e.target) {
      files = e.target.files
    }
    const reader = new FileReader()
    reader.onload = () => {
      this.setState({ src: reader.result })
    }
    reader.readAsDataURL(files[0])
  }

  onCrop = () => {
    if (this.cropper === null) {
      this.setState({
        canSubmit: false,
        cropResult: null
      })
    }
    if (this.cropper && typeof(this.cropper.getCroppedCanvas() != 'undefined')) {
      this.setState({
        cropResult: this.cropper.getCroppedCanvas({width: 640, height: 426}).toDataURL(),
        canSubmit: true
      })
    }
  }

  close = () => {
    this.setState({ showModal: false });
  }

  open = () => {
    //src: this.props.employee.avatar_image_url()
    this.setState({ showModal: true, cropResult: null });
  }

  updateImage = (e) => {
    e.preventDefault()
    this.setState({ canSubmit: false })
    //const employee_id = this.props.employee.id
    const cropped_photo = this.state.cropResult
    console.log(cropped_photo)
    //client.updateEmployeePhoto(employee_id, cropped_photo)
    //.then((employee) => {
    //    if (employee.id) {
    //      _this.props.onUpdateEmployeePhoto(employee)
    //      _this.close()
    //    } else {
          //_this.refs.form.updateInputsWithError(employee);
    //    }
    //});
  }

 render() {

    return (
      <div>
        <Button
          bsclass="btn btn-white btn-outline btn-xs"
          type="button"
          onClick={ this.open }
        >
          Change Image
        </Button>
        <Modal show={ this.state.showModal } onHide={ this.close }>
            <Modal.Body>
              <div className="row">
                <div className="col-md-12">
                  <div style={{ marginBottom: "10px" }}>
                    <input type="file" onChange={ this.onChange } />
                  </div>
                </div>
                <div className="col-md-12 text-center">
                  <Cropper
                    style={{ height: 300, width: '100%' }}
                    initialAspectRatio={16 / 9}
                    aspectRatio={16 / 9}
                    preview=".img-preview"
                    guides={false}
                    crop={this.onCrop}
                    src={this.state.src}
                    ref={cropper => { this.cropper = cropper; }}
                  />
                </div>
              </div>
              <div className="row">
                <div className="col-md-12 text-center">
                  <h1>Preview</h1>
                  <div className="img-preview" style={{ height: 200, marginLeft: 'auto', marginRight: 'auto' }} />
                </div>
              </div>
            </Modal.Body>

            <Modal.Footer>
              <Button
                bsClass="btn btn-primary"
                type="submit"
                disabled={ !this.state.canSubmit }
                onClick={ this.updateImage }
              >Save</Button>
              <Button onClick={ this.close }>Close</Button>
            </Modal.Footer>
        </Modal>
      </div>
    );
  }
}

export default ImageCropper
