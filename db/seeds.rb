# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
Faker::Config.locale = :en

Occupation.create(title: 'Психология')
Occupation.create(title: 'Парапсихология')

Course::Category.create(name: 'Психология')

tutor = User.create(
  first_name: Faker::Name.first_name,
  last_name: Faker::Name.last_name,
  email: Faker::Internet.email,
  phone: '+74015224023',
  password: 'password',
  password_confirmation: 'password',
  accepted_terms: true,
  email_verified: true,
  phone_verified: true,
  time_zone: "Samara"
)

tutor.assign_tutor_role

pupil1 = User.create(
  first_name: Faker::Name.first_name,
  last_name: Faker::Name.last_name,
  email: Faker::Internet.email,
  phone: '+74018230199',
  password: 'password',
  password_confirmation: 'password',
  accepted_terms: true,
  email_verified: true,
  phone_verified: true,
  time_zone: "Samara"
)

pupil1.add_role(:pupil)

pupil2 = User.create(
  first_name: Faker::Name.first_name,
  last_name: Faker::Name.last_name,
  email: Faker::Internet.email,
  phone: '+74019256139',
  password: 'password',
  password_confirmation: 'password',
  accepted_terms: true,
  email_verified: true,
  phone_verified: true,
  time_zone: "Samara"
)

pupil2.add_role(:pupil)

tutor.add_subscriber(pupil1)
tutor.add_subscriber(pupil2)

group = tutor.groups.create(name: 'First group')

group.add_members([pupil1.id, pupil2.id])

