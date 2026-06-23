CREATE TABLE carts (
                       cart_id INT IDENTITY(1,1) PRIMARY KEY,

                       customer_id INT NOT NULL UNIQUE,

                       created_at DATETIME DEFAULT GETDATE(),

                       CONSTRAINT fk_cart_customer
                           FOREIGN KEY(customer_id)
                               REFERENCES customers(customer_id)
);

CREATE TABLE cart_items (
                            cart_item_id INT IDENTITY(1,1) PRIMARY KEY,

                            cart_id INT NOT NULL,

                            product_id INT NOT NULL,

                            quantity INT NOT NULL,

                            CONSTRAINT fk_cartitem_cart
                                FOREIGN KEY(cart_id)
                                    REFERENCES carts(cart_id),

                            CONSTRAINT fk_cartitem_product
                                FOREIGN KEY(product_id)
                                    REFERENCES products(product_id)
);