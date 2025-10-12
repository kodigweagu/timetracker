class Work < ApplicationRecord
  belongs_to :project
  belongs_to :user

  validates :project, presence: true
  validates :user, presence: true
  validate :date_is_in_past
  validates :hours, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 8 }

  scope :fullday, -> { where(hours: 6) }
  #scope :recent, -> { where("datetimeperformed > '#{Time.now - 7.days}'") }

  def self.recentdays(days)
    where("datetimeperformed > ?", Time.now - days.days)
  end

  def date_is_in_past
    if datetimeperformed.present? && datetimeperformed > Time.now
      errors.add(:datetimeperformed, "can't be in the future")
    end
    if !datetimeperformed.present?
      errors.add(:datetimeperformed, "must be present")
    end
  end
end
