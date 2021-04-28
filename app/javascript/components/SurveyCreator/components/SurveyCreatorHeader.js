import React from 'react'
import { Link } from 'react-router-dom'
import Swal from 'sweetalert2'
import SurveyName from './SurveyName'
import { client } from '../../Client'
import { toastrNotification } from '../../../helpers/Toastr'

const showDeleteSurveyConfirmation = (event, survey, locale) => {
  event.preventDefault()
  Swal.fire({
    title: window.t('survey.delete_confirm'),
    text: survey.name,
    icon: 'warning',
    showCancelButton: true,
    confirmButtonText: window.t('_yes'),
    cancelButtonText: window.t('_no')
  }).then((result) => {
    if (result.value) {
      //client.deleteCourse(course.id)
      //.then((result) => {
      //  if ( result.success ) {
      //    window.location = Routes.tutor_courses_path(locale)
      //  } else {
      //    toastrNotification({ type: 'error', title:  window.t('course.unable_to_delete') })
      //  }
      //})
    }
  })
}
  
const SurveyCreatorHeader = (props) => {
  const { survey, locale, pathname, updateSurveyName } = props
    
  return (
    <div>
      <div className="d-md-flex d-block align-items-center justify-content-between mg-b-10">
        <div>
          <nav aria-label="breadcrumb">
            <ol className="breadcrumb breadcrumb-style1 pt-0 mg-b-10">
              <li className="breadcrumb-item"><a href={ Routes.tutor_surveys_path(locale) }>{ window.t('survey.surveys') }</a></li>
              <li className="breadcrumb-item active" aria-current="page">{ survey.name }</li>
            </ol>
          </nav>
          <div className="d-flex">
            <SurveyName survey={survey} updateSurveyName={updateSurveyName} />
          </div>
        </div>
        <div className="d-flex mg-t-10 mg-md-t-0">
          { survey &&   
            <a className="btn btn-sm btn-white d-flex align-items-center mg-l-5" href="#" onClick={(event) => showDeleteSurveyConfirmation(event, survey, locale)} >
              <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" strokeWidth="2" fill="none" strokeLinecap="round" strokeLinejoin="round" className="css-i6dzq1"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
              &#160;{ window.t('survey.delete') }
            </a>
          }  
        </div>      
      </div>
      <div className="row">
        <div className="col-md-12 mg-b-40">
          <ul className="nav nav-line nav-line-profile d-flex justify-content-center">
            <li className="nav-item">
              <Link className={ pathname.includes('/report') ? 'nav-link' : 'nav-link active' } to={ Routes.tutor_survey_path(survey.id, { locale: locale }) }>
                { window.t('survey.editor') }
              </Link>
            </li>
            <li className="nav-item">
              <Link className={ pathname.includes('/report') ? 'nav-link active' : 'nav-link' } aria-current="page" to={ Routes.tutor_survey_report_path(survey.id, { locale: locale }) } >
                { window.t('survey.report') }
              </Link>       
            </li>
          </ul>
        </div>
      </div>
    </div>
  )
}

export default SurveyCreatorHeader