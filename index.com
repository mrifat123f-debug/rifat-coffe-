<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Rifat Coffee</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #f5eee5;
      color: #382419;
      text-align: center;
    }
    header {
      background: #382419;
      color: white;
      padding: 30px;
    }
    h1 {
      font-size: 36px;
    }
    .menu {
      padding: 30px;
    }
    .item {
      background: white;
      padding: 20px;
      margin: 15px auto;
      max-width: 350px;
      border-radius: 12px;
    }
    .price {
      color: #95613c;
      font-weight: bold;
    }
  </style>
</head>
<body>

  <header>
    <h1>☕ Rifat Coffee</h1>
    <p>Welcome to our Coffee Shop</p>
  </header>

  <section class="menu">
    <h2>Our Menu</h2>

    <div class="item">
      <h3>Espresso</h3>
      <p class="price">€1.50</p>
    </div>

    <div class="item">
      <h3>Cappuccino</h3>
      <p class="price">€2.00</p>
    </div>

    <div class="item">
      <h3>Latte</h3>
      <p class="price">€2.50</p>
    </div>

  </section>

</body>
</html>
