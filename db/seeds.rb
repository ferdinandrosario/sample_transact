# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
category =  ["food", "transport", "utilities", "entertainment", "health", "other"]
status = ["settled", "pending"]
(1..10).each do |n|
  AmtTransaction.create( "description": "abcd #{n}", "amount": rand(999), "category":category[n] || "other", "status": status[n]|| "pending" )
  puts "created #{n} trnsaction"
end