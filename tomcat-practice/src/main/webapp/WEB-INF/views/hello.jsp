<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hello JSP</title>
    <style>
        :root {
            --bg: #0f172a;
            --panel: #111827;
            --text: #e5e7eb;
            --muted: #94a3b8;
            --accent: #38bdf8;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            background: radial-gradient(circle at top, #1e293b 0, var(--bg) 60%);
            color: var(--text);
            display: grid;
            place-items: center;
            padding: 24px;
        }

        .panel {
            width: min(100%, 720px);
            background: rgba(17, 24, 39, 0.92);
            border: 1px solid rgba(148, 163, 184, 0.2);
            border-radius: 24px;
            padding: 36px;
            box-shadow: 0 24px 60px rgba(2, 6, 23, 0.45);
        }

        h1 {
            margin-top: 0;
            font-size: clamp(2rem, 5vw, 3.5rem);
        }

        .name {
            color: var(--accent);
        }

        p {
            color: var(--muted);
            line-height: 1.7;
        }

        a {
            color: var(--accent);
            text-decoration: none;
            font-weight: 700;
        }
    </style>
</head>
<body>
    <main class="panel">
        <h1>Hello, <span class="name">${name}</span></h1>
        <p>The servlet read your request parameter, placed it in the request, and forwarded here with JSP.</p>
        <p><a href="${pageContext.request.contextPath}/index.jsp">Back to the form</a></p>
    </main>
</body>
</html>