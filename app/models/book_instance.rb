class BookInstance < ApplicationRecord
  belongs_to :book
  belongs_to :lended_by,   class_name: "User", optional: true
  belongs_to :reserved_by, class_name: "User", optional: true

  validates :shelfmark,   presence: true
  validates :purchased_at, presence: true

  validate :lender_not_blocked

  def self.custom_select(filter, user)
    scope = all.includes(:book, :lended_by, :reserved_by)
    case filter
    when "ausleihbare"
      scope.where(lended_by_id: nil).where.not(reserved_by_id: nil)
    when "vorgemerkte"
      scope.where(reserved_by_id: nil)
    when "ausgeliehene"
      scope.where.not(lended_by_id: nil)
    when "ueberfaellige"
      scope.where("due_at < ?", Date.today)
    else
      user.is_admin? ? scope : scope.where(lended_by_id: user.id)
    end
  end

  private

  def lender_not_blocked
    if lended_by&.blocked?
      errors.add(:lended_by, "ist gesperrt")
    end
  end
end
