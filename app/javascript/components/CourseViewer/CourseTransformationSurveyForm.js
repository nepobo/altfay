import React from 'react'
import { client } from '../Client'
import { Formik } from 'formik'
import * as Yup from 'yup'
import { toastrNotification } from '../../helpers/Toastr'

class CourseTransformationSurveyForm extends React.Component {
  
  constructor(props) {
    super(props)
    
    this.state = {
      surveyInstance: {
        email: "buzan@example.com", 
        full_name: "Бузанаков Илья Ильгизарович",
        birthdate: "01.10.1989",
        birthtime: "11:20",
        city: "Glazov",
        mother_name: "Лида",
        mother_birthdate: "03.07.1954",
        father_name: "Ильгизар",
        father_birthdate: "03.02.1958"
      }
    }
  }
  
  render() {
    const { lection, course } = this.props,
          surveyInstance = this.state.surveyInstance
    
    const validationSchema = Yup.object().shape({
      email: Yup.string()
      .required(window.t('form.required')),
      full_name: Yup.string()
      .required(window.t('form.required')),
      birthdate: Yup.string()
      .required(window.t('form.required')),
      birthtime: Yup.string()
      .required(window.t('form.required')),
      city: Yup.string()
      .required(window.t('form.required')),
      mother_name: Yup.string()
      .required(window.t('form.required')),
      mother_birthdate: Yup.string()
      .required(window.t('form.required')),
      father_name: Yup.string()
      .required(window.t('form.required')),
      father_birthdate: Yup.string()
      .required(window.t('form.required')),
    })
    
    return (
      <div className="row">
        <div className="col-md-8 offset-md-2">
          <div className="card">
            <div className="card-header">
              <div className="tx-18">Анкета для Осознанной Трансформации</div>
              <div>Данная информация необходима для составления Вашей индивидуальной матрицы</div>
              <div>Все поля обязательны к заполнению</div>
            </div>
            <div className="card-body">
              <Formik
                initialValues={{ email: surveyInstance.email, 
                                 full_name: surveyInstance.full_name,
                                 birthdate: surveyInstance.birthdate,
                                 birthtime: surveyInstance.birthtime,
                                 city: surveyInstance.city,
                                 mother_name: surveyInstance.mother_name,
                                 mother_birthdate: surveyInstance.mother_birthdate,
                                 father_name: surveyInstance.father_name,
                                 father_birthdate: surveyInstance.father_birthdate
                              }}
                validationSchema={validationSchema}
                onSubmit={(values, { setSubmitting }) => {
                  client.createTransformationCourseSurveyInstance(course.id, values)
                  .then((survey_instance) => {
                    if (survey_instance.id) {
                      toastrNotification({ type: 'success', title: window.t('updated') })
                      console.log(survey_instance)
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
                      <div className="form-group col-12">
                        <label>Адрес электронной почты:</label>
                        <input
                          type="email"
                          name="email"
                          className={"form-control " + (errors.email && touched.email ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.email}
                          placeholder="ivanov@example.com"
                        />
                        {errors.email && touched.email && 
                          <div className="invalid-feedback">{errors.email}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Ваше ФИО (как в паспорте):</label>
                        <input
                          type="text"
                          name="full_name"
                          className={"form-control " + (errors.full_name && touched.full_name ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.full_name}
                          placeholder="Кунгуров Егор Дмитриевич"
                        />
                        {errors.full_name && touched.full_name && 
                          <div className="invalid-feedback">{errors.full_name}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Полная дата Вашего рождения: дата/месяц/год:</label>
                        <input
                          type="text"
                          name="birthdate"
                          className={"form-control " + (errors.birthdate && touched.birthdate ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.birthdate}
                          placeholder="30.10.1990"
                        />
                        {errors.birthdate && touched.birthdate && 
                          <div className="invalid-feedback">{errors.birthdate}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>В какое время Вы родились:</label>
                        <input
                          type="text"
                          name="birthtime"
                          className={"form-control " + (errors.birthtime && touched.birthtime ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.birthtime}
                          placeholder="19:30"
                        />
                        {errors.birthtime && touched.birthtime && 
                          <div className="invalid-feedback">{errors.birthtime}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>В каком городе Вы родились?:</label>
                        <input
                          type="text"
                          name="city"
                          className={"form-control " + (errors.city && touched.city ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.city}
                          placeholder="Самарская область, г. Тольятти"
                        />
                        {errors.city && touched.city && 
                          <div className="invalid-feedback">{errors.city}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Имя Вашей Мамы:</label>
                        <input
                          type="text"
                          name="mother_name"
                          className={"form-control " + (errors.mother_name && touched.mother_name ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.mother_name}
                          placeholder="Ирина"
                        />
                        {errors.mother_name && touched.mother_name && 
                          <div className="invalid-feedback">{errors.mother_name}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Дата рождения Вашей мамы:</label>
                        <input
                          type="text"
                          name="mother_birthdate"
                          className={"form-control " + (errors.mother_birthdate && touched.mother_birthdate ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.mother_birthdate}
                          placeholder="06.03.1972"
                        />
                        {errors.mother_birthdate && touched.mother_birthdate && 
                          <div className="invalid-feedback">{errors.mother_birthdate}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Имя Вашего Папы:</label>
                        <input
                          type="text"
                          name="father_name"
                          className={"form-control " + (errors.father_name && touched.father_name ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.father_name}
                          placeholder="Дмитрий"
                        />
                        {errors.father_name && touched.father_name && 
                          <div className="invalid-feedback">{errors.father_name}</div>
                        }
                      </div>
                      <div className="form-group col-12">
                        <label>Дата рождения Вашего папы:</label>
                        <input
                          type="text"
                          name="father_birthdate"
                          className={"form-control " + (errors.father_birthdate && touched.father_birthdate ? 'is-invalid' : '')}
                          onChange={handleChange}
                          onBlur={handleBlur}
                          value={values.father_birthdate}
                          placeholder="06.03.1972"
                        />
                        {errors.father_birthdate && touched.father_birthdate && 
                          <div className="invalid-feedback">{errors.father_birthdate}</div>
                        }
                      </div>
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

export default CourseTransformationSurveyForm