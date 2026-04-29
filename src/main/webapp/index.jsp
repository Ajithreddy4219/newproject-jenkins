<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>CosmicStore — Next‑Gen E‑Commerce</title>

    <!-- Google Fonts + Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --bg-deep: #0b1120;
            --bg-surface: #111827;
            --card-bg: #1f2937;
            --primary-glow: #38bdf8;
            --accent-purple: #a855f7;
            --accent-pink: #f43f5e;
            --text-light: #f1f5f9;
            --text-dim: #94a3b8;
            --border-dim: rgba(56, 189, 248, 0.15);
            --shadow-heavy: 0 25px 40px -12px rgba(0, 0, 0, 0.4);
            --radius-xl: 28px;
            --radius-lg: 20px;
            --transition-smooth: all 0.25s cubic-bezier(0.2, 0.9, 0.4, 1.1);
        }

        body {
            background: var(--bg-deep);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            color: var(--text-light);
            line-height: 1.5;
            scroll-behavior: smooth;
        }

        .container {
            max-width: 1320px;
            margin: 0 auto;
            padding: 0 28px;
        }

        /* glassmorphic header */
        .glass-header {
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(16px);
            background: rgba(17, 24, 39, 0.75);
            border-bottom: 1px solid var(--border-dim);
        }

        .header-flex {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            padding: 16px 0;
            flex-wrap: wrap;
        }

        .logo {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            font-size: 1.8rem;
            background: linear-gradient(135deg, #fff, var(--primary-glow));
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -0.02em;
        }

        .logo span {
            background: linear-gradient(135deg, var(--accent-purple), #f97316);
            background-clip: text;
            -webkit-background-clip: text;
        }

        .nav-links {
            display: flex;
            gap: 12px;
            list-style: none;
        }

        .nav-links a {
            padding: 8px 18px;
            border-radius: 40px;
            font-weight: 500;
            color: var(--text-dim);
            transition: var(--transition-smooth);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-links a:hover,
        .nav-links a.active {
            background: rgba(56, 189, 248, 0.12);
            color: var(--primary-glow);
        }

        .search-bar {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 60px;
            padding: 8px 18px;
            display: flex;
            align-items: center;
            gap: 10px;
            border: 1px solid var(--border-dim);
            transition: all 0.2s;
            min-width: 260px;
        }

        .search-bar:focus-within {
            border-color: var(--primary-glow);
            background: rgba(17, 24, 39, 0.9);
            box-shadow: 0 0 12px rgba(56, 189, 248, 0.2);
        }

        .search-bar input {
            background: transparent;
            border: none;
            outline: none;
            color: white;
            width: 100%;
            font-size: 0.9rem;
        }

        .icon-circle {
            background: rgba(255, 255, 255, 0.05);
            width: 42px;
            height: 42px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            transition: var(--transition-smooth);
            cursor: pointer;
            color: var(--text-dim);
        }

        .icon-circle:hover {
            background: var(--primary-glow);
            color: #0b1120;
        }

        .cart-wrapper {
            position: relative;
        }

        .cart-badge {
            position: absolute;
            top: -6px;
            right: -6px;
            background: var(--accent-pink);
            color: white;
            font-size: 11px;
            font-weight: bold;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            display: grid;
            place-items: center;
        }

        .mobile-trigger {
            display: none;
            background: none;
            border: none;
            font-size: 1.6rem;
            color: white;
            cursor: pointer;
        }

        /* Hero Section - futuristic */
        .hero-future {
            background: radial-gradient(ellipse at 70% 30%, rgba(56, 189, 248, 0.2), transparent 70%),
                url('https://images.unsplash.com/photo-1550745165-9bc0b252726f?auto=format&fit=crop&w=2000&q=80') center/cover no-repeat;
            border-radius: 0 0 48px 48px;
            padding: 90px 20px;
            text-align: center;
            margin-bottom: 20px;
        }

        .hero-future h1 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 3.3rem;
            font-weight: 700;
            background: linear-gradient(to right, #ffffff, #94a3f8);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 20px;
        }

        .btn-futuristic {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            padding: 12px 32px;
            border-radius: 40px;
            font-weight: 600;
            border: none;
            background: linear-gradient(95deg, var(--primary-glow), var(--accent-purple));
            color: #0b1120;
            cursor: pointer;
            transition: 0.2s;
            margin: 8px;
        }

        .btn-outline-light {
            background: transparent;
            border: 1.5px solid rgba(255, 255, 255, 0.3);
            color: white;
            backdrop-filter: blur(4px);
        }

        .section {
            padding: 64px 0;
        }

        .section-header {
            text-align: center;
            margin-bottom: 48px;
        }

        .section-header h2 {
            font-size: 2.2rem;
            font-family: 'Space Grotesk', sans-serif;
        }

        .section-header p {
            color: var(--text-dim);
        }

        /* categories grid elevation */
        .grid-cats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 24px;
        }

        .cat-item {
            background: var(--card-bg);
            backdrop-filter: blur(4px);
            border: 1px solid var(--border-dim);
            border-radius: 28px;
            padding: 24px 12px;
            text-align: center;
            transition: all 0.2s ease;
            cursor: pointer;
        }

        .cat-item:hover {
            transform: translateY(-6px);
            border-color: var(--primary-glow);
            box-shadow: 0 20px 30px -12px rgba(0, 0, 0, 0.4);
            background: #1f2a3e;
        }

        .cat-icon {
            font-size: 2.5rem;
            color: var(--primary-glow);
            margin-bottom: 12px;
        }

        /* product cards modern */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 32px;
        }

        .product-card-modern {
            background: var(--card-bg);
            border-radius: 28px;
            overflow: hidden;
            border: 1px solid var(--border-dim);
            transition: var(--transition-smooth);
            display: flex;
            flex-direction: column;
        }

        .product-card-modern:hover {
            transform: translateY(-8px);
            border-color: var(--primary-glow);
            box-shadow: 0 25px 35px -12px black;
        }

        .product-img {
            width: 100%;
            height: 240px;
            object-fit: cover;
            transition: transform 0.3s;
        }

        .product-card-modern:hover .product-img {
            transform: scale(1.03);
        }

        .product-details {
            padding: 20px;
            flex: 1;
        }

        .price-modern {
            font-weight: 800;
            font-size: 1.4rem;
            color: var(--primary-glow);
        }

        .old-price-modern {
            color: var(--text-dim);
            text-decoration: line-through;
            font-size: 0.8rem;
            margin-left: 8px;
        }

        .rating-modern {
            color: #fbbf24;
            margin: 8px 0;
        }

        .btn-add {
            width: 100%;
            background: rgba(56, 189, 248, 0.1);
            border: 1px solid var(--border-dim);
            padding: 12px;
            border-radius: 40px;
            font-weight: 600;
            color: white;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-add:hover {
            background: var(--primary-glow);
            color: #0b1120;
            border-color: transparent;
        }

        /* Deal banner modern */
        .deal-banner {
            background: linear-gradient(125deg, #111827, #1e293b);
            border-radius: 40px;
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            overflow: hidden;
            border: 1px solid var(--border-dim);
        }

        .deal-img {
            flex: 1;
            min-height: 320px;
            background: url('https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?auto=format&fit=crop&w=800&q=80') center/cover no-repeat;
        }

        .deal-content {
            flex: 1;
            padding: 40px;
        }

        .timer-modern {
            display: flex;
            gap: 18px;
            margin: 24px 0;
        }

        .time-card {
            background: #0f172a;
            padding: 12px 20px;
            border-radius: 20px;
            text-align: center;
            min-width: 70px;
            border: 1px solid var(--border-dim);
        }

        .time-number {
            font-size: 1.8rem;
            font-weight: 800;
            font-family: monospace;
        }

        /* testimonials */
        .testimonial-slider {
            display: flex;
            gap: 24px;
            overflow-x: auto;
            padding: 12px 4px;
        }

        .testi-card {
            min-width: 320px;
            background: var(--card-bg);
            border-radius: 28px;
            padding: 24px;
            border: 1px solid var(--border-dim);
        }

        /* newsletter */
        .newsletter-glow {
            background: linear-gradient(105deg, #1a2538, #0f172a);
            border-radius: 48px;
            padding: 48px 32px;
            text-align: center;
            border: 1px solid rgba(56, 189, 248, 0.3);
        }

        .newsletter-glow input {
            padding: 14px 24px;
            border-radius: 60px;
            background: #0f172a;
            border: 1px solid var(--border-dim);
            color: white;
            width: 320px;
            max-width: 100%;
            margin-right: 12px;
        }

        footer {
            border-top: 1px solid var(--border-dim);
            padding: 48px 0 32px;
            margin-top: 40px;
            color: var(--text-dim);
        }

        @media (max-width: 900px) {
            .nav-links {
                display: none;
            }

            .mobile-trigger {
                display: block;
            }

            .product-grid {
                grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            }
        }

        @media (max-width: 650px) {
            .hero-future h1 {
                font-size: 2.2rem;
            }

            .deal-content {
                padding: 24px;
            }
        }
    </style>
</head>
<body>

<header class="glass-header">
    <div class="container header-flex">
        <div style="display: flex; align-items: center; gap: 20px;">
            <button class="mobile-trigger" id="mobileMenuBtn"><i class="fas fa-bars"></i></button>
            <div class="logo">COSMIC<span>STORE</span></div>
        </div>

        <ul class="nav-links" id="desktopNav">
            <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="#" id="catNavHint"><i class="fas fa-th-large"></i> Shop</a></li>
            <li><a href="#deals-sec"><i class="fas fa-bolt"></i> Flash</a></li>
            <li><a href="#trending"><i class="fas fa-chart-line"></i> Trending</a></li>
        </ul>

        <div style="display: flex; align-items: center; gap: 12px;">
            <div class="search-bar">
                <i class="fas fa-search"></i>
                <input type="text" id="searchInputGlobal" placeholder="Search products...">
            </div>
            <div class="icon-circle"><i class="far fa-heart"></i></div>
            <div class="cart-wrapper">
                <div class="icon-circle" id="cartIconBtn">
                    <i class="fas fa-shopping-bag"></i>
                </div>
                <span class="cart-badge" id="cartCountDisplay">0</span>
            </div>
        </div>
    </div>
    <!-- mobile drawer -->
    <div id="mobileDrawer" style="display: none; background: #111827; border-top: 1px solid #2d3a4e; padding: 16px 24px;">
        <ul style="list-style: none; display: flex; flex-direction: column; gap: 16px;">
            <li><a href="#">Home</a></li>
            <li><a href="#">Shop Categories</a></li>
            <li><a href="#deals-sec">Deals</a></li>
            <li><a href="#">Account</a></li>
        </ul>
    </div>
</header>

<main>
    <!-- Hero -->
    <section class="hero-future">
        <div class="container">
            <h1>Limitless. Futuristic. <br> Smart shopping.</h1>
            <p style="color: #cbd5e1; max-width: 620px; margin: 0 auto 24px;">Discover AI-curated picks, exclusive flash sales, and next‑gen tech — all in one place.</p>
            <div>
                <button class="btn-futuristic" id="exploreTrendingBtn"><i class="fas fa-rocket"></i> Explore Now</button>
                <button class="btn-futuristic btn-outline-light" id="flashDealBtn"><i class="fas fa-gift"></i> Flash Sale</button>
            </div>
        </div>
    </section>

    <!-- Categories -->
    <div class="container section">
        <div class="section-header">
            <h2>Premium Collections</h2>
            <p>Curated categories powered by insight</p>
        </div>
        <div class="grid-cats" id="categoriesContainer"></div>
    </div>

    <!-- Trending Products section -->
    <div class="container section" id="trending">
        <div class="section-header">
            <h2>⚡ Trending Now</h2>
            <p>Bestsellers & editor's choice</p>
        </div>
        <div class="product-grid" id="productsContainer"></div>
    </div>

    <!-- Flash Sale Deal Section -->
    <div class="container section" id="deals-sec">
        <div class="section-header">
            <h2><i class="fas fa-stopwatch"></i> Flash Sale</h2>
            <p>Limited time — up to 40% off</p>
        </div>
        <div class="deal-banner">
            <div class="deal-img"></div>
            <div class="deal-content">
                <h2 style="font-size: 1.8rem;">✨ Sonic Pro X Headphones</h2>
                <p style="color: var(--text-dim); margin: 8px 0 16px;">Immersive 3D audio, 60h battery life — the future of sound.</p>
                <div class="timer-modern" id="dealTimer">
                    <div class="time-card"><div class="time-number" id="daysLeft">0</div><div>Days</div></div>
                    <div class="time-card"><div class="time-number" id="hoursLeft">00</div><div>Hrs</div></div>
                    <div class="time-card"><div class="time-number" id="minutesLeft">00</div><div>Min</div></div>
                    <div class="time-card"><div class="time-number" id="secondsLeft">00</div><div>Sec</div></div>
                </div>
                <div style="margin: 18px 0;"><span class="price-modern" style="font-size: 2rem;">$279</span> <span class="old-price-modern">$449</span> <span style="background: #f43f5e; border-radius: 40px; padding: 4px 12px; font-size: 0.8rem;">-38% off</span></div>
                <button class="btn-futuristic" id="grabDealBtn">Grab Deal <i class="fas fa-bolt"></i></button>
            </div>
        </div>
    </div>

    <!-- Testimonials -->
    <div class="container section">
        <div class="section-header">
            <h2>Voices of Cosmos</h2>
            <p>Trusted by 10k+ shoppers</p>
        </div>
        <div class="testimonial-slider">
            <div class="testi-card"><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><p style="margin: 12px 0;">“Insane quality and delivery was faster than light. The UI feels premium.”</p><b>— Zoe Chen</b></div>
            <div class="testi-card"><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star-half-alt" style="color: gold;"></i><p style="margin: 12px 0;">“Best place for flagship gadgets. Secure checkout & awesome deals.”</p><b>— Marcus V.</b></div>
            <div class="testi-card"><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><i class="fas fa-star" style="color: gold;"></i><p style="margin: 12px 0;">“CosmicStore is my new go‑to. Love the minimal futuristic vibe.”</p><b>— Aisha K.</b></div>
        </div>
    </div>

    <!-- Newsletter -->
    <div class="container section">
        <div class="newsletter-glow">
            <h3><i class="far fa-envelope"></i> Cosmic Drop</h3>
            <p>Subscribe for early access & secret sales</p>
            <form id="newsForm" style="display: flex; flex-wrap: wrap; justify-content: center; gap: 12px; margin-top: 20px;">
                <input type="email" id="subEmail" placeholder="your@email.com" required>
                <button class="btn-futuristic" type="submit" style="background: white; color: #0f172a;">Subscribe</button>
            </form>
            <div id="newsMsg" style="margin-top: 16px; font-size: 14px;"></div>
        </div>
    </div>
</main>

<footer>
    <div class="container" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 24px;">
        <div><div class="logo" style="font-size: 1.3rem;">COSMIC<span>STORE</span></div><p style="margin-top: 8px;">© 2025 — cyber commerce redefined</p></div>
        <div><h4>Explore</h4><p class="text-dim">Gadgets / Audio / Wearables / Drops</p></div>
        <div><h4>Support</h4><p class="text-dim">24/7 helpline · warp delivery</p></div>
    </div>
</footer>

<script>
    // ---- DATA ----
    const categories = [
        { name: "🌀 Audio Gear", icon: "fa-headphones", keyword: "headphones" },
        { name: "📱 Edge Phones", icon: "fa-mobile-alt", keyword: "phone" },
        { name: "💻 Ultrabooks", icon: "fa-laptop-code", keyword: "laptop" },
        { name: "⌚ Smart Wear", icon: "fa-clock", keyword: "watch" },
        { name: "📸 Vision Cam", icon: "fa-camera", keyword: "camera" },
        { name: "👟 Streetwear", icon: "fa-shoe-prints", keyword: "nike" }
    ];

    const products = [
        { id: 101, title: "Aura Infinity Buds", price: 149, oldPrice: 249, rating: 5, reviews: 342, img: "https://images.unsplash.com/photo-1606220588913-b3aacb4d2f46?auto=format&fit=crop&w=600&q=80", category: "headphones" },
        { id: 102, title: "NovaBook Air M3", price: 1299, oldPrice: 1699, rating: 5, reviews: 124, img: "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=600&q=80", category: "laptop" },
        { id: 103, title: "GalaxySphere Watch", price: 279, oldPrice: 399, rating: 4, reviews: 267, img: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80", category: "watch" },
        { id: 104, title: "Phantom Lens 8K", price: 879, rating: 5, reviews: 89, img: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=600&q=80", category: "camera" },
        { id: 105, title: "Orbit Sneakers", price: 119, oldPrice: 189, rating: 4, reviews: 413, img: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80", category: "nike" },
        { id: 106, title: "Sonic Pro X (Deal)", price: 279, oldPrice: 449, rating: 5, reviews: 990, img: "https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&w=600&q=80", category: "headphones" }
    ];

    let cartItemCount = 0;
    const cartCountSpan = document.getElementById("cartCountDisplay");
    const productsGrid = document.getElementById("productsContainer");
    const categoriesGrid = document.getElementById("categoriesContainer");
    const searchInputMain = document.getElementById("searchInputGlobal");

    function updateCartUI() {
        cartCountSpan.innerText = cartItemCount;
    }

    function addToCart(productId) {
        cartItemCount++;
        updateCartUI();
        const btn = document.querySelector(`.add-cart-btn[data-id='${productId}']`);
        if (btn) {
            const originalText = btn.innerText;
            btn.innerText = "✓ Added";
            setTimeout(() => btn.innerText = originalText, 1000);
        }
        // subtle toast feeling
    }

    function renderProducts(list) {
        productsGrid.innerHTML = "";
        list.forEach(prod => {
            const card = document.createElement("div");
            card.className = "product-card-modern";
            card.innerHTML = `
                <img class="product-img" src="${prod.img}" alt="${prod.title}" loading="lazy">
                <div class="product-details">
                    <h3 style="font-size: 1.25rem;">${prod.title}</h3>
                    <div class="rating-modern">${'★'.repeat(prod.rating)} ${prod.rating < 5 ? '☆' : ''} <span style="color:#94a3b8;">(${prod.reviews})</span></div>
                    <div><span class="price-modern">$${prod.price}</span> ${prod.oldPrice ? `<span class="old-price-modern">$${prod.oldPrice}</span>` : ''}</div>
                    <button class="btn-add add-cart-btn" data-id="${prod.id}"><i class="fas fa-cart-plus"></i> Add to bag</button>
                </div>
            `;
            productsGrid.appendChild(card);
        });
        document.querySelectorAll(".add-cart-btn").forEach(btn => {
            btn.addEventListener("click", (e) => {
                const id = parseInt(btn.dataset.id);
                addToCart(id);
            });
        });
    }

    function filterProductsBySearch(query) {
        if (!query.trim()) {
            renderProducts(products);
            return;
        }
        const filtered = products.filter(p => p.title.toLowerCase().includes(query.toLowerCase()) || p.category.toLowerCase().includes(query.toLowerCase()));
        renderProducts(filtered);
    }

    function renderCategories() {
        categoriesGrid.innerHTML = "";
        categories.forEach(cat => {
            const catEl = document.createElement("div");
            catEl.className = "cat-item";
            catEl.innerHTML = `<div class="cat-icon"><i class="fas ${cat.icon}"></i></div><h4>${cat.name}</h4><p class="text-dim" style="font-size:12px;">shop now</p>`;
            catEl.addEventListener("click", () => {
                searchInputMain.value = cat.keyword;
                filterProductsBySearch(cat.keyword);
                document.getElementById("trending").scrollIntoView({ behavior: "smooth" });
            });
            categoriesGrid.appendChild(catEl);
        });
    }

    // DEAL TIMER (ends in 1 day 8h)
    function startDealTimer() {
        const endTime = new Date().getTime() + (32 * 60 * 60 * 1000); // 32 hours deal
        function updateTimer() {
            const now = new Date().getTime();
            const diff = endTime - now;
            if (diff <= 0) {
                document.getElementById("daysLeft").innerText = "0";
                document.getElementById("hoursLeft").innerText = "00";
                document.getElementById("minutesLeft").innerText = "00";
                document.getElementById("secondsLeft").innerText = "00";
                return;
            }
            const days = Math.floor(diff / (24 * 3600 * 1000));
            const hrs = Math.floor((diff % (86400000)) / 3600000);
            const mins = Math.floor((diff % 3600000) / 60000);
            const secs = Math.floor((diff % 60000) / 1000);
            document.getElementById("daysLeft").innerText = days;
            document.getElementById("hoursLeft").innerText = hrs < 10 ? "0" + hrs : hrs;
            document.getElementById("minutesLeft").innerText = mins < 10 ? "0" + mins : mins;
            document.getElementById("secondsLeft").innerText = secs < 10 ? "0" + secs : secs;
        }
        updateTimer();
        setInterval(updateTimer, 1000);
    }

    // Event listeners
    document.getElementById("exploreTrendingBtn").addEventListener("click", () => {
        document.getElementById("trending").scrollIntoView({ behavior: "smooth" });
    });
    document.getElementById("flashDealBtn").addEventListener("click", () => {
        document.getElementById("deals-sec").scrollIntoView({ behavior: "smooth" });
    });
    document.getElementById("grabDealBtn").addEventListener("click", () => {
        cartItemCount++;
        updateCartUI();
        alert("🔥 Flash deal added to cart! Complete checkout soon.");
    });
    const mobileBtn = document.getElementById("mobileMenuBtn");
    const drawer = document.getElementById("mobileDrawer");
    mobileBtn.addEventListener("click", () => {
        drawer.style.display = drawer.style.display === "none" || drawer.style.display === "" ? "block" : "none";
    });
    searchInputMain.addEventListener("input", (e) => filterProductsBySearch(e.target.value));
    document.getElementById("cartIconBtn").addEventListener("click", () => {
        alert(`Your bag: ${cartItemCount} items. (Demo checkout)`);
    });
    document.getElementById("newsForm").addEventListener("submit", (e) => {
        e.preventDefault();
        const email = document.getElementById("subEmail").value.trim();
        const msgDiv = document.getElementById("newsMsg");
        if (!email.includes("@")) {
            msgDiv.innerHTML = "⚡ Enter a valid cosmic email!";
            msgDiv.style.color = "#f87171";
        } else {
            msgDiv.innerHTML = "✅ Welcome to the cosmos! You'll receive exclusive drops.";
            msgDiv.style.color = "#4ade80";
            document.getElementById("subEmail").value = "";
        }
        setTimeout(() => msgDiv.innerHTML = "", 3000);
    });
    document.getElementById("catNavHint")?.addEventListener("click", (e) => {
        e.preventDefault();
        alert("✨ Click the category cards below to explore instantly ✨");
    });

    // init
    renderCategories();
    renderProducts(products);
    updateCartUI();
    startDealTimer();
</script>
</body>
</html>
