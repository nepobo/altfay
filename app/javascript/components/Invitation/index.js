import React from 'react'
import ReactDOM from 'react-dom'
import InvitationModal from './InvitationModal'

document.addEventListener('turbo:load', () => {
  const invitationContainer = document.getElementById('invitationModal')
  
  if (invitationContainer) {
    const groupId = invitationContainer.dataset.group
    const companyId = invitationContainer.dataset.company
    const companyGroupId = invitationContainer.dataset.companyGroupId
    const userRole = invitationContainer.dataset.role
    
    ReactDOM.render(
      <InvitationModal 
        groupId={groupId}  
        companyId={companyId}
        companyGroupId={companyGroupId}
        userRole={userRole}
      />,
      invitationContainer,
    )
  }
    
})