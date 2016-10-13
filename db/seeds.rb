# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)

jan = User.new({first_name: 'Jan', family_name: 'Janssen', email: 'jan@janssen.nl', password: '1234'})
jan.save(:validate => false)
janneke = User.new({first_name: 'Janneke', family_name: 'Janssen', email: 'janneke@janssen.nl', password: '1234'})
janneke.save(:validate => false)

hh = Household.create({name: 'Janssens', owner: jan.id})
HouseholdUser.create({household_id: hh.id, user_id: jan.id})

measurement_types = []
measurement_types.push(MeasurementType.create({name: 'Stuks', short_name: 'st'}))
measurement_types.push(MeasurementType.create({name: 'Gram', short_name: 'gr'}))
measurement_types.push(MeasurementType.create({name: 'Kilo', short_name: 'kg'}))
measurement_types.push(MeasurementType.create({name: 'Theelepel', short_name: 'tl'}))
measurement_types.push(MeasurementType.create({name: 'Eetlepel', short_name: 'el'}))

ingredient_names = ['Ui', 'Knoflook', 'Rundergehakt', 'Tomaat', 'Spaghetti']
5.times { |i| Ingredient.create({name: ingredient_names[i], household_id: hh.id}) }

tags = []
tags.push(Tag.create(name: 'Ontbijt', household_id: hh.id))
tags.push(Tag.create(name: 'Lunch', household_id: hh.id))
tags.push(Tag.create(name: 'Diner', household_id: hh.id))
