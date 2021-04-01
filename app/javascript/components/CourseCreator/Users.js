import React from 'react'
import { client } from '../Client'
import Loader from '../../helpers/Loader'
import DataTable from 'react-data-table-component'

const columns = [
  {
    name: window.t('course.license.user_name'),
    selector: 'user_name',
    sortable: true,
  },
  {
    name: window.t('course.license.order_date'),
    selector: 'order_date',
    sortable: true
  },
  {
    name: window.t('course.license.group'),
    selector: 'group_name',
    sortable: true
  },
  {
    name: window.t('course.license.expire_date'),
    selector: 'expire_date',
    sortable: true
  },
  {
    name: window.t('course.license.start_date'),
    selector: 'start_date',
    sortable: true
  },
  {
    name: window.t('course.license.progress'),
    selector: 'progress',
    sortable: true
  },
]

class Users extends React.Component {
  
  state = {
    licenses: [],
    isFetching: false,
    perPage: 10,
  }
  
  componentDidMount() {
    const course = this.props.course
    this.setState({ isFetching: true })
    client.getCourseLicenses(course.id).then((licenses) => {
      this.setState({ licenses: licenses, isFetching: false })  
    })
  }
  
  render() {   
    const course = this.props.course,
          { locale } = this.props.match.params,
          { licenses, isFetching } = this.state
    
    
    return (
      <div className="row">
        <div className="col-12">
          { isFetching && <Loader /> }
          { !isFetching && licenses.length === 0 &&
            <div className="text-center">
              { window.t('course.no_users') }
            </div>
          }
          { !isFetching && licenses.length > 0 &&
            <DataTable
              columns={columns}
              data={licenses}
              responsive={true}
              pagination
              paginationTotalRows={licenses.length}
            />
          }
        </div>  
      </div>
    )
  }
}

export default Users