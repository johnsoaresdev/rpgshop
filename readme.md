# Sui Dynamic Item Shop

A decentralized RPG marketplace demonstrating the power of Dynamic Object Fields in Sui Move. This contract allows a shop owner to list items (as child objects) that users can purchase using SUI tokens.

## Features
- **Dynamic Storage**: Uses `sui::dynamic_object_field` to store items without bloating the main Shop object.
- **On-chain Commerce**: Securely handles SUI payments between buyers and the shop owner.
- **Object Ownership**: Demonstrates the parent-child relationship between objects on Sui.

## Technical Details
- **Package ID**: <PENDING_DEPLOYMENT>
- **Module**: item_shop
- **Key Patterns**: Dynamic Fields, Shared Objects, Coin Handling.

## How to Interact (CLI)

### 1. Create a Shop
Create a shop where each item costs 0.1 SUI (100,000,000 MIST):
sui client call --package <PACKAGE_ID> --module item_shop --function create_shop --args 100000000 --gas-budget 10000000

### 2. Add an Item to Shop
As the owner, add a "Dragon Sword" with power level 99:
sui client call --package <PACKAGE_ID> --module item_shop --function add_item --args <SHOP_ID> "Dragon Sword" 99 --gas-budget 10000000

### 3. Buy an Item
A user can buy the item by passing its specific ID and the payment coin:
sui client call --package <PACKAGE_ID> --module item_shop --function buy_item --args <SHOP_ID> <ITEM_ID> <PAYMENT_COIN_ID> --gas-budget 10000000