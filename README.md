# ServeRest QA Automation - Karate DSL

Suite de pruebas automatizadas para la **API de Usuarios de ServeRest** (`https://serverest.dev/`) usando **Karate DSL 1.5.2** y **JUnit 5**.

---

## Requisitos

| Herramienta | Versión mínima |
|-------------|---------------|
| Java (JDK)  | 17+           |
| Maven       | 3.8+          |

---

## Estructura del proyecto

```
src/test/java/
├── karate-config.js                    # Configuración global (baseUrl por entorno)
└── examples/
    ├── ExamplesTest.java               # Runner paralelo principal (todos los módulos)
    ├── helpers/
    │   ├── test-data.js                # Generador de datos de prueba dinámicos
    │   └── create-user.feature         # Helper reutilizable: crea un usuario y retorna su _id
    └── usuarios/
        ├── UsuariosRunner.java         # Runner JUnit5 por feature file
        ├── get-usuarios.feature        # GET  /usuarios
        ├── post-usuarios.feature       # POST /usuarios
        ├── get-usuario-id.feature      # GET  /usuarios/{_id}
        ├── put-usuario-id.feature      # PUT  /usuarios/{_id}
        └── delete-usuario-id.feature   # DELETE /usuarios/{_id}
```

---

## Ejecución

### Todos los tests (en paralelo)
```bash
mvn test
```

### Solo un feature file específico
```bash
mvn test -Dkarate.options="classpath:examples/usuarios/post-usuarios.feature"
```

### Contra entorno local (ServeRest corriendo en localhost:3000)
```bash
mvn test -Dkarate.env=local
```

### Solo escenarios con tag específico
```bash
mvn test -Dkarate.options="--tags @smoke"
```

---

## Variables de entorno (`karate-config.js`)

| Entorno (`-Dkarate.env`) | `baseUrl`                    |
|--------------------------|------------------------------|
| `dev` (por defecto)      | `https://serverest.dev`      |
| `local`                  | `http://localhost:3000`      |

---

## Reporte HTML

Al finalizar la ejecución, se genera automáticamente un reporte en:
```
target/karate-reports/karate-summary.html
```

---

## Cobertura de tests

### Endpoints cubiertos

| Endpoint                  | Escenarios positivos | Escenarios negativos | Total |
|---------------------------|:--------------------:|:--------------------:|:-----:|
| `GET /usuarios`           | 3                    | 1                    | 4     |
| `POST /usuarios`          | 2                    | 6                    | 8     |
| `GET /usuarios/{_id}`     | 2                    | 1                    | 3     |
| `PUT /usuarios/{_id}`     | 2                    | 4                    | 6     |
| `DELETE /usuarios/{_id}`  | 2                    | 1                    | 3     |
| **Total**                 | **11**               | **13**               | **24**|

---

## Estrategia de automatización

### Patrones utilizados

1. **Background por feature**: cada feature declara `url baseUrl` en el `Background`, evitando repetición.
2. **Helper feature reutilizable** (`create-user.feature`): marcado con `@ignore` y llamado con `call read(...)` desde cualquier escenario que necesite un usuario preexistente. Garantiza independencia entre tests.
3. **Generación dinámica de datos** (`test-data.js`): usa timestamp para generar emails únicos en cada ejecución, eliminando colisiones de datos.
4. **Validación de esquemas inline**: uso de los matchers de Karate (`#string`, `#number`, `#array`) para validar la estructura de las respuestas sin dependencias externas.
5. **Tags `@ignore`**: los helpers no se ejecutan como tests directos.
6. **Runner paralelo**: `ExamplesTest.java` ejecuta todos los features en paralelo con `parallel(5)`.

### Casos cubiertos

- Flujo CRUD completo (crear → leer → actualizar → eliminar).
- Validaciones de campos obligatorios (nombre, email, password).
- Validaciones de formato de email.
- Conflictos de email duplicado.
- Comportamiento con IDs inexistentes.
- Verificación de eliminación real (GET post-DELETE).
