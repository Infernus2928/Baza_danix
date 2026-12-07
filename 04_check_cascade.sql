INSERT INTO Post_offices (Address, City, District, Postal_code, Phone)
VALUES ('Тестовая ул., 1', 'Тест', 'Тест', '000000', NULL);

INSERT INTO Correspondence_intake (Office_ID, Track_number, Received_at, Total_cost, Paid)
SELECT Office_ID, 'TEST000001', '2026-12-01 12:00', 100, FALSE
FROM Post_offices WHERE City = 'Тест';

INSERT INTO Correspondence_intake (Office_ID, Track_number, Received_at, Total_cost, Paid)
SELECT Office_ID, 'TEST000001', '2026-12-05 15:30', 100, TRUE
FROM Post_offices WHERE City = 'Тест';

SELECT * FROM Correspondence_intake WHERE Track_number = 'TEST000001';

UPDATE Post_offices SET Office_ID = 111 WHERE City = 'Тест';
SELECT * FROM Correspondence_intake WHERE Track_number = 'TEST000001';

DELETE FROM Post_offices WHERE Office_ID = 111;
SELECT * FROM Correspondence_intake WHERE Track_number = 'TEST000001';

