# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# ["chinese", "italian", "japanese", "french", "belgian"].

puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
Restaurant.create!(
  name: "Aioli",
  address: "2 quai maximin licciardi",
  phone_number: "0678765434",
  category: "french"
)

Restaurant.create!(
  name: "Gobi",
  address: "12 rue de l'impasse",
  phone_number: "0765436487",
  category: "italian"
)

Restaurant.create!(
  name: "RamenChinese",
  address: "98 rue des bois",
  phone_number: "0876545465",
  category: "chinese"
)

Restaurant.create!(
  name: "SushiFood",
  address: "23 rue des marrons",
  phone_number: "0765548798",
  category: "japanese"
)

Restaurant.create!(
  name: "BelgianFries",
  address: "87 rue du luxembourg",
  phone_number: "0687766554",
  category: "belgian"
)

puts "Finished! Created #{Restaurant.count} restaurants."
