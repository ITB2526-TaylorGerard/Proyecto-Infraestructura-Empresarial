# Plan de validación

El equipo documentó 34 casos de prueba. Esta selección resume cómo repetir las comprobaciones principales en un laboratorio propio. Los resultados son criterios de aceptación.

| Caso | Acción | Resultado esperado |
|---|---|---|
| Red | Consultar la configuración de Windows y Linux | La puerta de enlace y el DNS corresponden al router interno |
| DNS | Resolver el nombre de la web desde ambos clientes | Se obtiene la dirección de la DMZ |
| HTTP | Consultar la portada por HTTP | 301 hacia la misma ruta bajo HTTPS |
| TLS | Abrir la web con la CA interna instalada | Certificado válido para el nombre utilizado |
| Datos | Comparar el acceso a MySQL desde la intranet y desde la web | Solo la web puede conectarse a la base de datos |
| Permisos | Abrir la ruta administrativa con perfil lector | 403 y datos sin cambios |
| Auditoría | Crear, editar y borrar un registro temporal | Se distinguen las tres acciones en orden |
| Sesión | Cerrar sesión y volver a una ruta protegida | Se solicita autenticación |
| Incidencias | Interrumpir FTP en el laboratorio y restaurarlo tras la alerta | Una incidencia, dos avisos y recuperación registrada |

## Prueba HTTP desde el cliente

Sustituye el dominio de ejemplo y la ruta al certificado público de tu CA por los del laboratorio.

```bash
curl -I http://web.example.test/
curl --cacert ca-laboratorio.crt -I https://web.example.test/
```

En la primera respuesta revisa el estado y la cabecera Location. En la segunda comprueba que la validación TLS se completa. Si falla, revisa el nombre del certificado, su vigencia y la cadena de confianza.

## Comprobación automática

Para repetir ambas consultas desde la raíz del repositorio, utiliza el [script de verificación](../scripts/verificar-web.sh) con un nombre DNS y el certificado público de la CA.

```bash
sh scripts/verificar-web.sh web.example.test ca-laboratorio.crt
```

El script comprueba que HTTP devuelve un 301 a la portada del mismo nombre por HTTPS. Después valida el certificado y acepta una respuesta 2xx o 3xx, porque la aplicación puede redirigir al inicio de sesión. Esta prueba solo cubre la entrada web. Para verificar los permisos hay que iniciar sesión con cada rol.
