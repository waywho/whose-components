# frozen_string_literal: true

require "test_helper"

class Whose::AccountTest < ActiveSupport::TestCase
  class PasswordlessUser < ApplicationRecord
    self.table_name = "users"
    include Whose::Account
  end

  test "is valid without a password" do
    assert PasswordlessUser.new(first_name: "Ann", email: "ann@example.com").valid?
  end

  test "has no password attribute" do
    assert_not PasswordlessUser.new.respond_to?(:password=)
  end

  test "normalizes the email address and requires a unique one" do
    create(:user, email: "ann@example.com")

    user = PasswordlessUser.new(first_name: "Ann", email: " ANN@Example.com ")

    assert_equal "ann@example.com", user.email
    assert_not user.valid?
  end
end
