# frozen_string_literal: true

module Whose::Authenticatable
  extend ActiveSupport::Concern
  include Whose::Account

  included do
    has_secure_password
    validates :password, length: { minimum: 8 }, allow_nil: true
  end
end
