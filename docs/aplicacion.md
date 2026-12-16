# Aplicación y auditoría

![El navegador consulta la aplicación por HTTPS y PHP verifica el rol antes de acceder a MySQL](../imagenes/consulta.svg)

## Consulta y edición

Tras iniciar sesión, el usuario puede navegar por el listado paginado. El rol de lectura permite consultar registros. El administrador también puede crear, modificar y eliminar entradas, revisar la auditoría y acceder a la vista técnica de monitorización.

Para comprobar los permisos utilizamos un registro temporal. El administrador lo crea, cambia un campo y verifica el nuevo valor al recargar la página. El lector puede ver el cambio. Al intentar acceder por URL a la zona administrativa, debe recibir HTTP 403. Al terminar, el administrador elimina el registro de prueba.

## Dos controles independientes

| Rol | Aplicación | MySQL sobre los datos de negocio |
|---|---|---|
| Lectura | Consulta y listado | SELECT |
| Administración | Alta, consulta, edición y baja | SELECT, INSERT, UPDATE, DELETE |

La aplicación decide qué rutas puede utilizar cada sesión. MySQL limita qué operaciones admite la conexión de cada perfil.

## Investigación de un cambio

Para reconstruir una modificación, se localiza el evento UPDATE y se contrasta con el inicio de sesión y el cierre de sesión. Cuando hay valores anteriores y posteriores, se comprueba qué campo cambió. También se registran intentos de acceso fallidos y las operaciones CREATE y DELETE. Las contraseñas y sus hashes quedan fuera del registro de auditoría.
