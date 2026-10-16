CREATE TABLE manufacturers (
    manufacturer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_name VARCHAR(50) NOT NULL UNIQUE
);
