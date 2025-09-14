<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Tỏ Tình Online 💖</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      padding: 0;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      text-align: center;
      background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #fbc2eb, #a6c1ee);
      background-size: 400% 400%;
      animation: gradientBG 15s ease infinite, fadeIn 2s forwards;
      opacity: 0;
    }
    @keyframes fadeIn { to { opacity: 1; } }
    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }
    h1 {
      color: #d6336c;
      font-size: 2.5em;
      animation: floatText 3s ease-in-out infinite;
    }
    @keyframes floatText {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
    #messageBox {
      margin-top: 20px;
      background: rgba(255,255,255,0.8);
      padding: 20px;
      border-radius: 16px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.2);
      font-size: 1.3em;
      animation: popIn 1s ease forwards;
    }
    @keyframes popIn {
      from { transform: scale(0.8); opacity: 0; }
      to { transform: scale(1); opacity: 1; }
    }
    button {
      margin: 10px;
      padding: 12px 24px;
      font-size: 1.1em;
      border-radius: 12px;
      border: none;
      cursor: pointer;
      transition: 0.3s;
    }
    #yesBtn {
      background: #ff6b81;
      color: white;
    }
    #yesBtn:hover { background: #d6336c; }
    #noBtn {
      background: #6c757d;
      color: white;
    }
    #noBtn:hover { background: #495057; }
    .hearts {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      overflow: hidden;
    }
    .heart {
      position: absolute;
      color: red;
      font-size: 20px;
      animation: float 6s linear infinite;
    }
    @keyframes float {
      from { transform: translateY(100vh) scale(1); opacity: 1; }
      to { transform: translateY(-10vh) scale(1.5); opacity: 0; }
    }
    @keyframes shake {
      0% { transform: translate(0, 0); }
      25% { transform: translate(-5px, 0); }
      50% { transform: translate(5px, 0); }
      75% { transform: translate(-5px, 0); }
      100% { transform: translate(0, 0); }
    }
  </style>
</head>
<body>
  <h1>💌 Lời tỏ tình dành cho bạn 💌</h1>
  <div id="messageBox"></div>
  <button id="yesBtn">Đồng ý ❤️</button>
  <button id="noBtn">Không đồng ý 💔</button>
  <div class="hearts" id="hearts"></div>

  <!-- Confetti -->
  <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>
  <!-- EmailJS -->
  <script src="https://cdn.jsdelivr.net/npm/emailjs-com@2/dist/email.min.js"></script>
  <script>
    (function() {
      // TODO: thay bằng public key EmailJS của bạn
      emailjs.init("YOUR_PUBLIC_KEY");
    })();

    const params = new URLSearchParams(window.location.search);
    const senderEmail = params.get("email");
    const name = params.get("name");
    const msg = params.get("msg");
    document.getElementById("messageBox").innerHTML = `<strong>${name} ơi 💖</strong><br>${msg}`;

    const heartsContainer = document.getElementById('hearts');

    function sendResponse(response) {
      if (!senderEmail) {
        alert("Không có email để gửi thông báo!");
        return;
      }
      emailjs.send("YOUR_SERVICE_ID","YOUR_TEMPLATE_ID",{
        to_email: senderEmail,
        lover_name: name,
        response: response
      })
      .then(() => {
        alert("Cảm ơn bạn đã trả lời! 💌");
      }, (err) => {
        alert("Lỗi gửi email: " + JSON.stringify(err));
      });
    }

    function showHearts() {
      for (let i = 0; i < 20; i++) {
        let heart = document.createElement('div');
        heart.classList.add('heart');
        heart.innerHTML = '❤';
        heart.style.left = Math.random() * 100 + 'vw';
        heart.style.fontSize = Math.random() * 20 + 10 + 'px';
        heart.style.animationDuration = (Math.random() * 3 + 3) + 's';
        heartsContainer.appendChild(heart);
        setTimeout(() => { heart.remove(); }, 6000);
      }
    }

    document.getElementById("yesBtn").onclick = () => {
      showHearts();
      confetti({ particleCount: 200, spread: 120, origin: { y: 0.6 } });
      sendResponse("Đồng ý ❤️");
    };

    document.getElementById("noBtn").onclick = () => {
      document.body.style.animation = "shake 0.5s";
      setTimeout(() => { document.body.style.animation = ""; }, 500);
      sendResponse("Không đồng ý 💔");
    };
  </script>
</body>
</html>
