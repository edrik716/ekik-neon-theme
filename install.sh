#!/bin/bash
set -e

echo ">>> EKIK NEON THEME (REAL PANEL INJECT)"

PANEL="/var/www/pterodactyl"
VIEW="$PANEL/resources/views/templates/wrapper.blade.php"
PUBLIC="$PANEL/public"

if [ ! -f "$VIEW" ]; then
  echo "❌ wrapper.blade.php NOT FOUND"
  exit 1
fi

echo "→ Downloading images"
curl -fsSL https://files.catbox.moe/9yuwp3.jpg -o "$PUBLIC/ekik-bg1.jpg"
curl -fsSL https://files.catbox.moe/cjg3lg.jpg -o "$PUBLIC/ekik-bg2.jpg"

echo "→ Writing neon CSS"
cat > "$PUBLIC/ekik-neon.css" <<'EOF'
body {
  background:
    linear-gradient(rgba(0,0,0,.85), rgba(0,0,0,.85)),
    url("/ekik-bg1.jpg"),
    url("/ekik-bg2.jpg");
  background-size: cover;
  background-attachment: fixed;
}

:root {
  --primary: #00ffcc;
  --primary-glow: 0 0 8px #00ffcc;
}

a, button {
  color: #00ffcc !important;
  text-shadow: var(--primary-glow);
}

.bg-gray-200,
.bg-gray-100,
.bg-white {
  background: rgba(0,0,0,.7) !important;
  border: 1px solid #00ffcc;
}

input, select, textarea {
  background: rgba(0,0,0,.6) !important;
  color: #00ffcc !important;
  border: 1px solid #00ffcc;
}
EOF

if ! grep -q ekik-neon.css "$VIEW"; then
  echo "→ Injecting CSS into wrapper.blade.php"
  sed -i '/<head>/a\<link rel="stylesheet" href="/ekik-neon.css">' "$VIEW"
fi

php artisan view:clear
php artisan optimize:clear

echo "✅ INSTALL COMPLETE"
echo "⚠️ HARD REFRESH BROWSER (CTRL + F5)"

