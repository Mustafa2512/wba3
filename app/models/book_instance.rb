class BookInstance < ApplicationRecord
  belongs_to :book
  belongs_to :lended_by, class_name: "User", optional: true
  belongs_to :reserved_by, class_name: "User", optional: true

  validates :shelfmark, presence: true
  validates :purchased_at, presence: true

  validate :lending_user_must_not_be_blocked

  def lending_user_must_not_be_blocked
    if lended_by&.blocked?
      errors.add(:lended_by, "ist gesperrt und darf nicht ausleihen.")
    end
  end
end
