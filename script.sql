-- 1. Table des produits
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price BIGINT NOT NULL, -- ex: 15000.00
    stock INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Table des paniers (liée à un utilisateur, ou anonyme via une session)
CREATE TABLE carts (
    id SERIAL PRIMARY KEY,
    user_id VARCHAR(100), -- Peut être un ID utilisateur ou un token de session
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Les articles dans le panier
CREATE TABLE cart_items (
    id SERIAL PRIMARY KEY,
    cart_id INT REFERENCES carts(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL CHECK (quantity > 0),
    UNIQUE(cart_id, product_id) -- Évite les doublons d'un même produit dans le même panier
);

-- 4. Table des commandes validées (Checkout)
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    -- pending, paid, cancelled, shipped
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Les lignes de la commande (Snapshot des produits achetés)
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL -- IMPORTANT : On fige le prix au moment de l'achat !
);
-- 6. Table des utilisateurs inscrits
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255) NOT,
    password_hash VARCHAR(255) NOT NULL
)