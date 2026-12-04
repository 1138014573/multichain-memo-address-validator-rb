Gem::Specification.new do |spec|
  spec.name = "multichain_memo_address_validator"
  spec.version = "0.1.0"
  spec.authors = ["AllSwap Contributors"]
  spec.email = ["support@allswap.io"]

  spec.summary = "Zero-dependency MIT validator for multi-chain crypto addresses and destination memos."
  spec.description = "Deterministic offline validation for BTC, ETH/EVM, SOL, TRON, TON, XRP, Cosmos, and Stellar addresses and destination memo/tag requirements. Companion to https://allswap.io/tools/address-validator."
  spec.homepage = "https://allswap.io/tools/address-validator"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/1138014573/multichain-memo-address-validator-rb"
  spec.metadata["documentation_uri"] = "https://rubydoc.info/gems/multichain_memo_address_validator"

  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE.txt"]
  spec.require_paths = ["lib"]
end
