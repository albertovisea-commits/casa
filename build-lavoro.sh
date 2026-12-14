#!/bin/sh
# Crea l'app Lavoro (cartella lavoro/) dallo stesso codice dell'app Casa.
# Da rilanciare dopo ogni modifica a index.html.
set -e
cd "$(dirname "$0")"
mkdir -p lavoro
sed -e 's|<html lang="it">|<html lang="it" data-app="lavoro">|' \
    -e 's|<meta name="apple-mobile-web-app-title" content="Casa">|<meta name="apple-mobile-web-app-title" content="Lavoro">|' \
    -e 's|<title>Casa</title>|<title>Lavoro</title>|' \
    index.html > lavoro/index.html
grep -q 'data-app="lavoro"' lavoro/index.html
grep -q '<title>Lavoro</title>' lavoro/index.html
echo "lavoro/index.html aggiornato"
