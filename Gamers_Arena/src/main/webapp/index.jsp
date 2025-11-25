<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Gamers Arena - Player Registration</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    @keyframes neonGlow {
      0%, 100% { text-shadow: 0 0 10px #00ff88, 0 0 20px #00ff88, 0 0 30px #00ff88; }
      50% { text-shadow: 0 0 20px #00ff88, 0 0 30px #00ff88, 0 0 40px #00ff88, 0 0 50px #00ff88; }
    }

    @keyframes float {
      0%, 100% { transform: translateY(0px); }
      50% { transform: translateY(-10px); }
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(-45deg, #0a0e27, #1a1a2e, #16213e, #0f3460);
      background-size: 400% 400%;
      animation: gradientShift 15s ease infinite;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
      position: relative;
      overflow: hidden;
    }

    body::before {
      content: '';
      position: absolute;
      width: 200%;
      height: 200%;
      background-image:
        radial-gradient(circle, rgba(0, 255, 136, 0.1) 1px, transparent 1px),
        radial-gradient(circle, rgba(255, 0, 255, 0.1) 1px, transparent 1px);
      background-size: 50px 50px, 80px 80px;
      background-position: 0 0, 40px 40px;
      animation: float 20s linear infinite;
    }

    .container {
      background: rgba(20, 20, 40, 0.9);
      border-radius: 25px;
      box-shadow: 0 0 50px rgba(0, 255, 136, 0.3), 0 0 100px rgba(255, 0, 255, 0.2);
      padding: 40px;
      max-width: 500px;
      width: 100%;
      position: relative;
      border: 2px solid rgba(0, 255, 136, 0.3);
      animation: slideIn 0.5s ease-out;
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(-30px) scale(0.9);
      }
      to {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .container::before,
    .container::after {
      content: '';
      position: absolute;
      width: 20px;
      height: 20px;
      border: 3px solid #00ff88;
    }

    .container::before {
      top: 10px;
      left: 10px;
      border-right: none;
      border-bottom: none;
    }

    .container::after {
      bottom: 10px;
      right: 10px;
      border-left: none;
      border-top: none;
    }

    .header {
      text-align: center;
      margin-bottom: 30px;
    }

    .header h2 {
      color: #00ff88;
      font-size: 32px;
      margin-bottom: 10px;
      font-weight: 800;
      text-transform: uppercase;
      letter-spacing: 3px;
      animation: neonGlow 2s ease-in-out infinite;
    }

    .header p {
      color: #ff00ff;
      font-size: 14px;
      font-weight: 600;
      letter-spacing: 2px;
      text-transform: uppercase;
    }

    .error-message {
      background: rgba(255, 0, 100, 0.2);
      color: #ff0064;
      padding: 12px;
      border-radius: 8px;
      margin-bottom: 20px;
      text-align: center;
      font-weight: 700;
      border: 1px solid rgba(255, 0, 100, 0.4);
      text-transform: uppercase;
      letter-spacing: 1px;
      box-shadow: 0 0 20px rgba(255, 0, 100, 0.3);
    }

    .form-group {
      margin-bottom: 20px;
    }

    label {
      display: block;
      color: #00ff88;
      font-weight: 700;
      margin-bottom: 8px;
      font-size: 14px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 14px 18px;
      border: 2px solid rgba(0, 255, 136, 0.4);
      border-radius: 12px;
      font-size: 14px;
      transition: all 0.3s ease;
      background: rgba(255, 255, 255, 0.05);
      color: #ffffff;
      font-weight: 500;
    }

    input::placeholder {
      color: rgba(255, 255, 255, 0.4);
    }

    input:focus {
      outline: none;
      border-color: #00ff88;
      background: rgba(0, 255, 136, 0.1);
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.3), inset 0 0 20px rgba(0, 255, 136, 0.1);
      transform: translateY(-2px);
    }

    .buttons {
      display: flex;
      gap: 15px;
      margin-top: 30px;
    }

    input[type="submit"],
    input[type="reset"] {
      flex: 1;
      padding: 14px 20px;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      text-transform: uppercase;
      letter-spacing: 2px;
      position: relative;
      overflow: hidden;
    }

    input[type="submit"] {
      background: linear-gradient(135deg, #00ff88, #00cc6a);
      color: #0a0e27;
      border: 2px solid #00ff88;
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.5);
    }

    input[type="submit"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 0 30px rgba(0, 255, 136, 0.8), 0 5px 25px rgba(0, 255, 136, 0.4);
      background: linear-gradient(135deg, #00ffaa, #00ff88);
    }

    input[type="submit"]:active {
      transform: translateY(-1px);
    }

    input[type="reset"] {
      background: linear-gradient(135deg, #ff00ff, #cc00cc);
      color: #ffffff;
      border: 2px solid #ff00ff;
      box-shadow: 0 0 20px rgba(255, 0, 255, 0.5);
    }

    input[type="reset"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 0 30px rgba(255, 0, 255, 0.8), 0 5px 25px rgba(255, 0, 255, 0.4);
      background: linear-gradient(135deg, #ff33ff, #ff00ff);
    }

    .footer-links {
      text-align: center;
      margin-top: 25px;
      padding-top: 25px;
      border-top: 2px solid rgba(0, 255, 136, 0.2);
    }

    .footer-links a {
      color: #00ff88;
      text-decoration: none;
      font-size: 14px;
      font-weight: 600;
      transition: all 0.3s ease;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .footer-links a:hover {
      color: #ff00ff;
      text-shadow: 0 0 10px #ff00ff;
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h2>Gamers Arena</h2>
      <p>Join the Gaming Community</p>
    </div>

    <%
    String error = request.getParameter("error");
    if("failed".equals(error)) {
    %>
        <div class="error-message">
            Registration Failed! Try Again
        </div>
    <%
    }
    %>

    <form name="f1" method="post" action="reg.jsp">
      <div class="form-group">
        <label for="playerName">Gamer Tag *</label>
        <input type="text" id="playerName" name="t1" placeholder="Enter your epic gamer tag" required>
      </div>

      <div class="form-group">
        <label for="mobile">Mobile Number *</label>
        <input type="text" id="mobile" name="t2" placeholder="10-digit number" pattern="[0-9]{10}" required>
      </div>

      <div class="form-group">
        <label for="address">Address *</label>
        <input type="text" id="address" name="t3" placeholder="Your location" required>
      </div>

      <div class="form-group">
        <label for="password">Password *</label>
        <input type="password" id="password" name="t4" placeholder="Create strong password" minlength="6" required>
      </div>

      <div class="buttons">
        <input type="submit" value="Join Arena">
        <input type="reset" value="Reset">
      </div>
    </form>

    <div class="footer-links">
      <a href="login.jsp">Already a Gamer? Login</a>
    </div>
  </div>
</body>
</html>