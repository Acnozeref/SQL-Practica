# Prácticas de SQL 🐘

> 🚧 **Nota:** Este es un `README` temporal en construcción mientras avanzo con mis ejercicios y apuntes de SQL usando PostgreSQL.

Repositorio personal con prácticas, apuntes y consultas de SQL estructuradas por temas.

---

## 🛠️ Instalación en Arch Linux (y derivadas)

### 1. Instalar PostgreSQL y DBeaver
Actualiza los repositorios e instala el motor de PostgreSQL junto con el cliente visual DBeaver:

```bash
sudo pacman -Syu postgresql dbeaver
```

### 2. Inicializar el clúster de la base de datos
Antes de iniciar el servicio por primera vez, debes inicializar el directorio de datos como usuario `postgres`:

```bash
sudo -iu postgres initdb --locale=C.UTF-8 --encoding=UTF8 -D '/var/lib/postgres/data'
```

---

## ⚙️ Gestión del Servicio (Iniciar / Detener)

Para administrar el servicio de PostgreSQL en segundo plano mediante `systemd`:

* **Iniciar PostgreSQL:**
  ```bash
  sudo systemctl start postgresql
  ```
* **Habilitar al inicio del sistema (opcional):**
  ```bash
  sudo systemctl enable postgresql
  ```
* **Detener / Cerrar PostgreSQL:**
  ```bash
  sudo systemctl stop postgresql
  ```
* **Verificar estado:**
  ```bash
  sudo systemctl status postgresql
  ```

---

## 💻 Uso en Terminal (`psql`) y Creación de Base de Datos

### 1. Entrar a la consola interactiva de PostgreSQL
Accede con el usuario administrador por defecto (`postgres`):

```bash
sudo -iu postgres psql
```

### 2. Crear una base de datos y asignar contraseña
Dentro de la terminal `postgres=#`:

```sql
-- Asignar contraseña al usuario postgres (útil para conectar DBeaver)
ALTER USER postgres WITH PASSWORD 'tu_contraseña';

-- Crear la base de datos para las prácticas
CREATE DATABASE my_sql;
```

### 3. Comandos básicos de navegación en `psql`
* `\l` — Listar todas las bases de datos.
* `\c my_sql` — Conectarse a la base de datos `my_sql`.
* `\dt` — Listar las tablas de la base de datos actual.
* `\d empleados` — Ver la estructura (columnas y tipos) de la tabla `empleados`.
* `\q` — Salir de la terminal `psql`.

---

## 🔌 Conexión desde DBeaver

1. Abre **DBeaver** y haz clic en **Nueva Conexión** (ícono del enchufe con un `+`).
2. Selecciona **PostgreSQL** y presiona *Siguiente*.
3. Configura los parámetros de conexión:
   * **Host:** `localhost`
   * **Port:** `5432`
   * **Database:** `my_sql`
   * **Username:** `postgres`
   * **Password:** *La contraseña que asignaste en el paso anterior*
4. Haz clic en **Probar conexión** (descarga los drivers si te lo solicita) y luego en **Finalizar**.

---

##  Contenido del Repositorio

* **`00_Prologo.sql`**: Configuración inicial del entorno de pruebas mediante la creación de la tabla `empleados` (`id`, `nombre`, `edad`, `puesto`, `salario`) e inserción de 6 registros base para practicar consultas.
* **`01_SELECT.sql`**: Consultas básicas de recuperación de datos, selección de columnas específicas, uso de alias (`AS`) y eliminación de duplicados (`DISTINCT`).
* **`02_WHERE.sql`**: Filtrado de registros mediante condiciones, operadores de comparación (`=`, `>`, `<`, `<>`), operadores lógicos (`AND`, `OR`, `NOT`) y búsqueda de patrones (`LIKE`, `IN`, `BETWEEN`).
