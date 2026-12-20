<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Rifat Coffee</title>
<style>
body {
  margin: 0;
  background: #f5eee5;
  color: #382419;
  font-family: Arial;
  text-align: center;
}
header {
  background: #382419;
  color: white;
  padding: 25px;
}
.item {
  background: white;
  margin: 15px auto;
  padding: 20px;
  max-width: 350px;
  border-radius: 12px;
}
input {
  padding: 12px;
  margin: 8px;
  width: 75%;
}
button {
  background: #25D366;
  color: white;
  border: none;
  padding: 14px 25px;
  border-radius: 8px;
  cursor: pointer;
  font-size: 16px;
}
</style>
</head>
<body>

<header>
<h1>☕ Rifat Coffee</h1>
<p>Welcome to our Coffee Shop</p>
</header>

<h2>Our Menu</h2>

<div class="item">
<h3>Espresso - €1.50</h3>
<input id="espresso" type="number" min="0" value="0">
</div>

<div class="item">
<h3>Cappuccino - €2.00</h3>
<input id="cappuccino" type="number" min="0" value="0">
</div>

<div class="item">
<h3>Latte - €2.50</h3>
<input id="latte" type="number" min="0" value="0">
</div>

<h3>Your Name</h3>
<input id="customer" type="text"
placeholder="Enter your name">

<br><br>
<button onclick="orderNow()">
Order on WhatsApp
</button>

<script>
function orderNow() {
  const name = document.getElementById("customer").value.trim();
  const e = Math.max(0, parseInt(document.getElementById("espresso").value) || 0);
  const c = Math.max(0, parseInt(document.getElementById("cappuccino").value) || 0);
  const l = Math.max(0, parseInt(document.getElementById("latte").value) || 0);

  if (!name || (e + c + l === 0)) {
    alert("Please enter your name and select coffee.");
    return;
  }

  const total = e * 1.5 + c * 2 + l * 2.5;

  let message = "☕ RIFAT COFFEE NEW ORDER\n\n";
  message += "Customer: " + name + "\n";

  if (e) message += "Espresso x " + e + "\n";
  if (c) message += "Cappuccino x " + c + "\n";
  if (l) message += "Latte x " + l + "\n";

  message += "\nTotal: €" + total.toFixed(2);

  const phone = "393927255168";
  window.open(
    "https://wa.me/" + phone + "?text=" + encodeURIComponent(message),
    "_blank"
  );
}
</script>

</body>
</html>
