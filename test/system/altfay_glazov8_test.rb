require "application_system_test_case"

class AltfayGlazov8Test < ApplicationSystemTestCase
  test "test app for tutor" do
    login("teacher614" ,"password")
    create_lesson("ТестУрокРазовый " , Time.now)
    create_lesson_recurring("ТестУрокЕжедневно" , Time.now)
    visit "http://glazov8.altfay.local:3000/ru/conversations?sidebar=true"
    assert_text "Гимназия №8"
    visit "http://glazov8.altfay.local:3000/ru/tutor/homework_groups"
    assert_text "Задания"
    visit "http://glazov8.altfay.local:3000/ru/meetings"
    assert_text "Расписание уроков"
    visit "http://glazov8.altfay.local:3000/ru/recordings"
    assert_text "Записи"
    visit "http://glazov8.altfay.local:3000/ru/tutor/files"
    assert_text "Файлы"
    visit "http://glazov8.altfay.local:3000/ru/tutor/homework_groups"
    assert_text "Задания"
    visit "http://glazov8.altfay.local:3000/ru/tutor/contacts"
    assert_text "Пользователи"
    visit "http://glazov8.altfay.local:3000/ru/tutor/groups"
    assert_text "Группы"
    visit "http://glazov8.altfay.local:3000/ru/companies/6/users"
    assert_text "Пользователи"
    visit "http://glazov8.altfay.local:3000/ru/companies/6/groups"
    assert_text "Группы"
    visit "http://glazov8.altfay.local:3000/ru/companies/6/subjects"
    assert_text "Предметы"
    visit "http://glazov8.altfay.local:3000/ru/companies/6/meetings"
    assert_text "Уроки"
    visit "http://glazov8.altfay.local:3000/ru/companies/6/reports"
    assert_text "Отчет о проведенных занятиях"

  end

  test "test app for pupil" do
    login("pupil6456","password")
    visit "http://glazov8.altfay.local:3000/ru/recordings"
    assert_text "Записи"
    visit "http://glazov8.altfay.local:3000/ru/pupil/homeworks"
    assert_text "Задания"
    visit "http://glazov8.altfay.local:3000/ru/conversations?sidebar=true"
    assert_text "Гимназия №8"
  end

  def login(login , password)
    visit "http://glazov8.altfay.local:3000/ru/schools/login"
    fill_in "Логин", with: login
    fill_in "Пароль", with: password
    click_on "Войти"
    assert_text "Расписание уроков"
  end

  def create_lesson(name , date)
    visit "http://glazov8.altfay.local:3000/ru/meetings/new"
    assert_text "Название"
    fill_in "Название", with: name
    find(:xpath, "//*[@id='meeting_start_time_3i']/option[#{date.day}]").click
    find(:xpath, "//*[@id='meeting_group_ids_']/option[1]").click
    click_on "Создать"
    assert_text "Расписание уроков"
  end

  def create_lesson_recurring(name , date)
    visit "http://glazov8.altfay.local:3000/ru/meetings/new"
    assert_text "Название"
    fill_in "Название", with: name
    find(:xpath, "//*[@id='meeting_start_time_3i']/option[#{date.day}]").click
    find(:xpath, "//*[@id='meeting_group_ids_']/option[1]").click
    find(:xpath, "//*[@id='meeting_recurring']/option[2]").click
    click_on "OK"
    # find(:xpath, "//*[@id='meeting_end_date_3i']/option[#{date.day+2.day}]").click
    click_on "Создать"
    sleep(1)
    assert_text "Расписание уроков"
  end
end

