# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/multichain_memo_address_validator"

class ValidatorTest < Minitest::Test
  def test_valid_addresses
    assert MultichainMemoAddressValidator.valid_address?("eth", "0xdAC17F958D2ee523a2206206994597C13D831ec7")
    assert MultichainMemoAddressValidator.valid_address?("btc", "bc1qar0srrr7xfkvy5l643lydnw9re59gtzzwf5mdq")
    assert MultichainMemoAddressValidator.valid_address?("sol", "7vfCXTUXx5WJV5JADk17DUJ4ksgau7utNKj4b963voxs")

    res = MultichainMemoAddressValidator.inspect_address("xrp", "rEb8TK3gBgk5auZkwc6sHnwrGVJH8DuaLh")
    assert res[:valid]
    assert res[:memo_sensitive]
  end

  def test_invalid_addresses
    refute MultichainMemoAddressValidator.valid_address?("eth", "0x0000000000000000000000000000000000000000")
    refute MultichainMemoAddressValidator.valid_address?("btc", "invalid")
    refute MultichainMemoAddressValidator.valid_address?("unknown", "abc")
  end
end
