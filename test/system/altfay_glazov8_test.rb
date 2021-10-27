require "application_system_test_case"

class AltfayGlazov8Test < ApplicationSystemTestCase
  test "test app for tutor" do
    visit "http://glazov8.altfay.local:3000/ru/schools/login"
    fill_in "Логин", with: "teacher614"
    fill_in "Пароль", with: "password"
    click_on "Войти"
    assert_text "Расписание уроков"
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
    visit "http://glazov8.altfay.local:3000/ru/schools/login"
    fill_in "Логин", with: "pupil6456"
    fill_in "Пароль", with: "password"
    click_on "Войти"
    assert_text "Расписание"
    visit "http://glazov8.altfay.local:3000/ru/recordings"
    assert_text "Записи"
    visit "http://glazov8.altfay.local:3000/ru/pupil/homeworks"
    assert_text "Задания"
    visit "http://glazov8.altfay.local:3000/ru/conversations?sidebar=true"
    assert_text "Гимназия №8"
  end
end

