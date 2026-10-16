CREATE TABLE models (
    model_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_id INT NOT NULL REFERENCES manufacturers(manufacturer_id) ON DELETE RESTRICT,
    model_name VARCHAR(100) NOT NULL
);
