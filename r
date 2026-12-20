
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>I Love You R ❤️</title>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  height: 100vh;
  overflow: hidden;
  background: linear-gradient(135deg, #170018, #65002f, #ff1744);
  display: flex;
  justify-content: center;
  align-items: center;
  font-family: Georgia, serif;
  color: white;
}

.container {
  text-align: center;
  z-index: 2;
  padding: 25px;
}

h1 {
  font-size: clamp(35px, 9vw, 65px);
  color: #fff;
  text-shadow: 0 0 15px #ff1744,
               0 0 35px #ff4081;
  animation: heartbeat 1.3s infinite;
}

p {
  font-size: 22px;
  margin-top: 25px;
  color: #ffd6e5;
  letter-spacing: 2px;
}

.heart {
  position: absolute;
  bottom: -30px;
  animation: float 7s linear infinite;
  opacity: 0.8;
}

@keyframes heartbeat {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.12); }
}

@keyframes float {
  0% {
    transform: translateY(0) rotate(0deg);
    opacity: 0;
  }
  20% { opacity: 1; }
  100% {
    transform: translateY(-110vh) rotate(360deg);
    opacity: 0;
  }
}

button {
  margin-top: 35px;
  padding: 14px 30px;
  border: none;
  border-radius: 30px;
  background: #ff1744;
  color: white;
  font-size: 18px;
  cursor: pointer;
  box-shadow: 0 0 20px #ff1744;
}

button:hover {
  background: #ff4081;
  transform: scale(1.1);
}

#message {
  margin-top: 25px;
  font-size: 24px;
  display: none;
  animation: heartbeat 1s infinite;
}
</style>
</head>

<body>

<div class="container">
  <h1>I LOVE YOU R ❤️</h1>
  <p>You are my favorite person 🌹</p>

  <button onclick="showLove()">
    Click Me ❤️
  </button>

  <div id="message">
    Forever & Always ❤️🥹
  </div>
</div>

<script>
function createHeart() {
  const heart = document.createElement("div");
  heart.className = "heart";
  heart.innerHTML = ["❤️","💕","💗","💖","🌹","💘"]
    [Math.floor(Math.random() * 6)];

  heart.style.left = Math.random() * 100 + "vw";
  heart.style.fontSize = (20 + Math.random() * 30) + "px";
  heart.style.animationDuration = (4 + Math.random() * 5) + "s";

  document.body.appendChild(heart);

  setTimeout(() => heart.remove(), 9000);
}

setInterval(createHeart, 250);

function showLove() {
  document.getElementById("message").style.display = "block";
}
</script>

</body>
</html>
