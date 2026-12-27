-- ==========================================
-- 3. AUDIT & INVESTIGATION QUERIES (SQLPhone / SQLite)
-- Fintech Customer Access and Transaction Audit System
-- ==========================================

-- A. Track all failed, pending, and reversed transactions
SELECT 
    t.reference_code,
    c.full_name AS customer,
    a.account_number,
    t.amount,
    t.transaction_type,
    t.status,
    t.failure_reason,
    t.created_at
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE t.status IN ('failed', 'pending', 'reversed')
ORDER BY t.created_at DESC;

-- B. Audit trail: who accessed or changed what
SELECT 
    l.logged_at,
    u.full_name AS user_name,
    r.role_name,
    l.action_type,
    l.table_name,
    l.record_id,
    l.old_value,
    l.new_value,
    l.reason
FROM audit_logs l
JOIN users u ON l.user_id = u.user_id
JOIN roles r ON u.role_id = r.role_id
ORDER BY l.logged_at DESC;

-- C. Transaction summary count by status
SELECT status, COUNT(*) AS total_count, SUM(amount) AS total_amount
FROM transactions
GROUP BY status;
