module event_system::item_shop {
    use sui::object::{Self, UID, ID};
    use sui::tx_context::{Self, TxContext};
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;
    use sui::transfer;
    use sui::dynamic_object_field as ofield;

    /// Error codes
    const EIncorrectAmount: u64 = 0;

    /// The Shop object - it will hold items as dynamic fields
    public struct Shop has key {
        id: UID,
        owner: address,
        price: u64
    }

    /// The Item (NFT) that will be sold
    public struct RPGItem has key, store {
        id: UID,
        name: std::string::String,
        power: u64
    }

    /// Initialize a new shop
    public entry fun create_shop(price: u64, ctx: &mut TxContext) {
        let shop = Shop {
            id: object::new(ctx),
            owner: tx_context::sender(ctx),
            price
        };
        transfer::share_object(shop);
    }

    /// Add an item to the shop (Only owner can do this)
    public entry fun add_item(
        shop: &mut Shop, 
        name: vector<u8>, 
        power: u64, 
        ctx: &mut TxContext
    ) {
        let item = RPGItem {
            id: object::new(ctx),
            name: std::string::utf8(name),
            power
        };
        
        // Attachment: The item becomes a child of the shop
        ofield::add(&mut shop.id, object::id(&item), item);
    }

    /// Buy an item from the shop
    public entry fun buy_item(
        shop: &mut Shop, 
        item_id: ID, 
        payment: Coin<SUI>, 
        ctx: &mut TxContext
    ) {
        // Check price
        assert!(coin::value(&payment) == shop.price, EIncorrectAmount);

        // Send payment to shop owner
        transfer::public_transfer(payment, shop.owner);

        // Remove the item from dynamic fields and send to buyer
        let item = ofield::remove<ID, RPGItem>(&mut shop.id, item_id);
        transfer::public_transfer(item, tx_context::sender(ctx));
    }
}