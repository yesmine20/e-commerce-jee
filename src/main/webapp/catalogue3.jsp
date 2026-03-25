<%@ page import="beans.Article" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechStore - Électronique Premium</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #6366f1;
            --secondary: #8b5cf6;
            --accent: #ec4899;
            --dark: #0f172a;
            --light: #f8fafc;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
            color: #ffffff;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated Background */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 30%, rgba(99, 102, 241, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 80% 70%, rgba(139, 92, 246, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 50% 50%, rgba(236, 72, 153, 0.1) 0%, transparent 60%);
            animation: bgMove 15s ease infinite;
            pointer-events: none;
            z-index: 0;
        }

        @keyframes bgMove {
            0%, 100% { opacity: 0.8; transform: scale(1); }
            50% { opacity: 1; transform: scale(1.05); }
        }

        /* Grid Pattern */
        .grid-pattern {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                linear-gradient(rgba(99, 102, 241, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(99, 102, 241, 0.03) 1px, transparent 1px);
            background-size: 50px 50px;
            z-index: 0;
            pointer-events: none;
        }

        .container {
            position: relative;
            z-index: 1;
            padding: 40px 20px;
            max-width: 1400px;
        }

        /* Navigation Bar */
        .navbar-custom {
            background: rgba(15, 23, 42, 0.95);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(99, 102, 241, 0.2);
            padding: 20px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
        }

        .navbar-brand {
            font-family: 'Poppins', sans-serif;
            font-size: 1.8rem;
            font-weight: 800;
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 50%, #ec4899 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: 1px;
        }

        .nav-link-custom {
            color: #cbd5e1 !important;
            margin: 0 15px;
            font-weight: 500;
            letter-spacing: 0.5px;
            position: relative;
            transition: all 0.3s;
            font-size: 0.95rem;
        }

        .nav-link-custom::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, #6366f1, #8b5cf6);
            transition: width 0.3s;
        }

        .nav-link-custom:hover {
            color: #fff !important;
        }

        .nav-link-custom:hover::after {
            width: 100%;
        }

        .cart-icon {
            position: relative;
            padding: 10px 20px;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            border-radius: 12px;
            color: #fff;
            transition: all 0.3s;
        }

        .cart-icon:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(99, 102, 241, 0.4);
        }

        .cart-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: #ec4899;
            color: #fff;
            width: 22px;
            height: 22px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            font-weight: 700;
            box-shadow: 0 2px 10px rgba(236, 72, 153, 0.5);
        }

        /* Hero Section */
        .hero-section {
            text-align: center;
            padding: 100px 0 70px;
            position: relative;
        }

        h1 {
            font-family: 'Poppins', sans-serif;
            font-size: 4.5rem;
            font-weight: 900;
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 40%, #ec4899 80%, #f59e0b 100%);
            background-size: 200% auto;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 20px;
            letter-spacing: -2px;
            animation: gradientMove 5s linear infinite;
            line-height: 1.1;
        }

        @keyframes gradientMove {
            0% { background-position: 0% center; }
            100% { background-position: 200% center; }
        }

        .subtitle {
            font-size: 1.3rem;
            color: #94a3b8;
            font-weight: 400;
            letter-spacing: 1px;
            margin-bottom: 30px;
        }

        .hero-tags {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-top: 30px;
        }

        .hero-tag {
            background: rgba(99, 102, 241, 0.1);
            border: 1px solid rgba(99, 102, 241, 0.3);
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 0.9rem;
            color: #cbd5e1;
            backdrop-filter: blur(10px);
        }

        /* Categories Section */
        .categories-section {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 50px;
            flex-wrap: wrap;
        }

        .category-btn {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(99, 102, 241, 0.3);
            color: #cbd5e1;
            padding: 12px 30px;
            border-radius: 30px;
            font-size: 0.95rem;
            font-weight: 600;
            transition: all 0.3s;
            cursor: pointer;
        }

        .category-btn:hover,
        .category-btn.active {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: #fff;
            border-color: transparent;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(99, 102, 241, 0.3);
        }

        /* Product Cards */
        .product-card {
            background: rgba(15, 23, 42, 0.6);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            overflow: hidden;
            margin-bottom: 30px;
            border: 1px solid rgba(99, 102, 241, 0.2);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(99, 102, 241, 0.1) 0%, transparent 100%);
            opacity: 0;
            transition: opacity 0.4s;
            pointer-events: none;
        }

        .product-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 60px rgba(99, 102, 241, 0.35);
            border-color: #6366f1;
        }

        .product-card:hover::before {
            opacity: 1;
        }

        .card-image-wrapper {
            position: relative;
            height: 320px;
            overflow: hidden;
            background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
        }

        .card-image {
            width: 100%;
            height: 100%;
            object-fit: contain;
            transition: transform 0.6s ease;
            filter: drop-shadow(0 10px 30px rgba(0, 0, 0, 0.5));
        }

        .product-card:hover .card-image {
            transform: scale(1.1) rotate(2deg);
        }

        .new-badge {
            position: absolute;
            top: 20px;
            left: 20px;
            background: linear-gradient(135deg, #ec4899, #f59e0b);
            color: #fff;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(236, 72, 153, 0.4);
        }

        .wishlist-btn {
            position: absolute;
            top: 20px;
            right: 20px;
            width: 45px;
            height: 45px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 1.2rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .wishlist-btn:hover {
            background: rgba(236, 72, 153, 0.8);
            border-color: #ec4899;
            transform: scale(1.1);
        }

        .card-body {
            padding: 30px;
            position: relative;
        }

        .product-category {
            font-size: 0.85rem;
            color: #6366f1;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .product-name {
            font-family: 'Poppins', sans-serif;
            font-size: 1.6rem;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }

        .product-description {
            color: #94a3b8;
            font-size: 0.95rem;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .product-features {
            display: flex;
            gap: 15px;
            margin: 20px 0;
            flex-wrap: wrap;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #cbd5e1;
            font-size: 0.9rem;
            background: rgba(99, 102, 241, 0.1);
            padding: 6px 14px;
            border-radius: 15px;
        }

        .feature-item i {
            color: #6366f1;
            font-size: 1rem;
        }

        .rating-section {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 20px;
        }

        .stars {
            color: #f59e0b;
            font-size: 1rem;
        }

        .rating-text {
            color: #94a3b8;
            font-size: 0.9rem;
            margin-left: 5px;
        }

        .price-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid rgba(99, 102, 241, 0.2);
        }

        .price-wrapper {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .old-price {
            font-size: 1rem;
            color: #64748b;
            text-decoration: line-through;
        }

        .price {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Buttons */
        .btn-add-cart {
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
            color: #fff;
            border: none;
            padding: 14px 28px;
            border-radius: 16px;
            font-weight: 700;
            font-size: 0.95rem;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(99, 102, 241, 0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-add-cart::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn-add-cart:hover::before {
            width: 300px;
            height: 300px;
        }

        .btn-add-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(99, 102, 241, 0.5);
        }

        .btn-add-cart i {
            margin-right: 8px;
        }

        /* Navigation Buttons */
        .navigation-section {
            margin-top: 70px;
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .btn-nav {
            background: rgba(255, 255, 255, 0.05);
            border: 2px solid #6366f1;
            color: #6366f1;
            padding: 16px 45px;
            border-radius: 16px;
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 12px;
        }

        .btn-nav:hover {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: #fff;
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(99, 102, 241, 0.4);
            border-color: transparent;
        }

        .btn-cart {
            background: linear-gradient(135deg, #ec4899, #f59e0b);
            border: none;
            color: #fff;
        }

        .btn-cart:hover {
            background: linear-gradient(135deg, #f59e0b, #ec4899);
            box-shadow: 0 10px 30px rgba(236, 72, 153, 0.4);
        }

        /* Responsive */
        @media (max-width: 768px) {
            h1 {
                font-size: 2.5rem;
            }

            .subtitle {
                font-size: 1rem;
            }

            .product-name {
                font-size: 1.3rem;
            }

            .price {
                font-size: 1.6rem;
            }

            .card-image-wrapper {
                height: 250px;
            }

            .navigation-section {
                flex-direction: column;
            }

            .btn-nav {
                width: 100%;
                justify-content: center;
            }
        }

        /* Loading Animation */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .product-card {
            animation: fadeInUp 0.6s ease forwards;
            opacity: 0;
        }

        .product-card:nth-child(1) {
            animation-delay: 0.1s;
        }

        .product-card:nth-child(2) {
            animation-delay: 0.2s;
        }
    </style>
</head>
<body>

<div class="grid-pattern"></div>

<!-- Navigation -->
<nav class="navbar-custom">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div class="navbar-brand">
                <i class="bi bi-lightning-charge-fill"></i> TechStore
            </div>
            <div class="d-flex align-items-center gap-3">
                <a href="#" class="nav-link-custom">Accueil</a>
                <a href="#" class="nav-link-custom">Produits</a>
                <a href="#" class="nav-link-custom">Offres</a>
                <a href="afficherPanier.jsp" class="cart-icon">
                    <i class="bi bi-cart3"></i>
                    <span class="cart-badge">2</span>
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container">
    <!-- Hero Section -->
    <div class="hero-section">
        <h1>Découvrez l'Innovation</h1>
        <p class="subtitle">Les meilleurs produits électroniques au meilleur prix</p>
        <div class="hero-tags">
            <span class="hero-tag"><i class="bi bi-lightning-charge"></i> Livraison Rapide</span>
            <span class="hero-tag"><i class="bi bi-shield-check"></i> Garantie 2 Ans</span>
            <span class="hero-tag"><i class="bi bi-gift"></i> Offres Exclusives</span>
        </div>
    </div>

    <!-- Categories -->
    <div class="categories-section">
        <button class="category-btn active">
            <i class="bi bi-grid-fill"></i> Tous
        </button>
        <button class="category-btn">
            <i class="bi bi-laptop"></i> Ordinateurs
        </button>
        <button class="category-btn">
            <i class="bi bi-phone"></i> Smartphones
        </button>
        <button class="category-btn">
            <i class="bi bi-headphones"></i> Audio
        </button>
    </div>

    <!-- Product Cards -->
    <div class="row">
        <!-- Produit 1 -->
        <div class="col-lg-6 col-md-6 mb-4">
            <div class="product-card">
                <div class="card-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800" 
                         alt="Laptop Gaming" class="card-image">
                    <span class="new-badge">Nouveau</span>
                    <button class="wishlist-btn">
                        <i class="bi bi-heart"></i>
                    </button>
                </div>
                <div class="card-body">
                    <div class="product-category">
                        <i class="bi bi-laptop"></i> Ordinateurs
                    </div>
                    <h3 class="product-name">Laptop Gaming Pro X15</h3>
                    <p class="product-description">
                        Ordinateur portable haute performance pour les gamers et créateurs de contenu
                    </p>

                    <div class="rating-section">
                        <div class="stars">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-half"></i>
                        </div>
                        <span class="rating-text">(4.5) 256 avis</span>
                    </div>

                    <div class="product-features">
                        <div class="feature-item">
                            <i class="bi bi-cpu"></i>
                            <span>Intel i9</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-gpu-card"></i>
                            <span>RTX 4070</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-memory"></i>
                            <span>32GB RAM</span>
                        </div>
                    </div>

                    <div class="price-section">
                        <div class="price-wrapper">
                            <div class="old-price">4,500 TND</div>
                            <div class="price">3,999 TND</div>
                        </div>
                        <a class="btn-add-cart" 
                           href="ajouter?id=1&nom=Laptop Gaming Pro X15&prix=3999">
                            <i class="bi bi-cart-plus-fill"></i> Ajouter
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Produit 2 -->
        <div class="col-lg-6 col-md-6 mb-4">
            <div class="product-card">
                <div class="card-image-wrapper">
                    <img src="https://images.unsplash.com/photo-1572569511254-d8f925fe2cbb?w=800" 
                         alt="Casque Audio" class="card-image">
                    <span class="new-badge">-30%</span>
                    <button class="wishlist-btn">
                        <i class="bi bi-heart"></i>
                    </button>
                </div>
                <div class="card-body">
                    <div class="product-category">
                        <i class="bi bi-headphones"></i> Audio
                    </div>
                    <h3 class="product-name">Casque Sans Fil Premium</h3>
                    <p class="product-description">
                        Qualité audio exceptionnelle avec réduction de bruit active avancée
                    </p>

                    <div class="rating-section">
                        <div class="stars">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                        <span class="rating-text">(5.0) 489 avis</span>
                    </div>

                    <div class="product-features">
                        <div class="feature-item">
                            <i class="bi bi-bluetooth"></i>
                            <span>Bluetooth 5.3</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-battery-charging"></i>
                            <span>40h batterie</span>
                        </div>
                        <div class="feature-item">
                            <i class="bi bi-shield-check"></i>
                            <span>ANC Active</span>
                        </div>
                    </div>

                    <div class="price-section">
                        <div class="price-wrapper">
                            <div class="old-price">899 TND</div>
                            <div class="price">629 TND</div>
                        </div>
                        <a class="btn-add-cart" 
                           href="ajouter?id=2&nom=Casque Sans Fil Premium&prix=629">
                            <i class="bi bi-cart-plus-fill"></i> Ajouter
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Navigation -->
    <div class="navigation-section">
        <a href="catalogue2.jsp" class="btn-nav">
            <span>Page Suivante</span>
            <i class="bi bi-arrow-right-circle-fill"></i>
        </a>
        <a href="afficherPanier.jsp" class="btn-nav btn-cart">
            <i class="bi bi-cart-check-fill"></i>
            <span>Voir le Panier</span>
        </a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>