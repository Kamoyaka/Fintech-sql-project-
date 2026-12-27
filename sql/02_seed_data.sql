-- ==========================================
-- 2. SAMPLE DATA (SQLPhone / SQLite)
-- Fintech Customer Access and Transaction Audit System
-- ==========================================
PRAGMA foreign_keys = ON;

INSERT INTO roles (role_name, permissions) VALUES
('Admin', 'FULL_ACCESS'),
('Auditor', 'READ_ONLY_LOGS_AND_TX'),
('Support', 'VIEW_AND_UPDATE_CUSTOMER');

INSERT INTO users (role_id, full_name, email) VALUES
(1, 'Thabo Mokoena', 'thabo@fintech.example'),
(2, 'Naledi Dlamini', 'naledi@fintech.example'),
(3, 'Sipho Nkosi', 'sipho@fintech.example');

INSERT INTO customers (full_name, email, phone, id_number) VALUES
('Lerato Khumalo', 'lerato@example.com', '0820001111', '9501015009087'),
('Kabelo Sithole', 'kabelo@example.com', '0830002222', '9204125123081');

INSERT INTO accounts (customer_id, account_number, account_type, balance) VALUES
(1, 'ACC-10001', 'checking', 4500.00),
(2, 'ACC-10002', 'savings', 12000.00);

INSERT INTO transactions (account_id, amount, transaction_type, status, reference_code, failure_reason) VALUES
(1, 500.00, 'deposit', 'successful', 'TX-001', NULL),
(1, 1200.00, 'transfer', 'failed', 'TX-002', 'Insufficient funds'),
(2, 300.00, 'payment', 'pending', 'TX-003', NULL),
(1, 200.00, 'withdrawal', 'reversed', 'TX-004', 'Duplicate request');

INSERT INTO audit_logs (user_id, table_name, record_id, action_type, old_value, new_value, reason) VALUES
(3, 'customers', 1, 'VIEW', NULL, NULL, 'Customer support verification'),
(1, 'transactions', 4, 'UPDATE', 'status=successful', 'status=reversed', 'Duplicate transaction reversed');
