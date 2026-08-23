# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Flight.destroy_all
Airport.destroy_all

dmm = Airport.create!(code: "DMM")
del = Airport.create!(code: "DEL")
ruh = Airport.create!(code: "RUH")
dxb = Airport.create!(code: "DXB")

Flight.create!(departure_airport: dmm, arrival_airport: del, start_datetime: DateTime.new(2026, 9, 2, 8, 30), duration: 240)
Flight.create!(departure_airport: dmm, arrival_airport: dxb, start_datetime: DateTime.new(2026, 9, 2, 14, 00), duration: 90)
Flight.create!(departure_airport: dmm, arrival_airport: ruh, start_datetime: DateTime.new(2026, 9, 3, 10, 15), duration: 65)

Flight.create!(departure_airport: del, arrival_airport: dmm, start_datetime: DateTime.new(2026, 9, 5, 11, 45), duration: 250)
Flight.create!(departure_airport: ruh, arrival_airport: dxb, start_datetime: DateTime.new(2026, 9, 5, 18, 45), duration: 110)

Flight.create!(departure_airport: dxb, arrival_airport: dmm, start_datetime: DateTime.new(2026, 9, 10, 9, 00), duration: 85)
Flight.create!(departure_airport: del, arrival_airport: ruh, start_datetime: DateTime.new(2026, 9, 10, 22, 30), duration: 210)

puts "Seeded #{Airport.count} airports and #{Flight.count} flights!"
