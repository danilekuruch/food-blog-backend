BEGIN TRANSACTION;

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS measures
(
    measure_id   INTEGER PRIMARY KEY,
    measure_name TEXT UNIQUE
);
INSERT OR IGNORE INTO measures (measure_name)
VALUES ("ml"),
       ("g"),
       ("l"),
       ("cup"),
       ("tbsp"),
       ("tsp"),
       ("dsp"),
       ("");

CREATE TABLE IF NOT EXISTS ingredients
(
    ingredient_id   INTEGER PRIMARY KEY,
    ingredient_name TEXt UNIQUE NOT NULL
);
INSERT OR IGNORE INTO ingredients (ingredient_name)
VALUES ("milk"),
       ("cacao"),
       ("strawberry"),
       ("blueberry"),
       ("blackberry"),
       ("sugar");

CREATE TABLE IF NOT EXISTS meals
(
    meal_id   INTEGER PRIMARY KEY,
    meal_name TEXt UNIQUE NOT NULL
);
INSERT OR IGNORE INTO meals (meal_name)
VALUES ("breakfast"),
       ("brunch"),
       ("lunch"),
       ("supper");

CREATE TABLE IF NOT EXISTS recipes
(
    recipe_id          INTEGER PRIMARY KEY,
    recipe_name        TEXT NOT NULL,
    recipe_description TEXT
);

CREATE TABLE IF NOT EXISTS serve
(
    serve_id  INTEGER PRIMARY KEY,
    meal_id   INTEGER NOT NULL,
    recipe_id INTEGER NOT NULL,

    FOREIGN KEY (meal_id) REFERENCES meals (meal_id),
    FOREIGN KEY (recipe_id) REFERENCES recipes (recipe_id)
);

CREATE TABLE IF NOT EXISTS quantity
(
    quantity_id   INTEGER PRIMARY KEY,
    quantity      INTEGER NOT NULL,
    recipe_id     INTEGER NOT NULL,
    measure_id    INTEGER NOT NULL,
    ingredient_id INTEGER NOT NULL,

    FOREIGN KEY (recipe_id) REFERENCES recipes (recipe_id),
    FOREIGN KEY (measure_id) REFERENCES measures (measure_id),
    FOREIGN KEY (ingredient_id) REFERENCES ingredients (ingredient_id)
);

COMMIT;