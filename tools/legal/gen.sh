#!/bin/sh
# Gera as 3 páginas legais (espanhol) a partir dos corpos em tools/legal/*.body.html
set -e
cd "$(dirname "$0")"
OUT=../../app
for p in privacidad terminos eliminacion-de-datos; do
  case $p in
    privacidad) T="Política de Privacidad" ;;
    terminos) T="Términos de Servicio" ;;
    eliminacion-de-datos) T="Eliminación de Datos del Usuario" ;;
  esac
  mkdir -p "$OUT/$p"
  {
    cat <<EOF
<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$T | Código Divino</title>
<meta name="robots" content="index, follow">
<link rel="icon" href="/favicon.ico">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<style>
:root{--bg:#0a0a0a;--card:#111;--txt:#e9e4d6;--muted:#b9b2a0;--gold:#e8dec1;--line:#2a2a2a}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--txt);font-family:'Inter',sans-serif;line-height:1.7;font-size:16px}
header{border-bottom:1px solid var(--line);padding:18px 16px;text-align:center}
header .brand{color:var(--gold);text-decoration:none;font-family:'Playfair Display',serif;font-size:22px;font-weight:700}
nav{display:flex;flex-wrap:wrap;gap:8px 18px;justify-content:center;margin-top:8px;font-size:14px}
nav a{color:var(--muted);text-decoration:none}
nav a[aria-current]{color:var(--gold);text-decoration:underline}
main{max-width:760px;margin:0 auto;padding:28px 16px 56px}
h1{font-family:'Playfair Display',serif;color:var(--gold);font-size:30px;line-height:1.25;margin:0 0 6px}
.upd{color:var(--muted);font-size:14px;margin:0 0 28px}
h2{color:var(--gold);font-size:19px;margin:32px 0 8px}
p,li{color:var(--txt)}
ul{padding-left:20px}
a{color:var(--gold)}
.box{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:16px 18px;margin:18px 0}
footer{border-top:1px solid var(--line);padding:22px 16px;text-align:center;color:var(--muted);font-size:13px}
</style>
</head>
<body>
<header>
<a class="brand" href="/">Código Divino</a>
<nav>
<a href="/privacidad/"$( [ $p = privacidad ] && echo ' aria-current="page"')>Política de Privacidad</a>
<a href="/terminos/"$( [ $p = terminos ] && echo ' aria-current="page"')>Términos de Servicio</a>
<a href="/eliminacion-de-datos/"$( [ $p = eliminacion-de-datos ] && echo ' aria-current="page"')>Eliminación de Datos</a>
</nav>
</header>
<main>
EOF
    cat "$p.body.html"
    cat <<EOF
</main>
<footer>Código Divino · Jesús nos Guía · jesusnosguia.com</footer>
</body>
</html>
EOF
  } > "$OUT/$p/index.html"
done
echo ok
