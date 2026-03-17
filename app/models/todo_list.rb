class TodoList < ApplicationRecord
  normalizes :title, with: ->(value) { value.to_s.strip }

  has_many :tasks, dependent: :destroy

  validates :title, presence: true, length: { minimum: 3 }, uniqueness: true

  def incomplete_tasks_count
    association(:tasks).loaded? ? tasks.count(&:incomplete?) : tasks.incomplete.count
  end

  def completed_tasks_count
    association(:tasks).loaded? ? tasks.count(&:completed?) : tasks.complete.count
  end

  def overdue_tasks_count
    association(:tasks).loaded? ? tasks.count(&:overdue?) : tasks.overdue.count
  end
end
