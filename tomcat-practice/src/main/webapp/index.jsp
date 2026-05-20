<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Tomcat Practice</title>
    <style>
      :root {
        color-scheme: light;
        --bg: #f4efe6;
        --panel: #ffffff;
        --text: #1f2933;
        --muted: #5f6b7a;
        --accent: #0f766e;
        --accent-soft: #d9f0ed;
        --border: #d8e0e6;
      }

      * {
        box-sizing: border-box;
      }

      body {
        margin: 0;
        min-height: 100vh;
        font-family: Arial, Helvetica, sans-serif;
        color: var(--text);
        background: radial-gradient(
          circle at top,
          #fff 0,
          var(--bg) 55%,
          #e7ebf0 100%
        );
        display: grid;
        place-items: center;
        padding: 24px;
      }

      .card {
        width: min(100%, 640px);
        background: var(--panel);
        border: 1px solid var(--border);
        border-radius: 20px;
        padding: 32px;
        box-shadow: 0 20px 45px rgba(31, 41, 51, 0.12);
      }

      h1 {
        margin-top: 0;
        font-size: clamp(2rem, 4vw, 3rem);
      }

      p {
        line-height: 1.6;
        color: var(--muted);
      }

      form {
        display: grid;
        gap: 12px;
        margin-top: 24px;
      }

      label {
        font-weight: 700;
      }

      input {
        width: 100%;
        border: 1px solid var(--border);
        border-radius: 12px;
        padding: 14px 16px;
        font-size: 1rem;
      }

      button {
        width: fit-content;
        border: 0;
        border-radius: 999px;
        padding: 12px 18px;
        background: var(--accent);
        color: #fff;
        font-weight: 700;
        cursor: pointer;
      }

      .hint {
        margin-top: 18px;
        padding: 12px 14px;
        border-radius: 12px;
        background: var(--accent-soft);
        color: var(--text);
      }
    </style>
  </head>
  <body>
    <main class="card">
      <h1>Servlet and JSP Practice</h1>
      <p>
        This starter shows a servlet receiving request data and forwarding to a
        JSP view.
      </p>

      <form action="${pageContext.request.contextPath}/hello" method="get">
        <label for="name">Your name</label>
        <input
          id="name"
          name="name"
          type="text"
          placeholder="Type a name and submit"
        />
        <button type="submit">Send to servlet</button>
      </form>

      <div class="hint">
        Try <strong>/hello</strong> directly for the default JSP response.
      </div>

      <form action="${pageContext.request.contextPath}/demo" method="get">
        <label for="first">Demo practice: add two numbers</label>
        <input
          id="first"
          name="first"
          type="number"
          placeholder="First number"
        />
        <input name="second" type="number" placeholder="Second number" />
        <button type="submit">Calculate sum</button>
      </form>

      <div class="hint">
        This demo sends two values to <strong>/demo</strong>, where the servlet
        calculates the sum and forwards to a JSP.
      </div>
    </main>
  </body>
</html>
