# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)

user = User.new({first_name: 'Jan', family_name: 'Janssen', email: 'jan@janssen.nl', password: '1234'})
user.save(:validate => false)

hh = Household.create({name: 'Janssens', owner: user.id})
HouseholdUser.create({household_id: hh.id, user_id: user.id})

mt = MeasurementType.create({name: 'Stuks', short_name: 'st'})
ingredient_names = ['Ui', 'Knoflook', 'Rundergehakt', 'Tomaat', 'Spaghetti']
5.times { |i| Ingredient.create({name: ingredient_names[i], household_id: hh.id, measurement_type_id: mt.id}) }
