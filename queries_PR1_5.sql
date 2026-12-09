-- ------------------------------------------------------------
-- Запрос 1. INNER JOIN
-- Все заявки с автором, услугой и текущим статусом.
-- INNER JOIN используется для обязательных связей: у заявки
-- всегда есть автор, услуга и статус.
-- ------------------------------------------------------------
SELECT
    t.ticket_id                                   AS "№ заявки",
    CONCAT(e.last_name, ' ', e.first_name, ' ',
           COALESCE(e.middle_name, ''))           AS "Автор заявки",
    s.name                                        AS "Услуга",
    st.name                                       AS "Статус",
    t.description                                 AS "Описание",
    t.created_at                                  AS "Создана"
FROM ticket t
INNER JOIN employee e ON t.employee_id = e.employee_id
INNER JOIN service  s ON t.service_id  = s.service_id
INNER JOIN status  st ON t.status_id   = st.status_id
ORDER BY t.created_at DESC;

-- ------------------------------------------------------------
-- Запрос 2. LEFT JOIN
-- Все сотрудники и количество созданных ими заявок.
-- LEFT JOIN показывает и тех, у кого заявок нет (0).
-- ------------------------------------------------------------
SELECT
    CONCAT(e.last_name, ' ', e.first_name) AS "Сотрудник",
    e.position                             AS "Должность",
    e.department                           AS "Отдел",
    COUNT(t.ticket_id)                     AS "Количество заявок"
FROM employee e
LEFT JOIN ticket t ON e.employee_id = t.employee_id
GROUP BY e.employee_id, e.last_name, e.first_name, e.position, e.department
ORDER BY "Количество заявок" DESC, "Сотрудник";

-- ------------------------------------------------------------
-- Запрос 3. LEFT JOIN (несколько таблиц)
-- Справочник ИТ-активов с типом, статусом и закреплённым
-- сотрудником. Если актив не закреплён — выводится подпись.
-- ------------------------------------------------------------
SELECT
    a.inventory_number                              AS "Инв. номер",
    a.name                                          AS "Актив",
    at.name                                         AS "Тип актива",
    COALESCE(CONCAT(e.last_name, ' ', e.first_name),
             'Не закреплён')                        AS "Закреплён за",
    st.name                                         AS "Статус",
    a.specs                                         AS "Характеристики"
FROM it_asset a
LEFT JOIN asset_type at ON a.asset_type_id = at.asset_type_id
LEFT JOIN employee   e  ON a.employee_id   = e.employee_id
LEFT JOIN status     st ON a.status_id     = st.status_id
ORDER BY a.inventory_number;


