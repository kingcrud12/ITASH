-- Initialisation de la base de données ITASH
-- Ce script crée les tables et insère quelques données de test (Mock Data).

-- Extension pour générer des UUIDs automatiquement
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ==========================================
-- 1. CREATION DES TABLES
-- ==========================================

CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'USER', -- 'USER' ou 'ADMIN'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    author_id UUID NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL, -- 'Hardware', 'Software', 'Cloud'
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS requests (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL,
    product_id UUID NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING', -- 'PENDING', 'APPROVED', 'REJECTED'
    justification TEXT NOT NULL,
    admin_comment TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- ==========================================
-- 2. INSERTION DE DONNEES DE TEST (MOCK)
-- ==========================================

-- On insère un Administrateur (Mot de passe fictif haché pour l'exemple)
INSERT INTO users (id, first_name, last_name, email, password_hash, role)
VALUES (
    '11111111-1111-1111-1111-111111111111', 
    'Hugo', 
    'Testas', 
    'admin@itash.com', 
    '$2a$10$xyz123fakehash', -- Dans la vraie vie, ce sera généré par bcrypt en Go
    'ADMIN'
) ON CONFLICT DO NOTHING;

-- On insère un Utilisateur standard
INSERT INTO users (id, first_name, last_name, email, password_hash, role)
VALUES (
    '22222222-2222-2222-2222-222222222222', 
    'Jean', 
    'Dupont', 
    'jean.dupont@itash.com', 
    '$2a$10$xyz123fakehash', 
    'USER'
) ON CONFLICT DO NOTHING;

-- On insère un Produit (Matériel) créé par l'Administrateur
INSERT INTO products (id, author_id, name, description, category, stock_quantity, is_active)
VALUES (
    '33333333-3333-3333-3333-333333333333',
    '11111111-1111-1111-1111-111111111111', -- L'ID de l'admin
    'MacBook Pro M3', 
    'Ordinateur portable pour développeurs (16Go RAM, 512Go SSD)', 
    'Hardware', 
    5, 
    TRUE
) ON CONFLICT DO NOTHING;

-- On insère un Produit (Accès Logiciel)
INSERT INTO products (id, author_id, name, description, category, stock_quantity, is_active)
VALUES (
    '44444444-4444-4444-4444-444444444444',
    '11111111-1111-1111-1111-111111111111', 
    'Accès AWS (Dev)', 
    'Accès à la console AWS pour l''environnement de développement', 
    'Cloud', 
    999, -- Illimité car c'est un accès
    TRUE
) ON CONFLICT DO NOTHING;
