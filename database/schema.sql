CREATE TABLE users(id serial PRIMARY KEY,email text UNIQUE NOT NULL,name text NOT NULL,password text NOT NULL,role text NOT NULL DEFAULT 'member' CHECK(role IN ('member','admin')));
CREATE TABLE products(id text PRIMARY KEY,name text NOT NULL,price numeric(10,2) NOT NULL CHECK(price>=0),category text NOT NULL CHECK(category IN ('น้ำ','ของคาว','ของหวาน')),brand text NOT NULL DEFAULT '',description text NOT NULL DEFAULT '',image text);
CREATE TABLE orders(id serial PRIMARY KEY,user_id integer NOT NULL REFERENCES users(id),created_at timestamptz DEFAULT now(),status text NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','confirmed','cancelled')));
CREATE UNIQUE INDEX one_cart ON orders(user_id) WHERE status='pending';
CREATE TABLE items(order_id integer REFERENCES orders(id),product_id text REFERENCES products(id),quantity integer NOT NULL CHECK(quantity BETWEEN 1 AND 99),price numeric(10,2) NOT NULL,PRIMARY KEY(order_id,product_id));
INSERT INTO products(id,name,price,category,description) VALUES ('001','กาแฟเย็น',30,'น้ำ','กาแฟเย็น'),('002','ข้าวกะเพราไข่ดาว',60,'ของคาว','อาหารจานหลัก'),('003','น้ำมะนาว',30,'น้ำ','เครื่องดื่ม'),('004','บัวลอย',35,'ของหวาน','ขนมหวาน');
