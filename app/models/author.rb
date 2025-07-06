class Author < ApplicationRecord
  has_and_belongs_to_many :books

  def short_name
    "#{given_name.first}. #{family_name}"
  end
end
