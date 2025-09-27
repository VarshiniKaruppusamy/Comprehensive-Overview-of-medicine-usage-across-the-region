-- Add new record to burden_disease
INSERT INTO burden_disease 
(`country`, `codes`, `Year`, `DALYs Disability-Adjusted Life Years)`, `percentage the tottaly`)
VALUES ('Iceland', 'ISL', 2025, 18000.50, '7.2%');
INSERT INTO burden_disease 
(`country`, `codes`, `Year`, `DALYs Disability-Adjusted Life Years)`, `percentage the tottaly`)
VALUES ('Nepal', 'NPL', 2025, 42000.00, '15.0%');

-- Update burden_disease
UPDATE burden_disease
SET `DALYs Disability-Adjusted Life Years)` = 46000.00, `percentage the tottaly` = '18.5%'
WHERE `country` = 'Algeria' AND `Year` = 1990;
UPDATE burden_disease
SET `DALYs Disability-Adjusted Life Years)` = 34500.00, `percentage the tottaly` = '14.2%'
WHERE `country` = 'Albania' AND `Year` = 1990;

-- delete record from burden_disease
DELETE FROM burden_disease
WHERE `country` = 'African Region (WHO)' AND `Year` = 1990;
DELETE FROM burden_disease
WHERE `country` = 'American Samoa' AND `Year` = 1990;


