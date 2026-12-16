# De la caída al cierre de una incidencia

![Ejemplo de aviso de caída a los 10 segundos y recuperación a los 25 segundos](../imagenes/incidencias.svg)

Un temporizador de systemd ejecuta el monitor en la máquina web aunque nadie tenga abierto el panel. Comprueba DNS, HTTPS, MySQL y FTP, además de la conectividad de Windows y Linux. Una respuesta de red de un cliente solo demuestra conectividad.

## Ejemplo didáctico de una caída de FTP

| Tiempo | Resultado | Decisión |
|---|---|---|
| 0 s | Correcto | Servicio disponible |
| 5 s | Fallo | Esperar confirmación |
| 10 s | Fallo | Abrir incidencia y enviar un correo |
| 15 s | Fallo | Mantener la incidencia abierta |
| 20 s | Correcto | Esperar segunda muestra |
| 25 s | Correcto | Cerrar incidencia y enviar la recuperación |

Esta secuencia ilustra la lógica del monitor. Los tiempos dependen del momento del fallo respecto al sondeo y de la duración de cada comprobación.

## Diagnóstico

1. Revisar la señal de actividad del monitor, prevista cada cinco minutos. Si falta, comprobar primero la máquina web y el temporizador.
2. Comparar las cinco muestras anteriores y posteriores al evento. Si únicamente falla FTP, revisar inetd y el servicio en la DMZ.
3. Confirmar que la recuperación aparece en el historial y que solo llegaron los dos correos de transición.

El monitor comparte máquina con la web. Una caída completa de esa máquina puede impedir el envío de avisos. Una mejora sería supervisar la señal de actividad desde otro equipo independiente.
