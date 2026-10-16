CREATE TABLE car_models (
    car_model_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    car_id INT NOT NULL REFERENCES cars(car_id) ON DELETE RESTRICT,
    model_id INT NOT NULL REFERENCES models(model_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE CHECK (end_date IS NULL OR end_date >= start_date)
);
