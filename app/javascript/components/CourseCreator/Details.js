import React from 'react'
import { client } from '../Client'
import { Formik } from 'formik'
import * as Yup from 'yup'
import CourseCreatorNav from './CourseCreatorNav'
import { toastrNotification } from '../../helpers/Toastr'
import { Editor } from '@tinymce/tinymce-react'
import ImageCropper from './ImageCropper'
  
class Details extends React.Component {
  
  constructor(props) {
    super(props)
    
    this.state = {
      descriptionEditorContent: props.course.description,
      imageSrc: null
    }
  }
  
  handleEditorChange = (content, editor)  => {
    this.setState({ descriptionEditorContent: content });
  }
  
  updateImageSrc = (src) => {
    this.setState({ imageSrc: src })
  }
    
  render() {
    const { locale, courseId } = this.props.match.params,
          { course, categories } = this.props,
          { descriptionEditorContent, imageSrc }  = this.state
    
    const validationSchema = Yup.object().shape({
      title: Yup.string()
      .min(10, 'Too Short!')
      .max(60, 'Too Long!')
      .required('Required'),
      sub_title: Yup.string()
      .max(120, 'Too Long!')
    })
    
    return (
        <div className="row">
          <div className="col-md-12">
            <div className="card">
              <div className="card-header">
                <CourseCreatorNav 
                  courseId={courseId} 
                  currentForm={'details'}
                  locale={locale}
                />
              </div>
              <div className="card-body">
                <Formik
                  initialValues={{ title: course.title, 
                                   sub_title: course.sub_title || "",
                                   course_category_id: course.category.id,
                                   description: descriptionEditorContent
                                }}
                  validationSchema={validationSchema}
                  onSubmit={(values, { setSubmitting }) => {
                    let data = values
                    data['description'] = this.state.descriptionEditorContent
                    if (imageSrc) { data['image'] = imageSrc }
                    client.updateCourse(course.id, values)
                    .then((course) => {
                      if (course.id) {
                        toastrNotification({success: true, title: 'Updated'})
                        this.props.onUpdateCourse(course)
                      } else {
                        //const errors = course
                        toastrNotification({success: false, title: 'Not Updated'})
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
                        <div className="form-group col-md-6">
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
                        <div className="form-group col-md-6">
                          <label>Category</label>
                          <select
                            onChange={handleChange} 
                            className="form-control"
                            value={values.course_category_id}
                            onBlur={handleBlur}
                            name="course_category_id"
                          >
                           { categories.map(category => 
                             <option 
                               key={category.id} 
                               value={category.id}
                             >
                               {category.name}
                             </option>
                           )}  
                          </select>
                        </div>
                      </div>
                      <div className="form-group">
                        <label>Subtitle</label>
                        <input
                          type="text"
                          name="sub_title"
                          className={"form-control " + (errors.title && touched.title ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.sub_title}
                        />
                        {errors.sub_title && touched.sub_title && 
                          <div className="invalid-feedback">{errors.sub_title}</div>
                        }
                      </div>
                      <div className="form-group">
                        <label>Description</label>
                        <Editor
                          value={values.description}
                          apiKey="twiz0k7q1xl3d1v8ftfoe9dxtpdfxe9dq1figqsnb819zfgg"
                          init={{
                            height: 200,
                            menubar: false
                          }}
                          onEditorChange={this.handleEditorChange}
                        />
                      </div>
                      <div className="form-group">
                        <label>Image</label>
                        <div className="row">
                          <div className="col-sm-6">
                            <figure className="pos-relative mg-b-0 wd-lg-50p">
                              <img src={imageSrc || "https://via.placeholder.com/640x426"} className="img-fit-cover" alt="Responsive image" />
                            </figure>
                          </div>
                          <div className="col-sm-6">
                            Description text
                            <ImageCropper onUpdateImage={this.updateImageSrc} />
                          </div>
                        </div>
                      </div>
                      <div className="row">
                        <div className="col-12 text-right">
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
 
export default Details