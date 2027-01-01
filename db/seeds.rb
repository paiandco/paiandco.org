members = [
  {
    name: "Ayush Pai",
    bio: "Add something about Ayush here.",
    website: "https://ayushpai.com",
    github: "https://github.com/ayushkpai"
  },
  {
    name: "Gautam Pai",
    bio: "Add something about Gautam here.",
    github: "https://github.com/gautamkpai"
  },
  {
    name: "Navya Pai",
    bio: "Add something about Navya here."
  }
]

members.each do |attrs|
  member = Member.find_or_initialize_by(slug: attrs[:name].parameterize)
  member.assign_attributes(attrs)
  member.save!
end

Project.find_or_create_by!(name: "Auri") do |project|
  project.label = "AI Agent"
  project.description = "Our AI Agent."
  project.url = "https://github.com/paiandco/auri"
  project.featured = true
end

puts "Seeded #{Member.count} members and #{Project.count} projects."
