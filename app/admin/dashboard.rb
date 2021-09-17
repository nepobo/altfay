ActiveAdmin.register_page "Dashboard" do
  menu priority: 1, label: proc { I18n.t("active_admin.dashboard") }

  content title: proc { I18n.t("active_admin.dashboard") } do

    #columns do
    #   column do
    #     panel "3 recently started meetings" do
    #       ul do
    #         Meeting.started.map do |meeting|
    #           li [meeting.name, meeting.owner&.full_name, meeting.last_session].join(", ")
    #         end
    #       end
    #     end
    #   end
    #end

  end # content
end
