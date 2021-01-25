import React from 'react'
import { Link } from 'react-router-dom'
  
const Basic = (props) => {
  return (
      <div className="row">
        <div className="col-12 text-center ">
          Basic
          <br/>
          <Link to="/ru/tutor/courses/curriculum">curriculum</Link>
          <br/>
          <Link to="/ru/tutor/courses/price">price</Link>
        </div>
      </div>
  )
}
 
export default Basic