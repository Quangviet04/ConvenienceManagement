/* =====================================================
   USERS
===================================================== */

CREATE TABLE users (
                       user_id INT IDENTITY(1,1) PRIMARY KEY,

                       phone_number VARCHAR(15) NOT NULL UNIQUE,

                       password_hash VARCHAR(255) NOT NULL,

                       full_name NVARCHAR(100) NOT NULL,

                       role VARCHAR(20) NOT NULL
                           CHECK (role IN ('Customer', 'Staff', 'Manager')),

                       status VARCHAR(20) NOT NULL DEFAULT 'Active'
                           CHECK (status IN ('Active', 'Inactive')),

                       created_at DATETIME NOT NULL DEFAULT GETDATE()
);


/* =====================================================
   CUSTOMERS
===================================================== */

CREATE TABLE customers (
                           customer_id INT PRIMARY KEY,

                           loyalty_points INT NOT NULL DEFAULT 0,

                           tier VARCHAR(20) NOT NULL DEFAULT 'Silver'
                               CHECK (tier IN ('Silver', 'Gold', 'Diamond')),

                           CONSTRAINT fk_customers_users
                               FOREIGN KEY (customer_id)
                                   REFERENCES users(user_id)
);


/* =====================================================
   STORES
===================================================== */

CREATE TABLE stores (
                        store_id INT IDENTITY(1,1) PRIMARY KEY,

                        store_name NVARCHAR(100) NOT NULL,

                        address NVARCHAR(255) NOT NULL,

                        status VARCHAR(20) NOT NULL DEFAULT 'Active'
                            CHECK (status IN ('Active', 'Closed'))
);


/* =====================================================
   STAFFS
===================================================== */

CREATE TABLE staffs (
                        staff_id INT PRIMARY KEY,

                        store_id INT NOT NULL,

                        position VARCHAR(50) NOT NULL,

                        CONSTRAINT fk_staffs_users
                            FOREIGN KEY (staff_id)
                                REFERENCES users(user_id),

                        CONSTRAINT fk_staffs_stores
                            FOREIGN KEY (store_id)
                                REFERENCES stores(store_id)
);


/* =====================================================
   SHIFTS
===================================================== */

CREATE TABLE shifts (
                        shift_id INT IDENTITY(1,1) PRIMARY KEY,

                        staff_id INT NOT NULL,

                        check_in_time DATETIME,

                        check_out_time DATETIME,

                        starting_cash DECIMAL(18,2) DEFAULT 0,

                        ending_cash DECIMAL(18,2) DEFAULT 0,

                        CONSTRAINT fk_shifts_staffs
                            FOREIGN KEY (staff_id)
                                REFERENCES staffs(staff_id)
);


/* =====================================================
   CATEGORIES
===================================================== */

CREATE TABLE categories (
                            category_id INT IDENTITY(1,1) PRIMARY KEY,

                            category_name NVARCHAR(100) NOT NULL
);


/* =====================================================
   PRODUCTS
===================================================== */

CREATE TABLE products (
                          product_id INT IDENTITY(1,1) PRIMARY KEY,

                          category_id INT NOT NULL,

                          barcode VARCHAR(50) NOT NULL UNIQUE,

                          product_name NVARCHAR(255) NOT NULL,

                          base_price DECIMAL(18,2) NOT NULL,

                          image_url VARCHAR(255),

                          is_active BIT NOT NULL DEFAULT 1,

                          CONSTRAINT fk_products_categories
                              FOREIGN KEY (category_id)
                                  REFERENCES categories(category_id)
);


/* =====================================================
   STORE INVENTORIES
===================================================== */

CREATE TABLE store_inventories (
                                   store_id INT NOT NULL,

                                   product_id INT NOT NULL,

                                   quantity INT NOT NULL DEFAULT 0,

                                   minimum_threshold INT NOT NULL DEFAULT 5,

                                   PRIMARY KEY (store_id, product_id),

                                   CONSTRAINT fk_inventory_store
                                       FOREIGN KEY (store_id)
                                           REFERENCES stores(store_id),

                                   CONSTRAINT fk_inventory_product
                                       FOREIGN KEY (product_id)
                                           REFERENCES products(product_id)
);


/* =====================================================
   VOUCHERS
===================================================== */

