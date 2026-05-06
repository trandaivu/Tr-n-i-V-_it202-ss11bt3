create database ss11bt3;
use ss11bt3;

DELIMITER //

CREATE PROCEDURE CalculatePayment_NoIF(
    IN p_total_cost DECIMAL(12,2),
    IN p_type VARCHAR(10),
    OUT p_final_amount DECIMAL(12,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    -- Chuẩn hóa dữ liệu
    SET p_type = UPPER(TRIM(p_type));

    -- Tính tiền (gộp luôn validate)
    SET p_final_amount =
        CASE
            WHEN p_total_cost < 0 THEN 0
            WHEN p_type = 'BHYT' THEN p_total_cost * 0.2
            WHEN p_type = 'VIP' THEN p_total_cost * 0.9
            WHEN p_type = 'THUONG' THEN p_total_cost
            ELSE 0
        END;

    -- Thông báo
    SET p_message =
        CASE
            WHEN p_total_cost < 0 THEN 'Lỗi: Chi phí không hợp lệ'
            WHEN p_type NOT IN ('BHYT','VIP','THUONG')
                THEN 'Lỗi: Loại bệnh nhân không hợp lệ'
            ELSE 'Đã tính toán xong'
        END;

END //

DELIMITER ;

-- BHYT
CALL CalculatePayment_NoIF(1000000, 'BHYT', @a, @m);
SELECT @a, @m;

-- VIP
CALL CalculatePayment_NoIF(500000, 'VIP', @a, @m);
SELECT @a, @m;

-- THUONG
CALL CalculatePayment_NoIF(300000, 'THUONG', @a, @m);
SELECT @a, @m;

-- Lỗi âm
CALL CalculatePayment_NoIF(-500000, 'VIP', @a, @m);
SELECT @a, @m;

-- Loại sai
CALL CalculatePayment_NoIF(400000, 'ABC', @a, @m);
SELECT @a, @m;