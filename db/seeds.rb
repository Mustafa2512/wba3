admin = User.create!(email: "admin@example.com", password: "123456", is_admin: true)
normal = User.create!(email: "user@example.com", password: "123456")
blocked = User.create!(email: "gesperrt@example.com", password: "123456", blocked: true, remarks: "Keine Rückgabe")

author = Author.create!(given_name: "Max", family_name: "Mustermann", affiliation: "FH")
book = Book.create!(title: "Ruby 101", publisher: "TechPress", pub_year: 2024, edition: 1, isbn: "1234567890")
book.authors << author

BookInstance.create!(
  book: book,
  shelfmark: "A-101",
  purchased_at: Date.today,
  lended_by: normal,
  checkout_at: Date.today - 5,
  due_at: Date.today + 10
)
