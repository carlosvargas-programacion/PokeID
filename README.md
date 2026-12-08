# Pokémon REST API (Node.js + Express + TypeScript)

API REST que consume datos reales en vivo desde **PokeAPI** y extiende sus capacidades con **CRUD completo** (persistencia local en `data/db.json`) tanto para **Pokémon personalizados / editados** como para **Equipos Pokémon**.

## Requisitos y Ejecución

```bash
# Modo desarrollo (con recarga automática)
npm.cmd run dev

# Compilar TypeScript
npm.cmd run build
```

El servidor corre por defecto en `http://localhost:3000`.

---

## Endpoints Disponibles

### 1. Pokémon (`/api/pokemon`)

- **`GET /api/pokemon`** — Lista Pokémon combinando tus creaciones locales y PokeAPI.
  - Parámetros opcionales: `?limit=10&offset=0&type=electric&customOnly=true`
- **`GET /api/pokemon/:identifier`** — Busca un Pokémon por nombre o ID (tanto oficial como personalizado).
  - Ejemplo: `GET /api/pokemon/pikachu` o `GET /api/pokemon/25`
- **`POST /api/pokemon`** — Crea un nuevo Pokémon personalizado.
  ```json
  {
    "name": "ignisaur",
    "types": ["fire", "dragon"],
    "height": 18,
    "weight": 850,
    "abilities": ["blaze", "levitate"],
    "stats": {
      "hp": 95,
      "attack": 110,
      "defense": 85,
      "specialAttack": 120,
      "specialDefense": 80,
      "speed": 100
    }
  }
  ```
- **`PUT /api/pokemon/:identifier`** — Actualiza un Pokémon personalizado o guarda modificaciones locales sobre un Pokémon oficial de PokeAPI (por ejemplo, subirle las estadísticas a `pikachu`).
- **`DELETE /api/pokemon/:identifier`** — Elimina un Pokémon personalizado o marca como oculto un Pokémon oficial.

---

### 2. Equipos Pokémon (`/api/teams`)

- **`GET /api/teams`** — Lista todos los equipos creados.
- **`GET /api/teams/:id`** — Obtiene un equipo por su ID con el detalle completo de sus Pokémon.
- **`POST /api/teams`** — Crea un nuevo equipo (máximo 6 Pokémon, combinando oficiales de PokeAPI y personalizados).
  ```json
  {
    "name": "Campeones de Kanto",
    "trainer": "Ash",
    "pokemonIdentifiers": ["pikachu", "charizard", "ignisaur", 150]
  }
  ```
- **`PUT /api/teams/:id`** — Actualiza nombre, entrenador o integrantes del equipo.
- **`DELETE /api/teams/:id`** — Elimina un equipo.
