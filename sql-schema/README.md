# Проверка SQL-запросов в песочнице DB Fiddle

Ниже приведены результаты выполнения 6 запросов к тестовой банковской базе данных (`clients`, `cards`, `transactions`).

### 1. Кредитные карты с балансом > 10 000 (сортировка по убыванию)
```sql
SELECT id, balance
FROM cards
WHERE card_type = 'CREDIT'
  AND balance > 10000
ORDER BY balance DESC;
```
![Результат запроса 1](SQL_1.png)

---

### 2. Неудачные переводы клиента id = 505 на сумму > 1000 рублей
```sql
SELECT *
FROM transactions
WHERE client_id = 505
  AND status = 'FAILED'
  AND amount > 1000;
```
![Результат запроса 2](SQL_2.png)

---

### 3. Клиенты, у которых больше 2 дебетовых карт
```sql
SELECT client_id, COUNT(*)
FROM cards
WHERE card_type = 'DEBIT'
GROUP BY client_id
HAVING COUNT(*) > 2;
```
![Результат запроса 3](SQL_3.png)

---

### 4. Клиенты, у которых больше 5 успешных переводов
```sql
SELECT client_id, COUNT(*)
FROM transactions
WHERE status = 'SUCCESS'
GROUP BY client_id
HAVING COUNT(*) > 5;
```
![Результат запроса 4](SQL_4.png)

---

### 5. Имена и баланс карт клиентов из Казани с нулевым балансом
```sql
SELECT clients.full_name, cards.balance
FROM clients
JOIN cards ON clients.id = cards.client_id
WHERE clients.city = 'Казань'
  AND cards.balance = 0;
```
![Результат запроса 5](SQL_5.png)

---

### 6. Клиенты из Йошкар-Олы без единого перевода
```sql
SELECT clients.full_name 
FROM clients 
LEFT JOIN transactions ON clients.id = transactions.client_id 
WHERE clients.city = 'Йошкар-Ола' 
  AND transactions.id IS NULL;
```
![Результат запроса 6](SQL_6.png)
