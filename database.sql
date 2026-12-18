use money_tracker;
DROP Table transactions;
DROP table categories;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(55) NOT NULL UNIQUE,
    description TEXT NULL
);

CREATE TABLE transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    description TEXT NOT NULL,
    type ENUM('income', 'expense') NOT NULL,
    transaction_date DATE NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO categories (name, description)
VALUES
    ('Éducation', 'Frais de scolarité, formations et fournitures scolaires'),
    ('Shopping', 'Achats de vêtements, chaussures et accessoires'),
    ('Technologie', 'Achats de matériel informatique et électronique'),
    ('Abonnements', 'Netflix, Spotify et services numériques'),
    ('Sport', 'Abonnements sportifs, équipements et activités physiques'),
    ('Cadeaux', 'Cadeaux offerts et dépenses pour les occasions');

SELECT * FROM categories;

INSERT INTO transactions (amount, description, type, transaction_date, category_id)
VALUES
(500.00, 'Formation SQL', 'expense', '2026-01-02', 1),
(350.00, 'Achat de vêtements', 'expense', '2026-01-05', 2),
(4500.00, 'Achat ordinateur portable', 'expense', '2026-01-10', 3),
(150.00, 'Abonnement Netflix', 'expense', '2026-01-15', 4),
(250.00, 'Abonnement salle de sport', 'expense', '2026-02-02', 5),
(300.00, 'Cadeau anniversaire', 'expense', '2026-02-10', 6),
(800.00, 'Formation JavaScript', 'expense', '2026-02-15', 1),
(700.00, 'Vente accessoires informatiques', 'income', '2026-03-01', 3),
(600.00, 'Achat de chaussures', 'expense', '2026-03-05', 2),
(200.00, 'Abonnement Spotify', 'expense', '2026-03-10', 4),
(1800.00, 'Projet freelance', 'income', '2026-04-01', 3),
(400.00, 'Équipement sportif', 'expense', '2026-04-10', 5);

SELECT * FROM transactions;

SELECT * FROM transactions WHERE id = 4;
UPDATE transactions SET amount = 170.00 WHERE id = 4;
SELECT * FROM transactions WHERE id = 4;

DELETE FROM transactions WHERE id = 6;
SELECT COUNT(*) FROM transactions;

SELECT * FROM transactions;

SELECT * FROM transactions WHERE type = 'income';

SELECT * FROM transactions WHERE type = 'expense';

SELECT * FROM transactions WHERE amount > 500;

SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-02-01' AND '2026-02-28';

SELECT * FROM transactions WHERE category_id = 1;

SELECT * FROM transactions WHERE description LIKE '%abonnement%';

SELECT * FROM transactions ORDER BY transaction_date;

SELECT * FROM transactions ORDER BY amount DESC;

SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;

SELECT * FROM transactions ORDER BY id DESC LIMIT 10;

SELECT SUM(amount) FROM transactions WHERE type = 'income';

SELECT SUM(amount) FROM transactions WHERE type = 'expense';

SELECT
    (SELECT SUM(amount) FROM transactions WHERE type = 'income') -
    (SELECT SUM(amount) FROM transactions WHERE type = 'expense') AS solde;

SELECT COUNT(*) FROM transactions;

SELECT AVG(amount) FROM transactions WHERE type = 'expense';

SELECT MAX(amount) FROM transactions WHERE type = 'expense';

SELECT MIN(amount) FROM transactions WHERE type = 'expense';

SELECT SUM(amount) FROM transactions
WHERE type = 'expense'
AND transaction_date BETWEEN '2026-03-01' AND '2026-03-31';

SELECT SUM(amount) FROM transactions
WHERE type = 'income'
AND transaction_date BETWEEN '2026-03-01' AND '2026-03-31';