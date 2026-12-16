CREATE TABLE Post_offices (
    Office_ID   SERIAL PRIMARY KEY,
    Address     VARCHAR(150) NOT NULL,
    City        VARCHAR(50)  NOT NULL,
    District    VARCHAR(50),
    Postal_code VARCHAR(6)   NOT NULL,
    Phone       VARCHAR(20)
);

    Office_ID      INT           NOT NULL,
    Track_number   VARCHAR(20)   NOT NULL,
    Received_at    TIMESTAMP     NOT NULL,
    Declared_value NUMERIC(10,2),
    Total_cost     NUMERIC(10,2) NOT NULL,
    Paid           BOOLEAN       NOT NULL DEFAULT FALSE,
    Sent_at        TIMESTAMP,
    PRIMARY KEY (Track_number, Received_at),
    FOREIGN KEY (Office_ID) REFERENCES Post_offices(Office_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO Post_offices (Address, City, District, Postal_code, Phone) VALUES
('ул. Тверская, 7', 'Москва', 'Тверской', '125009', '+7 495 111-11-01'),
('ул. Арбат, 10', 'Москва', 'Арбат', '119002', '+7 495 111-11-02'),
('ул. Шипиловская, 28', 'Москва', 'Орехово-Борисово', '115563', '+7 495 111-11-03'),
('ул. Домодедовская, 5', 'Москва', 'Орехово-Борисово', '115582', '+7 495 111-11-04'),
('Каширское ш., 14', 'Москва', 'Нагатино-Садовники', '115230', '+7 495 111-11-05'),
('Ленинградский пр., 31', 'Москва', 'Беговой', '125167', '+7 495 111-11-06'),
('ул. Ленина, 10', 'Химки', 'Химки', '141400', NULL),
('ул. Советская, 3', 'Красногорск', 'Красногорск', '143400', '+7 495 111-11-08');

INSERT INTO Correspondence_intake
(Office_ID, Track_number, Received_at, Declared_value, Total_cost, Paid, Sent_at) VALUES
(1, 'RA123456789RU',  '2026-09-20 14:10', 1000, 2300, TRUE,  '2026-09-21 09:00'),
(2, '80081234567891', '2026-10-10 19:20', 3000, 520,  FALSE, NULL),
(2, '80081234567892', '2026-07-15 12:00', NULL, 180,  TRUE,  '2026-07-16 10:00'),
(3, '80081234567893', '2026-11-02 18:30', 2000, 4500, TRUE,  '2026-11-03 09:30'),
(3, '80081234567894', '2026-08-20 09:45', NULL, 250,  TRUE,  '2026-08-21 10:00');

SELECT COUNT(*) AS offices FROM Post_offices;
SELECT COUNT(*) AS intake  FROM Correspondence_intake;