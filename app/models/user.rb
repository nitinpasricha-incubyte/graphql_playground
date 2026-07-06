class User < ApplicationRecord
    include Elasticsearch::Model
    include Elasticsearch::Model::Callbacks

    validates :first_name, :last_name, :email, presence: true
    validates :email, uniqueness: true

    def as_indexed_json(_options = {})
    {
      first_name: first_name,
      last_name: last_name
    }
  end
end
