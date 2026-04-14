class Quote < ApplicationRecord
  validates :name, presence: true

  scope :ordered, ->  { order(created_at: :desc) }

  after_create_commit -> { broadcast_prepend_to "quotes" }
  after_update_commit -> { broadcast_replace_to "quotes" }
  after_destroy_commit -> { broadcast_remove_to "quotes" }
  # Those three callbacks are equivalent to the following single line:
  # SYNTACTIC SUGAR
  # broadcasts_to ->(quote) { "quotes" }, inserts_by: :prepend
end
