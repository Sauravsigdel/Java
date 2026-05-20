<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Demo JSP</title>
    <style>
        :root {
            --bg: #111827;
            --panel: #1f2937;
            --text: #f9fafb;
            --muted: #cbd5e1;
            --accent: #f59e0b;
            --border: rgba(255, 255, 255, 0.12);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            background: radial-gradient(circle at top, #334155 0, var(--bg) 55%, #0f172a 100%);
            color: var(--text);
            display: grid;
            place-items: center;
            padding: 24px;
        }

        .panel {
            width: min(100%, 720px);
            background: rgba(31, 41, 55, 0.95);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 32px;
            box-shadow: 0 24px 60px rgba(15, 23, 42, 0.5);
        }

        h1 {
            margin-top: 0;
            font-size: clamp(2rem, 4vw, 3rem);
        }

        .value {
            color: var(--accent);
            font-weight: 700;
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
        <h1>Demo Sum Result</h1>
        <p>First number: <span class="value">${first}</span></p>
        <p>Second number: <span class="value">${second}</span></p>
        <p>Sum from servlet: <span class="value">${sum}</span></p>
        <p><a href="${pageContext.request.contextPath}/index.jsp">Back to the practice form</a></p>
    </main>
</body>
</html>
