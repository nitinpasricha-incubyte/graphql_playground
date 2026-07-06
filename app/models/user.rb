class User < ApplicationRecord
    include Elasticsearch::Model
    include Elasticsearch::Model::Callbacks
    
    validates :first_name, :last_name, :email, presence: true
    validates :email, uniqueness: true
end
