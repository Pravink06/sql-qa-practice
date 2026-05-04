USE capital_market;

DELIMITER $$

CREATE PROCEDURE generate_data()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 250 DO
        INSERT INTO investments (
            investor_name,
            investor_type,
            age,
            city,
            investment_type,
            instrument_name,
            investment_amount,
            investment_date,
            risk_level,
            returns_percentage
        )
        VALUES (
            CONCAT('Investor_', i),
            ELT(1 + FLOOR(RAND()*2), 'Individual', 'Institutional'),
            FLOOR(20 + RAND()*40),
            ELT(1 + FLOOR(RAND()*5), 'Mumbai', 'Delhi', 'Pune', 'Bangalore', 'Hyderabad'),
            ELT(1 + FLOOR(RAND()*3), 'IPO', 'Mutual Fund', 'Stock'),
            CONCAT('Fund_', FLOOR(RAND()*50)),
            ROUND(10000 + RAND()*900000, 2),
            DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*1000) DAY),
            ELT(1 + FLOOR(RAND()*3), 'Low', 'Medium', 'High'),
            ROUND(-10 + RAND()*40, 2)
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

CALL generate_data();