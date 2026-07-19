ALTER TABLE vouchers
DROP CONSTRAINT CK__vouchers__status__3D2915A8;

UPDATE vouchers
SET status = 'ACTIVE'
WHERE status = 'Active';

UPDATE vouchers
SET status = 'EXPIRED'
WHERE status = 'Expired';

ALTER TABLE vouchers
    ADD CONSTRAINT CK_vouchers_status
        CHECK (status IN ('ACTIVE', 'INACTIVE', 'EXPIRED'));