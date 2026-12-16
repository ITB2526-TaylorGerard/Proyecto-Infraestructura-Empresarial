# Diseño e implementación de una infraestructura empresarial segura

**6 máquinas virtuales · 3 redes internas · IsardVDI**

En este laboratorio de dos personas desplegamos una aplicación de gestión para que el personal de una empresa pudiera consultar y actualizar registros desde Windows y Linux sin acceder directamente a MySQL. Para ello, separamos la intranet, los servicios y la base de datos. El servidor web es la única máquina con una interfaz en la DMZ y otra en la red privada de datos.

```mermaid
flowchart TB
    E[Red exterior] --- R[Router · NAT · Firewall · DNS · DHCP]
    subgraph Intranet
    W[Windows]
    L[Linux]
    end
    W --- R
    L --- R
    subgraph DMZ
    A[NGINX · PHP-FPM · Monitor]
    F[FTP]
    end
    R --- A
    R --- F
    subgraph Backend
    B[(MySQL 8)]
    end
    A -->|TCP 3306| B
    classDef data fill:#113852,color:#fff,stroke:#39bdb0
    class A,B data
```

## Mi participación

Fui el responsable principal de la red, la aplicación web, MySQL, FTP, el cliente Windows, HTTPS y la monitorización. Mi compañero lideró la integración del cliente Linux y yo participé como apoyo. Trabajamos juntos en la integración de los servicios.

## Dos decisiones que probamos

- **Control de acceso.** Un lector puede consultar registros. Si intenta abrir directamente una ruta administrativa, la aplicación devuelve un 403. La cuenta de lectura de MySQL también tiene permisos limitados.
- **Alertas de servicio.** El sistema comprueba los servicios cada cinco segundos y espera dos fallos seguidos antes de abrir una incidencia. Si el fallo continúa, evita repetir el aviso en cada comprobación.

## Recorrido técnico

| Pregunta | Documento |
|---|---|
| ¿Cómo llega una consulta hasta MySQL? | [Redes y servicios](docs/redes.md) |
| ¿Qué puede hacer cada usuario? | [Aplicación y auditoría](docs/aplicacion.md) |
| ¿Cómo comprobamos una caída y su recuperación? | [Operación del monitor](docs/monitor.md) |
| ¿Qué configuraciones utilizamos? | [Ejemplos adaptados](config/README.md) |
| ¿Cómo se comprueba el diseño? | [Plan de validación](pruebas/README.md) |

Esta edición de portfolio describe el laboratorio con nombres y direcciones de ejemplo. Se han excluido los datos de usuarios, las capturas originales, las credenciales y el historial de trabajo. Los ejemplos son parciales y requieren un entorno propio.
