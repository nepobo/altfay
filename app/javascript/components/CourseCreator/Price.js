import React from 'react'
import CourseCreatorNav from './CourseCreatorNav'
import { Formik } from 'formik'
import * as Yup from 'yup'
import { toastrNotification } from '../../helpers/Toastr'
  
class Price extends React.Component {
  
  render() {
    const { locale, courseId } = this.props.match.params,
          course = this.props.course
    
    const validationSchema = Yup.object().shape({
      price: Yup.string()
      .max(60, window.t('form.too_long'))
      .required(window.t('form.required')),
      discount_price: Yup.string()
      .max(120, window.t('form.too_long'))
    })
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card">
              <div className="card-header">
                <CourseCreatorNav 
                  courseId={courseId} 
                  currentForm={'price'}
                  locale={locale}
                />
              </div>
              <div className="card-body">
                <Formik
                  initialValues={{ price: '', discount_price: '' }}
                  validationSchema={validationSchema}
                  onSubmit={(values, { setSubmitting }) => {
                    let data = values
                    console.log(data)
                    return
                    client.updateCourse(course.id, values)
                    .then((course) => {
                      if (course.id) {
                        toastrNotification({ type: 'success', title: window.t('updated') })
                        this.props.onUpdateCourse(course)
                      } else {
                        toastrNotification({ type: 'error', title:  window.t('not_updated') })
                      }
                      setSubmitting(false)
                    })
                  }}
                >
                  {({
                    values,
                    errors,
                    touched,
                    handleChange,
                    handleBlur,
                    handleSubmit,
                    isValid,
                    isSubmitting,
                  }) => (
                    <form onSubmit={handleSubmit}>
                      <div className="form-row">
                        <div className="form-group col-md-12">
                          <label>{ window.t('course.title') }</label>
                          <input
                            type="text"
                            name="price"
                            className={"form-control " + (errors.price && touched.price ? 'is-invalid' : '')}
                            onChange={handleChange}
                            onBlur={handleBlur}
                            value={values.price}
                            placeholder={ window.t('course.title_placeholder') }
                          />
                          {errors.price && touched.price && 
                            <div className="invalid-feedback">{errors.price}</div>
                          }
                        </div>
                      </div>
                      
                      <div className="form-group">
                        <label>{ window.t('course.subtitle') }</label>
                        <input
                          type="text"
                          name="discount_price"
                          className={"form-control " + (errors.discount_price && touched.discount_price ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.discount_price}
                          placeholder={ window.t('course.subtitle_placeholder') }
                        />
                        {errors.sub_title && touched.sub_title && 
                          <div className="invalid-feedback">{errors.sub_title}</div>
                        }
                      </div>

                      <div className="row">
                        <div className="col-12 text-right">
                          <button type="submit" className="btn btn-primary bnt-lg" disabled={isSubmitting || !isValid}>
                            { window.t('save') }
                          </button>
                        </div>
                      </div>  
                    </form>
                  )}
                </Formik>
              </div>
            </div>
          </div>
        </div>
    )
  }
}
 
export default Price