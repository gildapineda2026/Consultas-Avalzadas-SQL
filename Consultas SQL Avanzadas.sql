
--N° 01 - Insertar propietario
--insert into owners(First_name, last_name, company_name, email,phone, country)
--values('Gilda','Pineda','alojamientos S.A.','gilda.pineda@gmail.com','61245400','El Salvador')


--N° 02 - Insertar alojamiento
--insert into accomodations(name, address, description, , image, created_at, updated_at)
--values('Hotel camino Real','Sonsacate, Sonsonate','Habitaciones cómodas y piscina','lda.pineda@gmail.com','61245400','El Salvador')


--N° 03- Registrar huesped y reserva
--Paso 1 Registrar al huesped
/*insert into guests(first_name, last_name, email,phone, date_of_birth, nationality, passport_number, 
emergency_contact_name,
emergency_contact_phone,
created_at,
updated_at)
values('Gilda','Pineda','gildabeatrizpineda@clases.edu.sv',
'25642328','1972-10-14','Salvadoreña',
'022263789',
'Gabriel Quintanilla',
'61245400',
NOW(),
NOW()
);
*/

-- Paso3: Registrar la reserva vinculada a ese huésped y al alojamiento
-- Insertar el estado 'Confirmado' en la tabla maestra (si ya existe, puedes saltar este paso)
-- 'bookings' =RESERVAR
--insert into booking_statuses(booking_status_id, status_name, description)
--values(
--1,'Confirmado','La reserva ha sido pagada o asegurada por el húesped');


----N° 04- Insertar pago (registrar pago)
/*insert into payments(booking_id, payment_date, amount, 
payment_method, payment_status, 
transaction_reference,
notes, created_at)
values(1,NOW(),350.00,'Tarjeta de Crédito','Completado','Es-2026-123456','Pago completado por la estancia de 5 noches',NOW());
*/

----N° 05- Alojamientos activos(filtrar activos)
/*
select accommodation_id, name, base_price_per_night, currency_code
from accommodations
where is_active=TRUE;
*/

--06. SELECT - Huéspedes por país(filtrar por nacionalidad)
--
/*select guest_id, first_name, last_name, email
from guests
where nationality='Salvadoreña';*/


--07. SELECT - Reservas por fechas
/*select booking_id, accommodation_id, guest_id, check_in_date,check_out_date
from bookings
where check_in_date BETWEEN '2026-06-01' AND '2026-06-30'
*/


--08. UPDATE - Actualizar precio
/*update accommodations
set
	base_price_per_night=175.00,
	updated_at=NOW()
where
	accommodation_id=1 */


--09. UPDATE (Estado reserva) Actualizar estado
--
/*update bookings
set booking_status_id=2
where booking_id=1;
*/


/*--10 DELETE	Eliminar reseña	DELETE WHERE
delete from reviews
where review_id=4;*/

-- 10. DELETE - Eliminar reseñas con baja calificación
--DELETE FROM reviews 
--WHERE rating = 1;


--11 JOIN	Reservas + huésped	INNER JOIN
/*select 
b.booking_id,
    b.check_in_date,
    b.check_out_date,
    g.first_name,
    g.last_name,
    g.email
FROM bookings b
INNER JOIN guests g ON b.guest_id = g.guest_id;
*/

-- 12. JOIN - Alojamiento completo (INNER JOIN múltiple)
/*SELECT 
    a.accommodation_id,
    a.name AS accommodation_name,
    t.type_name AS accommodation_type,
    o.first_name AS owner_first_name,
    o.last_name AS owner_last_name,
    o.email AS owner_email
FROM accommodations a
INNER JOIN accommodation_types t ON a.accommodation_type_id = t.accommodation_type_id
INNER JOIN owners o ON a.owner_id = o.owner_id;
*/

-- 13. JOIN - Pagos + reservas (JOIN combinado)
--JOIN - Pagos + reservas (JOIN combinado)
--Cruza la información de los cobros realizados con las fechas de la reserva correspondiente.
/*SELECT 
    p.payment_id,
    p.amount,
    p.payment_status,
    b.booking_id,
    b.check_in_date,
    b.check_out_date
FROM payments p
INNER JOIN bookings b ON p.booking_id = b.booking_id;
*/

-- 14. LEFT JOIN - Sin reseñas (Incluye nulls)
/*SELECT 
    a.accommodation_id,
    a.name AS accommodation_name,
    r.review_id
FROM accommodations a
LEFT JOIN reviews r ON a.accommodation_id = r.accommodation_id
WHERE r.review_id IS NULL;
*/

-- 15. LEFT JOIN - Sin reservas (Filtrar null)
/*SELECT 
    g.guest_id,
    g.first_name,
    g.last_name,
    g.email
FROM guests g
LEFT JOIN bookings b ON g.guest_id = b.guest_id
WHERE b.booking_id IS NULL; -- Si el ID de reserva es NULL, significa que nunca reservó
*/


-- 16. AGG - Total ingresos (SUM)
/*SELECT SUM(amount) AS total_ingresos_completados
FROM payments
WHERE payment_status = 'Completado';
*/

-- 17. AGG - Promedio rating (AVG)
/*SELECT AVG(rating) AS promedio_puntuacion_global
FROM reviews;
*/


-- 18. AGG - Top alojamientos (COUNT + LIMIT)
/*SELECT 
    accommodation_id,
    COUNT(booking_id) AS total_reservas
FROM bookings
GROUP BY accommodation_id
ORDER BY total_reservas DESC
LIMIT 3;
*/

-- 19. HAVING - Más de 3 reservas (GROUP BY + HAVING)
/*SELECT 
    guest_id,
    COUNT(booking_id) AS total_reservas
FROM bookings
GROUP BY guest_id
HAVING COUNT(booking_id) > 3;
*/


-- 20. Subconsulta - Alojamiento más caro (Subquery)
SELECT 
    accommodation_id,
    name AS accommodation_name,
    base_price_per_night,
    currency_code
FROM accommodations
WHERE base_price_per_night = (
    SELECT MAX(base_price_per_night) 
    FROM accommodations
);





