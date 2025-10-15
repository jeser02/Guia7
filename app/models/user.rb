class User < ApplicationRecord
  validates :name, presence: true,
                   length: { maximum: 15 },
                   format: { with: /\A[a-zA-Z]+\z/, message: "solo letras" }

  validates :email, presence: true,
                    uniqueness: { case_sensitive: true },
                    format: { with: /@/, message: "debe contener @" }

  validates :password, presence: true,
                       length: { is: 8 }
end
