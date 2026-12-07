#!/bin/zsh
# Sube el reenvío de rosamemima.com a GitHub (repositorio público) y enciende GitHub Pages con el dominio.
# Lo lanza Virginia con doble clic: el freno de subidas no deja a Claude publicar webs.
cd "$(dirname "$0")" || exit 1
echo "1/3 Creando el repositorio público virgimasa/rosamemima-com y subiendo la página..."
gh repo create virgimasa/rosamemima-com --public --source . --push --description "Reenvío de rosamemima.com (GitHub Pages)" || { echo "Falló al crear o subir. Copia este texto a Claude."; read; exit 1; }
echo "2/3 Encendiendo GitHub Pages..."
gh api -X POST repos/virgimasa/rosamemima-com/pages -f "source[branch]=main" -f "source[path]=/" >/dev/null || { echo "Falló al encender Pages. Copia este texto a Claude."; read; exit 1; }
echo "3/3 Poniendo el dominio rosamemima.com..."
gh api -X PUT repos/virgimasa/rosamemima-com/pages -f cname=rosamemima.com >/dev/null || { echo "Falló al poner el dominio. Copia este texto a Claude."; read; exit 1; }
echo ""
echo "Hecho. Puedes cerrar esta ventana y decírselo a Claude."
read
