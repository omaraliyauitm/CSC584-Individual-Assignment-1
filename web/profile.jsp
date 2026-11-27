<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${name} — Student Profile</title>
    <style>
        :root {
            --bg-dark: #0f172a;
            --card-bg: #1e293b;
            --box-bg: #0f172a;
            --border-color: #334155;
            --accent: #6366f1;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background-color: var(--bg-dark);
            background-image: 
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.15) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(168, 85, 247, 0.15) 0px, transparent 50%);
            color: var(--text-main);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 24px;
        }

        .card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 22px;
            overflow: hidden;
            width: 100%;
            max-width: 560px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        .banner {
            height: 110px;
            background: linear-gradient(120deg, #4f46e5, #9333ea, #ec4899);
        }

        .content {
            padding: 0 36px 36px 36px;
        }

        .avatar-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-top: -42px;
            margin-bottom: 20px;
        }

        .avatar {
            width: 84px;
            height: 84px;
            border-radius: 20px;
            background: var(--bg-dark);
            border: 4px solid var(--card-bg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 700;
            color: #a5b4fc;
            text-transform: uppercase;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.3);
        }

        .id-pill {
            background: rgba(99, 102, 241, 0.15);
            border: 1px solid rgba(99, 102, 241, 0.3);
            color: #a5b4fc;
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 13px;
            font-weight: 600;
            font-family: monospace;
        }

        h1 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .programme {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 24px;
        }

        .bento-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 14px;
        }

        .bento-box {
            background: var(--box-bg);
            border: 1px solid var(--border-color);
            border-radius: 14px;
            padding: 16px;
        }

        .bento-full {
            grid-column: 1 / -1;
        }

        .box-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            font-weight: 600;
            margin-bottom: 6px;
        }

        .box-value {
            font-size: 14px;
            color: var(--text-main);
            word-break: break-word;
            line-height: 1.5;
        }

        .actions {
            margin-top: 24px;
            display: flex;
            justify-content: flex-end;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: #cbd5e1;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            padding: 10px 18px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border-color);
            transition: all 0.2s ease;
        }

        .back-link:hover {
            background: rgba(255, 255, 255, 0.1);
            color: white;
        }

        @media (max-width: 500px) {
            .bento-grid {
                grid-template-columns: 1fr;
            }
            .content {
                padding: 0 24px 24px 24px;
            }
        }
    </style>
</head>
<body>

<div class="card">
    <div class="banner"></div>
    <div class="content">
        <div class="avatar-row">
            <div class="avatar">
                ${not empty name ? name.substring(0, 1) : 'S'}
            </div>
            <div class="id-pill">ID: ${studentId}</div>
        </div>

        <h1>${name}</h1>
        <div class="programme">${programme}</div>

        <div class="bento-grid">
            <div class="bento-box">
                <div class="box-label">Email Address</div>
                <div class="box-value">${email}</div>
            </div>

            <div class="bento-box">
                <div class="box-label">Hobbies & Interests</div>
                <div class="box-value">${hobbies}</div>
            </div>

            <div class="bento-box bento-full">
                <div class="box-label">Self-Introduction</div>
                <div class="box-value">${intro}</div>
            </div>
        </div>

        <div class="actions">
            <a href="index.html" class="back-link">← Back to Form</a>
        </div>
    </div>
</div>

</body>
</html>
