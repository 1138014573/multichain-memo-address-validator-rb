# frozen_string_literal: true

# Deterministic offline validator for multi-chain cryptocurrency addresses
# and destination memo/tag requirements.
#
# Live web tool: https://allswap.io/tools/address-validator
module MultichainMemoAddressValidator
  VERSION = "0.1.0"

  ChainSpec = Struct.new(:family, :pattern, :memo_sensitive, keyword_init: true)

  SPECS = {
    "btc" => ChainSpec.new(family: "btc", pattern: /\A(bc1[a-z0-9]{25,87}|[13][a-km-zA-HJ-NP-Z1-9]{25,34})\z/, memo_sensitive: false),
    "bitcoin" => ChainSpec.new(family: "btc", pattern: /\A(bc1[a-z0-9]{25,87}|[13][a-km-zA-HJ-NP-Z1-9]{25,34})\z/, memo_sensitive: false),
    "eth" => ChainSpec.new(family: "evm", pattern: /\A0x[0-9a-fA-F]{40}\z/, memo_sensitive: false),
    "ethereum" => ChainSpec.new(family: "evm", pattern: /\A0x[0-9a-fA-F]{40}\z/, memo_sensitive: false),
    "evm" => ChainSpec.new(family: "evm", pattern: /\A0x[0-9a-fA-F]{40}\z/, memo_sensitive: false),
    "sol" => ChainSpec.new(family: "sol", pattern: /\A[1-9A-HJ-NP-Za-km-z]{32,44}\z/, memo_sensitive: false),
    "solana" => ChainSpec.new(family: "sol", pattern: /\A[1-9A-HJ-NP-Za-km-z]{32,44}\z/, memo_sensitive: false),
    "tron" => ChainSpec.new(family: "tron", pattern: /\AT[1-9A-HJ-NP-Za-km-z]{33}\z/, memo_sensitive: false),
    "trx" => ChainSpec.new(family: "tron", pattern: /\AT[1-9A-HJ-NP-Za-km-z]{33}\z/, memo_sensitive: false),
    "ton" => ChainSpec.new(family: "ton", pattern: /\A(EQ|UQ)[A-Za-z0-9_-]{46}\z/, memo_sensitive: true),
    "xrp" => ChainSpec.new(family: "xrp", pattern: /\Ar[1-9A-HJ-NP-Za-km-z]{24,34}\z/, memo_sensitive: true),
    "cosmos" => ChainSpec.new(family: "cosmos", pattern: /\Acosmos1[a-z0-9]{38}\z/, memo_sensitive: true),
    "atom" => ChainSpec.new(family: "cosmos", pattern: /\Acosmos1[a-z0-9]{38}\z/, memo_sensitive: true),
    "xlm" => ChainSpec.new(family: "stellar", pattern: /\AG[A-Z2-7]{55}\z/, memo_sensitive: true),
    "stellar" => ChainSpec.new(family: "stellar", pattern: /\AG[A-Z2-7]{55}\z/, memo_sensitive: true)
  }.freeze

  ZERO_EVM = /\A0x0{40}\z/

  module_function

  # Validates an address for +chain+ and reports whether a destination memo/tag may be required.
  #
  # @param chain [String] network identifier (e.g. "btc", "eth", "sol", "xrp")
  # @param address [String] destination address
  # @param _memo [String] optional destination memo/tag
  # @return [Hash] validation result with :valid, :family, :memo_sensitive, :error
  def inspect_address(chain, address, _memo = "")
    spec = SPECS[chain.to_s.strip.downcase]
    return { valid: false, family: "", memo_sensitive: false, error: "unsupported network" } unless spec

    addr = address.to_s
    trimmed = addr.strip
    if trimmed.empty? || trimmed != addr
      return { valid: false, family: spec.family, memo_sensitive: spec.memo_sensitive, error: "empty or whitespace" }
    end

    if spec.family == "evm" && ZERO_EVM.match?(trimmed)
      return { valid: false, family: spec.family, memo_sensitive: spec.memo_sensitive, error: "evm zero address" }
    end

    unless spec.pattern.match?(trimmed)
      return { valid: false, family: spec.family, memo_sensitive: spec.memo_sensitive, error: "invalid format" }
    end

    { valid: true, family: spec.family, memo_sensitive: spec.memo_sensitive, error: nil }
  end

  # Returns true if +address+ matches the deterministic format for +chain+.
  def valid_address?(chain, address)
    inspect_address(chain, address)[:valid]
  end
end
