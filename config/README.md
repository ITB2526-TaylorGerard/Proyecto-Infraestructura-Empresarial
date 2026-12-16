# Configuración de referencia

Estos fragmentos recrean las decisiones del laboratorio con valores ficticios. Antes de aplicarlos, adapta las interfaces, las rutas y los nombres a tu entorno.

- [Red de MySQL](datos.yaml). Asigna la dirección privada a la interfaz de datos. Verifica el nombre con `ip link` y revisa la configuración con `netplan generate`.
- [Salida mediante NAT](nat.txt). Ejemplo de regla para la intranet dentro de la tabla nat de UFW. Sustituye wan0 por la interfaz exterior. El reenvío y las políticas de filtrado se configuran aparte.
- [NGINX](web.conf). El bloque HTTP redirige al nombre canónico. El bloque TLS requiere un certificado propio y PHP-FPM. Comprueba las rutas y ejecuta `nginx -t` antes de recargar.
- [Temporizador](monitor.timer). Requiere una unidad monitor.service con el programa de comprobación. La precisión del temporizador y el tiempo de ejecución pueden afectar al intervalo real.

El proyecto público no incluye máquinas virtuales, certificados, datos de negocio ni un instalador automático.
