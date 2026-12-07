CREATE TABLE Post_offices (
    Office_ID   SERIAL PRIMARY KEY,
    Address     VARCHAR(150) NOT NULL,
    City        VARCHAR(50)  NOT NULL,
    District    VARCHAR(50),
    Postal_code VARCHAR(6)   NOT NULL,
    Phone       VARCHAR(20)
);

CREATE TABLE Correspondence_intake (
    Intake_ID      SERIAL        PRIMARY KEY,
    Office_ID      INT           NOT NULL,
    Track_number   VARCHAR(20)   NOT NULL,
    Received_at    TIMESTAMP     NOT NULL,
    Declared_value NUMERIC(10,2),
    Total_cost     NUMERIC(10,2) NOT NULL,
    Paid           BOOLEAN       NOT NULL DEFAULT FALSE,
    Sent_at        TIMESTAMP,
    FOREIGN KEY (Office_ID) REFERENCES Post_offices(Office_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE INDEX idx_intake_track ON Correspondence_intake (Track_number);
