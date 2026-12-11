<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Meesho Style Storefront</title>
  <style>
    :root {
      --meesho-pink: #f43397;
      --meesho-dark: #222222;
      --border-light: #e5e5e5;
      --bg-soft: #f9f9f9;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: system-ui, -apple-system, sans-serif;
    }

    body {
      background: #ffffff;
      color: var(--meesho-dark);
    }

    /* Header & Search */
    header {
      position: sticky;
      top: 0;
      background: #ffffff;
      border-bottom: 1px solid var(--border-light);
      padding: 12px 24px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      z-index: 10;
    }

    .logo {
      font-size: 1.6rem;
      font-weight: 800;
      color: var(--meesho-pink);
      text-decoration: none;
      letter-spacing: -0.5px;
    }

    .search-box {
      flex: 1;
      max-width: 460px;
      display: flex;
      border: 1px solid #999;
      border-radius: 4px;
      overflow: hidden;
    }

    .search-box input {
      width: 100%;
      padding: 8px 12px;
      border: none;
      outline: none;
      font-size: 0.95rem;
    }

    .nav-actions {
      display: flex;
      align-items: center;
      gap: 20px;
      font-size: 0.95rem;
      font-weight: 500;
    }

    .cart-btn {
      background: var(--meesho-pink);
      color: #fff;
      border: none;
      padding: 8px 14px;
      border-radius: 4px;
      cursor: pointer;
      font-weight: 600;
    }

    /* Category Bar */
    .categories {
      display: flex;
      gap: 20px;
      padding: 12px 24px;
      border-bottom: 1px solid var(--border-light);
      overflow-x: auto;
      background: var(--bg-soft);
    }

    .cat-btn {
      background: none;
      border: none;
      font-size: 0.9rem;
      font-weight: 500;
      cursor: pointer;
      white-space: nowrap;
      padding-bottom: 4px;
      border-bottom: 2px solid transparent;
    }

    .cat-btn.active,
    .cat-btn:hover {
      color: var(--meesho-pink);
      border-bottom-color: var(--meesho-pink);
    }

    /* Main Products Section */
    main {
      max-width: 1200px;
      margin: 24px auto;
      padding: 0 24px;
    }

    h2 {
      margin-bottom: 16px;
      font-size: 1.25rem;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 20px;
    }

    .card {
      border: 1px solid var(--border-light);
      border-radius: 8px;
      padding: 12px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 10px;
      background: #fff;
    }

    .card img {
      width: 100%;
      height: 180px;
      object-fit: cover;
      border-radius: 6px;
      background: var(--bg-soft);
    }

    .title {
      font-size: 0.95rem;
      font-weight: 500;
      color: #333;
    }

    .price-row {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .price {
      font-size: 1.1rem;
      font-weight: 700;
    }

    .delivery {
      font-size: 0.78rem;
      background: #f2f2f2;
      padding: 2px 8px;
      border-radius: 999px;
      width: fit-content;
      color: #555;
    }

    .add-btn {
      width: 100%;
      padding: 8px;
      border: 1px solid var(--meesho-pink);
      background: #fff;
      color: var(--meesho-pink);
      border-radius: 4px;
      font-weight: 600;
      cursor: pointer;
    }

    .add-btn:hover {
      background: var(--meesho-pink);
      color: #fff;
    }
  </style>
</head>
<body>
  <header>
    <a href="#" class="logo">meesho</a>
    <div class="search-box">
      <input
        id="searchInput"
        type="text"
        placeholder="Try Saree, Kurti, or Search by Product Code"
      />
    </div>
    <div class="nav-actions">
      <span>Become a Supplier</span>
      <button class="cart-btn" id="cartBtn">Cart (0)</button>
    </div>
  </header>

  <nav class="categories" id="categoryBar">
    <button class="cat-btn active" data-cat="All">All</button>
    <button class="cat-btn" data-cat="Women Ethnic">Women Ethnic</button>
    <button class="cat-btn" data-cat="Men">Men</button>
    <button class="cat-btn" data-cat="Home & Kitchen">Home & Kitchen</button>
    <button class="cat-btn" data-cat="Electronics">Electronics</button>
  </nav>

  <main>
    <h2>Products For You</h2>
    <div class="grid" id="productGrid"></div>
  </main>

  <script>
    const products = [
      {
        id: 1,
        title: "Floral Printed Georgette Kurti",
        category: "Women Ethnic",
        price: 349,
        delivery: "Free Delivery",
        img: "https://placeholder.com"
      },
      {
        id: 2,
        title: "Men's Cotton Casual Shirt",
        category: "Men",
        price: 429,
        delivery: "Free Delivery",
        img: "https://placeholder.com"
      },
      {
        id: 3,
        title: "Stainless Steel Masala Box",
        category: "Home & Kitchen",
        price: 279,
        delivery: "Free Delivery",
        img: "https://placeholder.com"
      },
      {
        id: 4,
        title: "Wireless Bluetooth Neckband",
        category: "Electronics",
        price: 599,
        delivery: "Free Delivery",
        img: "https://placeholder.com"
      }
    ];

    let selectedCategory = "All";
    let searchQuery = "";
    let cartCount = 0;

    const gridEl = document.getElementById("productGrid");
    const cartBtnEl = document.getElementById("cartBtn");
    const searchInputEl = document.getElementById("searchInput");
    const categoryBarEl = document.getElementById("categoryBar");

    function renderProducts() {
      const filtered = products.filter((item) => {
        const matchesCat =
          selectedCategory === "All" || item.category === selectedCategory;
        const matchesQuery = item.title
          .toLowerCase()
          .includes(searchQuery.trim().toLowerCase());
        return matchesCat && matchesQuery;
      });

      if (filtered.length === 0) {
        gridEl.innerHTML = "<p>No matching products found.</p>";
        return;
      }

      gridEl.innerHTML = filtered
        .map(
          (item) => `
          <article class="card">
            <img src="${item.img}" alt="${item.title}" />
            <div class="title">${item.title}</div>
            <div class="price-row">
              <span class="price">₹${item.price}</span>
            </div>
            <span class="delivery">${item.delivery}</span>
            <button class="add-btn" onclick="addToCart()">Add to Cart</button>
          </article>
        `
        )
        .join("");
    }

    function addToCart() {
      cartCount += 1;
      cartBtnEl.textContent = `Cart (${cartCount})`;
    }

    searchInputEl.addEventListener("input", (e) => {
      searchQuery = e.target.value;
      renderProducts();
    });

    categoryBarEl.addEventListener("click", (e) => {
      if (!e.target.matches(".cat-btn")) return;
      document
        .querySelectorAll(".cat-btn")
        .forEach((btn) => btn.classList.remove("active"));
      e.target.classList.add("active");
      selectedCategory = e.target.dataset.cat;
      renderProducts();
    });

    renderProducts();
  </script>
</body>
</html>

