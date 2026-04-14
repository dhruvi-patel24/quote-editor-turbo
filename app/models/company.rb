# app/models/company.rb

class Company < ApplicationRecord
  validates :name, presence: true
end
