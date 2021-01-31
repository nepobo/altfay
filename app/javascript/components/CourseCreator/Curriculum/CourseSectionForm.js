import React from 'react'
import { client } from '../../Client'
import { Formik } from 'formik'
import * as Yup from 'yup'

class CourseSectionForm extends React.Component {
  
  constructor(props) {
    super(props)

  }
  
  render() {
    
    const validationSchema = Yup.object().shape({
      title: Yup.string()
      .min(10, 'Too Short!')
      .max(60, 'Too Long!')
      .required('Required'),
      description: Yup.string()
      .max(200, 'Too Long!')
    })
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card text-dark bg-light">
              <div className="card-header">
                New Section
              </div>
              <div className="card-body">
                <Formik
                  initialValues={{ title: '', 
                                   description: ''
                                }}
                  validationSchema={validationSchema}
                  onSubmit={(values, { setSubmitting }) => {
                    let data = values
                    console.log(data)
                    setSubmitting(false)
                    return
                    client.updateCourse(course.id, values)
                    .then((section) => {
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
                      <div className="form-group">
                        <label>Title</label>
                        <input
                          type="text"
                          name="title"
                          className={"form-control " + (errors.title && touched.title ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.title}
                        />
                        {errors.title && touched.title && 
                          <div className="invalid-feedback">{errors.title}</div>
                        }
                      </div>
                      <div className="form-group">
                        <label>Description</label>
                        <input
                          type="text"
                          name="description"
                          className={"form-control " + (errors.description && touched.description ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.description}
                        />
                        {errors.description && touched.description && 
                          <div className="invalid-feedback">{errors.description}</div>
                        }
                      </div>
                      <div className="row">
                        <div className="col-12 text-right">
                          <a href="#" className="btn btn-link">Cancel</a>
                          <button type="submit" className="btn btn-primary" disabled={isSubmitting || !isValid}>
                            Submit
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
 
export default CourseSectionForm