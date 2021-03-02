import React, { useState } from 'react'
import { Tabs, Tab } from 'react-bootstrap'
import CourseSection from './CourseSection'

const CourseTabs = (props) => {
  const activeTab = window.innerWidth <= 575 ? 'modules' : 'description'  
  const [key, setKey] = useState(activeTab),
        { course, currentLection, locale } = props

  return (
    <Tabs
      id="courseTabs"
      activeKey={key}
      onSelect={(k) => setKey(k)}
    >
      { window.innerWidth <= 575 && 
        <Tab eventKey="modules" title="Modules">
          <div className="lections-section">
            { course.sections.map(section => (
              <CourseSection 
                section={section} 
                course={course} 
                locale={locale} 
                currentLection={currentLection}
                isOpened={section.lections.find(l => l.id == currentLection.id)}
                key={'courseSection' + section.id} 
              />
            ))}
          </div>
        </Tab>
      }
      <Tab eventKey="description" title="Description">
        <div className="pd-15">
          <div dangerouslySetInnerHTML={{ __html: course.description }}></div>
        </div>
      </Tab>
      <Tab eventKey="author" title="About Author">
        About Author
      </Tab>
    </Tabs>
  )
}

export default CourseTabs