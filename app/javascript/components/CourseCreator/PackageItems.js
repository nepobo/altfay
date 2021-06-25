import React, { useState, useEffect } from 'react'
import { client } from '../Client'
import CourseCreatorNav from './CourseCreatorNav'
import { Button } from 'react-bootstrap'
import { toastrNotification } from '../../helpers/Toastr'
import Loader from '../../helpers/Loader'
import PackageItemsModal from './PackageItemsModal'

export default function PackageItems({course, history, location, match, onUpdateCourse}) {
  const [loading, setLoading] = useState(false)
  const [courses, setCourses] = useState([])
  const [checked, setChecked] = useState([])

  useEffect(() => {
    fetchCourses()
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
      fetchCourses()
    })
  }

  const fetchCourses = () => {
    setLoading(true)
    client.getCoursePackageItems(course.id).then(courses => {
      setCourses(courses)
      setLoading(false)
    })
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
                  <Button variant="white" className="btn btn-sm btn-white mg-l-5" onClick={handleCoursesDelete}>
                    <i className="fas fa-remove icon" />
                    <span className="mg-l-5">
                      { window.t("delete") }
                    </span>
                  </Button>
                </div>

                { loading && <Loader /> }

                { !loading && courses.length > 0 &&
                  <div className="row mg-t-20">
                    { courses.map(course => (
                      <div className={"col-lg-4 col-md-6 col-sm-6 course-package-item " + (checked.includes(course.id) ? "checked" : "")}  key={course.id}>
                        <div className="card card-event mg-b-20" onClick={() => handleCourseCheck(course.id)} style={{cursor: 'pointer'}}>
                          <img src={course.image_url} className="card-img-top" />
                          <div className="card-body tx-13">
                            <h5 className="text-truncate">
                              { course.title }
                            </h5>
                            <p className="mg-b-0 tx-12 tx-color-03 text-truncate">{ course.category.name }</p>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>
                }

                { !loading && courses.length == 0 &&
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