CREATE TABLE vouchers (
                          voucher_id INT IDENTITY(1,1) PRIMARY KEY,

                          voucher_code VARCHAR(50) NOT NULL UNIQUE,

                          discount_amount DECIMAL(18,2) NOT NULL,

                          min_order_value DECIMAL(18,2) NOT NULL,

                          start_date DATETIME NOT NULL,

                          end_date DATETIME NOT NULL,

                          status VARCHAR(20) NOT NULL DEFAULT 'Active'
                              CHECK (status IN ('Active', 'Expired'))
);


/* =====================================================
   ORDERS
===================================================== */

CREATE TABLE orders (
                        order_id INT IDENTITY(1,1) PRIMARY KEY,

                        store_id INT NOT NULL,

                        customer_id INT NOT NULL,

                        voucher_id INT NULL,

                        total_amount DECIMAL(18,2) NOT NULL,

                        final_amount DECIMAL(18,2) NOT NULL,

                        order_type VARCHAR(20) NOT NULL
                            CHECK (order_type IN ('In-Store', 'Delivery', 'Pickup')),

                        payment_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
                            CHECK (payment_status IN ('Pending', 'Paid', 'Failed')),

                        order_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
                            CHECK (order_status IN ('Pending', 'Preparing', 'Completed', 'Cancelled')),

                        transaction_id VARCHAR(100),

                        created_at DATETIME NOT NULL DEFAULT GETDATE(),

                        CONSTRAINT fk_orders_store
                            FOREIGN KEY (store_id)
                                REFERENCES stores(store_id),

                        CONSTRAINT fk_orders_customer
                            FOREIGN KEY (customer_id)
                                REFERENCES customers(customer_id),

                        CONSTRAINT fk_orders_voucher
                            FOREIGN KEY (voucher_id)
                                REFERENCES vouchers(voucher_id)
);


/* =====================================================
   ORDER ITEMS
===================================================== */

CREATE TABLE order_items (
                             order_id INT NOT NULL,

                             product_id INT NOT NULL,

                             quantity INT NOT NULL,

                             unit_price DECIMAL(18,2) NOT NULL,

                             subtotal DECIMAL(18,2) NOT NULL,

                             PRIMARY KEY (order_id, product_id),

                             CONSTRAINT fk_orderitems_order
                                 FOREIGN KEY (order_id)
                                     REFERENCES orders(order_id),

                             CONSTRAINT fk_orderitems_product
                                 FOREIGN KEY (product_id)
                                     REFERENCES products(product_id)
);


/* =====================================================
   FEEDBACKS
===================================================== */

CREATE TABLE feedbacks (
                           feedback_id INT IDENTITY(1,1) PRIMARY KEY,

                           order_id INT NOT NULL UNIQUE,

                           rating INT NOT NULL
                               CHECK (rating BETWEEN 1 AND 5),

                           comment NVARCHAR(500),

                           created_at DATETIME NOT NULL DEFAULT GETDATE(),

                           CONSTRAINT fk_feedbacks_orders
                               FOREIGN KEY (order_id)
                                   REFERENCES orders(order_id)
);


/* =====================================================
   INVENTORY REPORTS
===================================================== */

CREATE TABLE inventory_reports (
                                   report_id INT IDENTITY(1,1) PRIMARY KEY,

                                   store_id INT NOT NULL,

                                   staff_id INT NOT NULL,

                                   product_id INT NOT NULL,

                                   report_type VARCHAR(20) NOT NULL
                                       CHECK (
                                           report_type IN (
                                                           'Damaged',
                                                           'Expired',
                                                           'Reconciliation'
                                               )
                                           ),

                                   quantity INT NOT NULL,

                                   note NVARCHAR(500),

                                   created_at DATETIME NOT NULL DEFAULT GETDATE(),

                                   CONSTRAINT fk_inventory_reports_store
                                       FOREIGN KEY (store_id)
                                           REFERENCES stores(store_id),

                                   CONSTRAINT fk_inventory_reports_staff
                                       FOREIGN KEY (staff_id)
                                           REFERENCES staffs(staff_id),

                                   CONSTRAINT fk_inventory_reports_product
                                       FOREIGN KEY (product_id)
                                           REFERENCES products(product_id)
);
