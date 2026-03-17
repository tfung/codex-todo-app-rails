class Task < ApplicationRecord
  normalizes :title, with: ->(value) { value.to_s.strip }

  belongs_to :todo_list

  enum :priority, { low: 0, medium: 1, high: 2 }, default: :medium, validate: true

  scope :incomplete, -> { where(completed: false) }
  scope :complete, -> { where(completed: true) }
  scope :overdue, -> { incomplete.where("due_date < ?", Date.current) }
  scope :active_for_display, lambda {
    incomplete.order(
      Arel.sql("CASE WHEN due_date IS NULL THEN 1 ELSE 0 END"),
      due_date: :asc,
      created_at: :asc
    )
  }
  scope :completed_for_display, -> { complete.order(updated_at: :desc, created_at: :asc) }

  validates :title, presence: true, length: { minimum: 2 }

  def incomplete?
    !completed?
  end

  def overdue?
    due_date.present? && due_date < Date.current && !completed?
  end
end
