<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Para Wagner 🤍</title>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,500;0,700;1,400&family=Montserrat:wght@300;400;500&display=swap" rel="stylesheet">
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Montserrat', sans-serif;
      background: radial-gradient(circle at top, #fffdfd 0%, #f5ecee 100%);
      color: #4a3b3e;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
      padding: 20px;
    }

    .card {
      background: rgba(255, 255, 255, 0.94);
      border: 1px solid #ead8dc;
      border-radius: 24px;
      box-shadow: 0 15px 40px rgba(130, 88, 96, 0.12);
      max-width: 440px;
      width: 100%;
      padding: 45px 30px;
      text-align: center;
      position: relative;
      z-index: 10;
    }

    .page {
      display: none;
      animation: fadeIn 0.8s ease forwards;
    }

    .page.active {
      display: block;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(12px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .subtitle {
      font-size: 0.75rem;
      letter-spacing: 3px;
      text-transform: uppercase;
      color: #a67c85;
      margin-bottom: 15px;
    }

    h1 {
      font-family: 'Cormorant Garamond', serif;
      font-size: 2.1rem;
      font-weight: 700;
      color: #3d2c2f;
      margin-bottom: 20px;
      line-height: 1.2;
    }

    p {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.35rem;
      line-height: 1.65;
      color: #59464a;
      margin-bottom: 30px;
    }

    .btn-group {
      display: flex;
      gap: 12px;
      justify-content: center;
      flex-wrap: wrap;
    }

    button {
      background: #8c5a64;
      color: #fff;
      border: none;
      padding: 13px 28px;
      border-radius: 50px;
      font-family: 'Montserrat', sans-serif;
      font-size: 0.9rem;
      letter-spacing: 1px;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 5px 15px rgba(140, 90, 100, 0.25);
    }

    button:hover {
      background: #73454f;
      transform: translateY(-2px);
    }

    button.secondary {
      background: transparent;
      color: #8c5a64;
      border: 1px solid #8c5a64;
      box-shadow: none;
    }

    button.secondary:hover {
      background: #f9f1f3;
    }

    .rose-icon {
      font-size: 2.8rem;
      margin-bottom: 15px;
      display: inline-block;
    }

    #roses-container {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 999;
      overflow: hidden;
    }

    .falling-rose {
      position: absolute;
      top: -80px;
      user-select: none;
      animation: fall linear forwards;
    }

    @keyframes fall {
      0% {
        transform: translateY(0) rotate(0deg) translateX(0);
        opacity: 0;
      }
      8% {
        opacity: 1;
      }
      92% {
        opacity: 1;
      }
      100% {
        transform: translateY(112vh) rotate(360deg) translateX(35px);
        opacity: 0;
      }
    }

    .timer-text {
      font-size: 0.85rem;
      color: #a67c85;
      margin-top: 10px;
      font-style: italic;
    }
  </style>
</head>
<body>

  <div id="roses-container"></div>

  <div class="card">
    <div class="page active" id="page1">
      <div class="subtitle">Entrega Especial</div>
      <h1>Para você, Wagner 🤍</h1>
      <p>
        Se eu pudesse transformar em flores tudo o que sinto quando penso em você, este jardim inteiro ainda seria pequeno demais.
      </p>
      <button onclick="nextPage(2)">Continuar</button>
    </div>

    <div class="page" id="page2">
      <div class="subtitle">Página II</div>
      <h1>O teu brilho</h1>
      <p>
        Você tem o dom raro de tornar os meus dias mais leves, mais bonitos e cheios de paz. Estar ao seu lado é o meu lugar favorito no mundo.
      </p>
      <button onclick="nextPage(3)">Continuar</button>
    </div>

    <div class="page" id="page3">
      <div class="subtitle">Página III</div>
      <h1>Um buquê para ti</h1>
      <p>
        Dizem que as rosas brancas simbolizam a pureza, o carinho verdadeiro e a paz. É exatamente isso que você traz para a minha vida.
      </p>
      <button onclick="startRoseRainPage()">Receber meu buquê</button>
    </div>

    <div class="page" id="page4">
      <div class="rose-icon">🤍🌹</div>
      <h1>Para o meu amor...</h1>
      <p>
        Receba cada uma dessas rosas como um abraço apertado e todo o meu carinho.
      </p>
      <div class="timer-text" id="countdown">Aproveite esse momento...</div>
    </div>

    <div class="page" id="page5">
      <div class="subtitle">Me conta</div>
      <h1>Você gostou da surpresa?</h1>
      <p>Fiz cada detalhe pensando em arrancar um sorriso seu.</p>
      <div class="btn-group">
        <button onclick="answerSurprise('Sim')">Sim 🤍</button>
        <button class="secondary" onclick="answerSurprise('Não')">Não</button>
      </div>
    </div>

    <div class="page" id="page6">
      <div class="subtitle" id="answer-feedback">Que alegria!</div>
      <h1>Então vamos finalizar a carta</h1>
      <p>
        Que este pequeno gesto fique guardado no seu coração hoje e sempre, Wagner.
      </p>
      <button onclick="finishLetter()">Finalizar</button>
    </div>

    <div class="page" id="page7">
      <div class="rose-icon">🤍</div>
      <h1>Fim.</h1>
      <p>
        Com todo o meu carinho.<br>
        <em>Para sempre nós.</em>
      </p>
    </div>
  </div>

  <script>
    function nextPage(pageNumber) {
      document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
      document.getElementById('page' + pageNumber).classList.add('active');
    }

    function createRose(color) {
      const container = document.getElementById('roses-container');
      const rose = document.createElement('div');
      rose.classList.add('falling-rose');

      if (color === 'red') {
        rose.innerHTML = `
          <svg width="46" height="46" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M32 58C32 58 30 44 32 34" stroke="#4D784E" stroke-width="3" stroke-linecap="round"/>
            <path d="M32 46C24 44 20 38 22 34C26 34 30 38 32 46Z" fill="#5D8F5E"/>
            <path d="M32 42C40 40 44 34 42 30C38 30 34 34 32 42Z" fill="#5D8F5E"/>
            <circle cx="32" cy="22" r="15" fill="#C9182B" stroke="#8F0D1B" stroke-width="1.5"/>
            <path d="M22 20C22 14.5 26.5 11 32 11C37.5 11 42 14.5 42 20C42 26.5 36.5 31 32 31C27.5 31 22 26.5 22 20Z" fill="#E02438" stroke="#9E1120" stroke-width="1.2"/>
            <path d="M26.5 19C26.5 15.5 28.8 13.5 32 13.5C35.2 13.5 37.5 15.5 37.5 19C37.5 22.5 35.2 24.5 32 24.5C28.8 24.5 26.5 22.5 26.5 19Z" fill="#F23548" stroke="#A81323" stroke-width="1.2"/>
            <path d="M30 18.5C30 17.5 31 16.5 32 16.5C33 16.5 34 17.5 34 18.5C34 19.5 33 20.5 32 20.5" stroke="#7A0915" stroke-width="1.3" stroke-linecap="round"/>
          </svg>
        `;
      } else {
        rose.innerHTML = `
          <svg width="46" height="46" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M32 58C32 58 30 44 32 34" stroke="#6B8E6B" stroke-width="3" stroke-linecap="round"/>
            <path d="M32 46C24 44 20 38 22 34C26 34 30 38 32 46Z" fill="#7DA37D"/>
            <path d="M32 42C40 40 44 34 42 30C38 30 34 34 32 42Z" fill="#7DA37D"/>
            <circle cx="32" cy="22" r="15" fill="#FFFFFF" stroke="#E5D4D8" stroke-width="1.5"/>
            <path d="M22 20C22 14.5 26.5 11 32 11C37.5 11 42 14.5 42 20C42 26.5 36.5 31 32 31C27.5 31 22 26.5 22 20Z" fill="#FCF7F8" stroke="#DEC7CC" stroke-width="1.2"/>
            <path d="M26.5 19C26.5 15.5 28.8 13.5 32 13.5C35.2 13.5 37.5 15.5 37.5 19C37.5 22.5 35.2 24.5 32 24.5C28.8 24.5 26.5 22.5 26.5 19Z" fill="#FFFFFF" stroke="#D4B8BF" stroke-width="1.2"/>
            <path d="M30 18.5C30 17.5 31 16.5 32 16.5C33 16.5 34 17.5 34 18.5C34 19.5 33 20.5 32 20.5" stroke="#C9A6AF" stroke-width="1.3" stroke-linecap="round"/>
          </svg>
        `;
      }

      const startLeft = Math.random() * 100;
      const duration = 2.6 + Math.random() * 2.0;
      const scale = 0.8 + Math.random() * 0.7;

      rose.style.left = startLeft + 'vw';
      rose.style.animationDuration = duration + 's';
      rose.style.transform = `scale(${scale})`;

      container.appendChild(rose);

      setTimeout(() => {
        rose.remove();
      }, duration * 1000);
    }

    function triggerRoseRain(seconds, color, onComplete) {
      for (let i = 0; i < 25; i++) {
        setTimeout(() => createRose(color), Math.random() * 600);
      }

      const interval = setInterval(() => {
        createRose(color);
        createRose(color);
      }, 65);

      setTimeout(() => {
        clearInterval(interval);
        if (onComplete) onComplete();
      }, seconds * 1000);
    }

    function startRoseRainPage() {
      nextPage(4);
      let timeLeft = 15;
      const countdownEl = document.getElementById('countdown');
      countdownEl.textContent = `Chuva de rosas... ${timeLeft}s`;

      const timer = setInterval(() => {
        timeLeft--;
        if (timeLeft > 0) {
          countdownEl.textContent = `Chuva de rosas... ${timeLeft}s`;
        } else {
          clearInterval(timer);
        }
      }, 1000);

      triggerRoseRain(15, 'red', () => {
        nextPage(5);
      });
    }

    function answerSurprise(choice) {
      const feedback = document.getElementById('answer-feedback');
      if (choice === 'Sim') {
        feedback.textContent = 'Que alegria saber disso! 🤍';
      } else {
        feedback.textContent = 'Prometo caprichar ainda mais na próxima! 🤍';
      }
      nextPage(6);
    }

    function finishLetter() {
      nextPage(7);
      triggerRoseRain(12, 'white');
    }
  </script>

</body>
</html>
