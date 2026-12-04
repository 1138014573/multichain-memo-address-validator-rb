# MultichainMemoAddressValidator (Ruby)

Zero-dependency MIT Ruby gem for deterministic offline validation of multi-chain cryptocurrency addresses and destination memo/tag requirements (BTC, ETH/EVM, SOL, TRON, TON, XRP, Cosmos, Stellar).

- **Live Web Validator**: [https://allswap.io/tools/address-validator](https://allswap.io/tools/address-validator)
- **AllSwap Documentation**: [https://allswap.io/docs](https://allswap.io/docs)

## Installation

```bash
gem install multichain_memo_address_validator
```

## Usage

```ruby
require "multichain_memo_address_validator"

MultichainMemoAddressValidator.valid_address?("eth", "0xdAC17F958D2ee523a2206206994597C13D831ec7")
# => true

MultichainMemoAddressValidator.inspect_address("xrp", "rEb8TK3gBgk5auZkwc6sHnwrGVJH8DuaLh")
# => {:valid=>true, :family=>"xrp", :memo_sensitive=>true, :error=>nil}
```

## License

MIT
