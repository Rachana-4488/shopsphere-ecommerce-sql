#Task 6 : Add Constraints : Product price cannot be negative., Stock cannot be negative., Order-item quantity must be greater than 0., Order-item unit price cannot be negative.
Order status must be one of: Completed, Shipped, Pending, Cancelled., Payment method must be one of: Credit Card, UPI, Net Banking, Cash on Delivery.

ALTER TABLE products
ADD CONSTRAINT chk_product_price
CHECK (price >= 0);

ALTER TABLE products
ADD CONSTRAINT chk_product_stock
CHECK (stock_quantity >= 0);

ALTER TABLE order_items
ADD CONSTRAINT chk_order_item_quantity
CHECK (quantity > 0);

ALTER TABLE order_items
ADD CONSTRAINT chk_order_item_unit_price
CHECK (unit_price >= 0);

ALTER TABLE orders
ADD CONSTRAINT chk_order_status
CHECK (order_status IN (
    'Completed',
    'Shipped',
    'Pending',
    'Cancelled'
));

ALTER TABLE orders
ADD CONSTRAINT chk_payment_method
CHECK (payment_method IN (
    'Credit Card',
    'UPI',
    'Net Banking',
    'Cash on Delivery'
));