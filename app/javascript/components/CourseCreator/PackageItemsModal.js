import React, { useState, useEffect } from 'react'
import { client } from './../Client'
import Loader from '../../helpers/Loader'
import { Modal, Button } from 'react-bootstrap'
import CheckboxTree from 'react-checkbox-tree'
import { toastrNotification } from '../../helpers/Toastr'

import 'react-checkbox-tree/lib/react-checkbox-tree.css'

export default function PackageItemsModal({ course }) {
  const [open, setOpen] = useState(false)
  const [checked, setChecked] = useState([])
  const [courses, setCourses] = useState([])
  const [loading, setLoading] = useState(false)
  const [disabled, setDisabled] = useState(false)

  useEffect(() => {
    setLoading(true)
    client.getCourses().then(items => {
      const fetchedCourses = items.filter(item => !item.package).map(item => {
        return {value: item.id, label: item.title}
      })
      setCourses(fetchedCourses)
      setLoading(false)
    })
  }, [])

  const handleOpen = () => {
    setOpen(true)
  }

  const handleClose = () => {
    setOpen(false)
  }

  const handleCheck = (checked) => {
    setChecked(checked)
  }

  const submit = () => {
    setDisabled(true)
    client.createCoursePackageItems(course.id, checked).then(response => {
      if (response.success) {
        setDisabled(false)
        setOpen(false)
        Turbo.visit(window.location)
      } else {
        setDisabled(false)
        toastrNotification({ type: 'error', title: 'Unable to add courses' })
      }
    })
  }

  return (
    <>
      <Button variant="white" className="btn btn-sm btn-white" onClick={handleOpen}>
        <i className="fas fa-plus icon" />
        <span className="mg-l-5">
          { window.t("course.add_courses") }
        </span>
      </Button>
      <Modal show={open} onHide={handleClose}>
        <Modal.Header closeButton>
          <Modal.Title className="modal-title tx-16">
            { window.t('course.select_package_courses') }
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          { loading && <Loader /> }

          { !loading && courses.length > 0 &&
            <CheckboxTree
                checked={checked}
                noCascade
                nodes={courses}
                onCheck={handleCheck}
            />
          }

          { !loading && courses.length == 0 &&
            <div className="text-center">
              { window.t('course.no_available_courses_for_package') }
            </div>
          }

        </Modal.Body>
        <Modal.Footer>
          <Button variant="link" onClick={handleClose}>{ window.t('cancel') }</Button>
          <Button className="btn btn-primary ml-auto" disabled={disabled} onClick={submit} >
            { disabled &&
              <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
            }
            &#160;{ window.t('add') }
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  )
}