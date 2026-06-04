class User < ApplicationRecord
  # has_secure_password # Rails helper which uses bcrypt gem(engine) to hash and store digested password in DB
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts

  enum role: { customer: 0, staff: 1, admin: 2 }
end
