#!/bin/sh
# Comprueba la redirección y la confianza TLS del sitio de laboratorio.
set -eu
if [ "$#" -ne 2 ] || [ ! -r "$2" ]; then
    echo "Uso: sh $0 nombre-dns certificado-ca.crt" >&2
    exit 2
fi
case "$1" in
    ''|*[!a-zA-Z0-9.-]*|-*) echo "Nombre DNS incorrecto" >&2; exit 2 ;;
esac
consultar() {
    curl --silent --show-error --head --max-time 10 --output /dev/null "$@"
}
resultado=$(consultar --write-out '%{http_code} %{redirect_url}' "http://$1/")
if [ "$resultado" != "301 https://$1/" ]; then
    echo "Redirección inesperada: $resultado" >&2
    exit 1
fi
echo "HTTP 301 hacia la portada HTTPS"
codigo=$(consultar --cacert "$2" --write-out '%{http_code}' "https://$1/")
echo "Certificado validado. Respuesta HTTPS $codigo"
case "$codigo" in
    2??|3??) exit 0 ;;
    *) exit 1 ;;
esac
