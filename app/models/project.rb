class Project < ApplicationRecord
  validates :name, presence: { message: "Did you forget to enter a name?" }
end
