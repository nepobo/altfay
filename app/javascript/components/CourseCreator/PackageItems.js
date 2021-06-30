import React, { useState, useEffect } from 'react'
import { client } from '../Client'
import CourseCreatorNav from './CourseCreatorNav'
import { Button } from 'react-bootstrap'
import { toastrNotification } from '../../helpers/Toastr'
import Loader from '../../helpers/Loader'
import PackageItemsModal from './PackageItemsModal'
import { sortableHandle, SortableContainer, SortableElement } from 'react-sortable-hoc'
import arrayMove from 'array-move'

const DragHandle = sortableHandle(() => (
  <span className="package-item-grag-handle">
    <i className="fas fa-arrows-alt-v"></i>
  </span>
))

const SortablePackageItem = SortableElement(({packageItem, checked, onCourseCheck}) => {
  return (
    <div className={"card mb-3 col-12 package-course-item " + (checked.includes(packageItem.course.id) ? "checked" : "")} key={packageItem.id}>
      <div className="row no-gutters" onClick={() => onCourseCheck(packageItem.course.id)} style={{cursor: 'pointer'}}>
        <div className="col-sm-3">
          <img src={packageItem.course.image_url} />
        </div>
        <div className="col-sm-9">
          <div className="card-body">
            <DragHandle />
            <h5 className="text-truncate color-body">
              { packageItem.course.title }
            </h5>
            { packageItem.course.sub_title &&
              <p className="mg-b-0 tx-12 text-truncate tx-color-03" style={{height: "15px"}}>{ packageItem.course.sub_title }</p>
            }
          </div>
        </div>
      </div>
    </div>
  )
})

const SortablePackageItemsList = SortableContainer(({packageItems, checked, onCourseCheck}) => {
  return (
    <div className="row mg-t-20 no-gutters">
      { packageItems.map((packageItem, index) => (
        <SortablePackageItem
          key={packageItem.id}
          index={index}
          packageItem={packageItem}
          onCourseCheck={onCourseCheck}
          checked={checked}
        />
      ))}
    </div>
  )
})

export default function PackageItems({course, history, location, match, onUpdateCourse}) {
  const [loading, setLoading] = useState(false)
  const [packageItems, setPackageItems] = useState([])
  const [checked, setChecked] = useState([])

  useEffect(() => {
    fetchPackageItems()
  }, [])

  const handleCourseCheck = (courseId) => {
    if (checked.includes(courseId)) {
      const newChecked = checked.filter(item => item !== courseId)
      setChecked(newChecked)
    } else {
      setChecked([...checked, courseId])
    }
  }

  const handleCoursesDelete = () => {
    if (checked.length === 0) {
      toastrNotification({ type: 'warning', title: window.t('course.you_need_to_select_courses') })
      return
    }
    client.deleteCoursePackageItems(course.id, checked).then(response => {
      fetchPackageItems()
    })
  }

  const fetchPackageItems = () => {
    setLoading(true)
    client.getCoursePackageItems(course.id).then(items => {
      setPackageItems(items)
      setLoading(false)
    })
  }

  const handleSortEnd = ({oldIndex, newIndex}) => {
    const sortedPackageItems = arrayMove(packageItems, oldIndex, newIndex)
    setPackageItems(sortedPackageItems)
    client.sortPackageItems(course.id, sortedPackageItems.map(pi => pi.id))
  }

  return (
    <div className="row">
      <div className="col-md-12">
        <div className="card">
          <div className="card-header">
            <CourseCreatorNav
              course={course}
              currentForm={'packageItems'}
              locale={match.params.locale}
            />
          </div>
          <div className="card-body">
            <div className="row">
              <div className="col-12 offset-md-2 col-md-8">
                <div className="d-flex justify-content-end">
                  <PackageItemsModal course={course} />
                  { packageItems.length > 0 &&
                    <Button variant="white" className="btn btn-sm btn-white mg-l-5" onClick={handleCoursesDelete}>
                      <i className="fas fa-remove icon" />
                      <span className="mg-l-5">
                        { window.t("delete") }
                      </span>
                    </Button>
                  }
                </div>

                { loading && <Loader /> }

                { !loading && packageItems.length > 0 &&
                  <SortablePackageItemsList
                    packageItems={packageItems}
                    checked={checked}
                    onSortEnd={handleSortEnd}
                    onCourseCheck={handleCourseCheck}
                    useDragHandle
                  />
                }

                { !loading && packageItems.length == 0 &&
                  <div className="text-center mg-t-10">
                    { window.t('course.no_available_package_courses') }
                  </div>
                }
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}