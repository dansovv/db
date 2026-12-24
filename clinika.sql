

DROP TABLE IF EXISTS Visit_Services CASCADE;
DROP TABLE IF EXISTS Visits CASCADE;
DROP TABLE IF EXISTS Services CASCADE;
DROP TABLE IF EXISTS Vets CASCADE;
DROP TABLE IF EXISTS Pets CASCADE;
DROP TABLE IF EXISTS Owners CASCADE;


CREATE TABLE Owners(
    owner_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Vets(
    vet_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    specialization VARCHAR(50) NOT NULL
);

CREATE TABLE Services (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(255) UNIQUE NOT NULL,
    price INT NOT NULL
);


CREATE TABLE Pets(
    pet_id SERIAL PRIMARY KEY,
    pet_name VARCHAR(255) NOT NULL,
    species VARCHAR(50) NOT NULL,
    breed VARCHAR(50),
    birth_year INT,
    owner_id INT NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES Owners(owner_id)
);

CREATE TABLE Visits(
    visit_id SERIAL PRIMARY KEY,
    pet_id INT NOT NULL,
    vet_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    next_visit_date DATE,
    FOREIGN KEY (pet_id) REFERENCES Pets(pet_id),
    FOREIGN KEY (vet_id) REFERENCES Vets(vet_id)
);

CREATE TABLE Visit_Services(
    visit_id INT NOT NULL,
    service_id INT NOT NULL,
    PRIMARY KEY (visit_id, service_id),
     FOREIGN KEY (visit_id) REFERENCES Visits(visit_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);


INSERT INTO Owners (full_name, phone_number) VALUES
('ANNA PETROVA', '+32423435235325'),
('IVAN SOKOLOV', '123124121512512'),
('MARIYA KIM', '1232141240424253'),
('OLEG VASILIEV', '5333334324');

INSERT INTO Vets (full_name, specialization) VALUES
('ELENA SMERNOVA', 'TERAPEVT'),
('DIMA VOLKOV', 'HIRURG'),
('NAZIN NAZINOVICH', 'ORINTOLOG');

INSERT INTO Services (service_name, price) VALUES
('OSMOTR', 1000),
('PRIVIVKA', 1500),
('UZISHKA', 2000),
('CHIP', 2500),
('STRISHKA KOGTEY', 10000);

INSERT INTO Pets (pet_name, species, breed, birth_year, owner_id) VALUES
('BOBIK', 'SOBAKA', 'DAGESTANSKIY', 2021,1),
('HAZBIK', 'SOBAKA', 'KORGI', 2025,2),
('NINA', 'KOSHKA', 'RUSSKAYA', 2024,3),
('BUBLIK', 'TIGR', 'NEMETSKIY', 2023,4),
('KESHA', 'POPUGAI', NULL, 2026,1);

INSERT INTO Visits (pet_id, vet_id, visit_date, diagnosis, next_visit_date) VALUES
(1, 1, '2026-12-10', 'Плановая прививка', NULL),
(2, 2, '2026-12-15', 'Вывих лапы', '2026-12-28'),
(3, 1, '2026-12-18', 'Простуда', '2026-12-25'),
(4, 3, '2026-12-20', 'Осмотр клюва и крыльев', NULL),
(5, 1, '2026-12-22', 'Аллергия на корм', '2026-12-29');

INSERT INTO Visit_Services (visit_id, service_id) VALUES
(1, 1), (1, 2),         
(2, 1), (2, 3),         
(3, 1),                 
(4, 1), (4, 5),         
(5, 1), (5, 3), (5, 4);




SELECT pet_id, visit_date, diagnosis, next_visit_date
FROM Visits

WHERE next_visit_date IS NOT NULL

ORDER BY next_visit_date;




SELECT
    Pets.pet_name AS "питомчек",
    Pets.species AS "вид",
    Owners.full_name AS "хозяин",
    Owners.phone_number AS "телифон"
FROM Pets

JOIN Owners ON Pets.owner_id = Owners.owner_id;





SELECT
    Visits.visit_id AS "номер визита",
    Pets.pet_name AS "петомчееек",
    SUM(Services.price) AS "итого к оплате"
FROM Visits

JOIN Pets ON Visits.pet_id = Pets.pet_id
JOIN Visit_Services ON Visits.visit_id = Visit_Services.visit_id
JOIN Services ON Visit_Services.service_id = Services.service_id

GROUP BY Visits.visit_id, Pets.pet_name
ORDER BY Visits.visit_id;
