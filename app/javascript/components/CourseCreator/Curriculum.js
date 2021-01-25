import React from 'react'
import { Link } from 'react-router-dom'
  
const Curriculum = (props) => {
  return (
      <div className="row">
        <div className="col-12 text-center ">
          Curriculum
          <br/>
          <Link to="/ru/tutor/courses">basic</Link>
          <br/>
          <Link to="/ru/tutor/courses/price">price</Link>
        </div>
      </div>
  )
}
 
export default Curriculum