import React from 'react'
import { Link } from 'react-router-dom'
  
const Price = (props) => {
  return (
      <div className="row">
        <div className="col-12 text-center ">
          Price
          <br/>
          <Link to="/ru/tutor/courses/curriculum">curriculum</Link>
          <br/>
          <Link to="/ru/tutor/courses">basic</Link>
        </div>
      </div>
  )
}
 
export default Price