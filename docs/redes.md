# Redes y servicios

![Topología de las seis máquinas del laboratorio](../imagenes/arquitectura.svg)

Los clientes de la intranet consultan el DNS interno del router. Al abrir el sitio por HTTP, NGINX devuelve una redirección 301 a HTTPS. Los clientes confían en la autoridad certificadora interna y validan el nombre del servidor. La conexión admite TLS 1.2 y 1.3.

## Direccionamiento ilustrativo

| Segmento de ejemplo | Máquinas | Función |
|---|---|---|
| Intranet · 192.0.2.0/24 | Router, Windows y Linux | Acceso de los usuarios, DHCP y DNS |
| DMZ · 198.51.100.0/24 | Router, web y FTP | Servicios accesibles desde la intranet |
| Datos · 203.0.113.0/24 | Web (.1) y MySQL (.10) | Consultas de la aplicación |

El router gestiona el tráfico entre intranet y DMZ y la salida mediante NAT. La red de datos queda fuera del router. En el ejemplo de [Netplan](../config/datos.yaml) el servidor MySQL solo tiene una interfaz y carece de puerta de enlace predeterminada.

## Recorrido de una consulta

1. El cliente resuelve el nombre de la web e inicia una sesión HTTPS.
2. NGINX entrega la petición PHP a PHP-FPM mediante un socket local.
3. La aplicación comprueba la sesión y el rol. Si corresponde, abre una conexión distinta hacia MySQL por la interfaz privada.
4. El navegador recibe el resultado a través de HTTPS. El cliente nunca necesita las credenciales de la base de datos.

Para mantener el aislamiento, el servidor web debe tener desactivado el reenvío entre sus interfaces. Una vulnerabilidad en la aplicación seguiría siendo un riesgo, de ahí la separación de permisos en MySQL.

El servicio FTP funciona mediante inetd en otra máquina de la DMZ. FTP clásico transmite datos en claro. Para trasladar este diseño fuera del laboratorio propondría sustituirlo por SFTP.
