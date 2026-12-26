-- Примеры моих SQL-запросов для проверки банковских таблиц
-- Таблицы:
--   clients (id, full_name, city)
--   cards (id, client_id, card_type, balance)
--   transactions (id, client_id, amount, status)


-- 1. Вывести все кредитные карты, где баланс больше 10 000, от большей суммы к меньшей
SELECT id, balance
FROM cards
WHERE card_type = 'CREDIT'
  AND balance > 10000
ORDER BY balance DESC;


-- 2. Найти все неудачные переводы клиента с id = 505 на сумму больше 1000 рублей
SELECT *
FROM transactions
WHERE client_id = 505
  AND status = 'FAILED'
  AND amount > 1000;


-- 3. Посчитать дебетовые карты у каждого клиента и оставить тех, у кого их больше 2
SELECT client_id, COUNT(*)
FROM cards
WHERE card_type = 'DEBIT'
GROUP BY client_id
HAVING COUNT(*) > 2;


-- 4. Найти клиентов, у которых больше 5 успешных переводов
SELECT client_id, COUNT(*)
FROM transactions
WHERE status = 'SUCCESS'
GROUP BY client_id
HAVING COUNT(*) > 5;


-- 5. Вывести имена и баланс карт всех клиентов из Казани, у которых на карте 0 рублей
SELECT clients.full_name, cards.balance
FROM clients
JOIN cards ON clients.id = cards.client_id
WHERE clients.city = 'Казань'
  AND cards.balance = 0;


-- 6. Найти всех клиентов из Йошкар-Олы, у которых еще не было ни одного перевода
SELECT clients.full_name 
FROM clients 
LEFT JOIN transactions ON clients.id = transactions.client_id 
WHERE clients.city = 'Йошкар-Ола' 
AND transactions.id IS NULL;
