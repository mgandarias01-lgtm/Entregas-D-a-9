-- Selecciona todos los clientes
SELECT * FROM clientes;

-- Selecciona todos los empleados
SELECT * FROM empleados;

-- Selecciona todas las tiendas
SELECT * FROM tiendas;

-- Selecciona todas las prendas de ropa
SELECT * FROM prendas;

-- Busca clientes cuyo nombre comience con la letra "L"
SELECT * FROM clientes
WHERE nombre_cliente LIKE 'L%';

-- Cuenta cuántos clientes en la base de datos
SELECT COUNT(*) FROM clientes;

-- Selecciona las compras realizadas después del 1 de mayo 2023
SELECT * FROM compras
WHERE fecha_compra > '2023-05-01';

-- Actualiza el correo electrónico de un cliente específico
UPDATE clientes SET email_cliente = 'carlitos.ramirez@email.com' 
WHERE nombre_cliente = 'Carlos';
SELECT * FROM clientes;

-- Elimina un cliente por su ID
DELETE FROM compras WHERE id_cliente = 2;
DELETE FROM clientes WHERE id_cliente = 2;
SELECT* FROM clientes;

-- Selecciona las prendas de color negro
SELECT * FROM prendas
WHERE color = 'negro';

-- Selecciona todas las tiendas que hay en Madrid
SELECT * FROM tiendas
WHERE ciudad = 'Madrid';

-- Cuenta cuántas prendas tienen un precio > 50
SELECT COUNT(*) FROM prendas
WHERE precio > 50;

-- Selecciona los empleados que trabajan en la tienda con ID 1
SELECT * FROM empleados
WHERE  tienda_id = 1;

-- Busca clientes cuyo nombre contenga Andrés
SELECT * FROM clientes
WHERE nombre_cliente LIKE '%Andrés%';

-- Selecciona las compras realizadas por el cliente con ID = 2* CON CLIENTE 3 PORQUE HEMOS ELIMINADO ID 2
SELECT * FROM compras
WHERE id_cliente = 3;

-- Elimina todas las compras cuyo monto sea menor a 30
SELECT * FROM compras
WHERE monto_total < 30;

-- Selecciona las prendas cuyo precio esté entre 20 y 40
SELECT * FROM prendas
WHERE precio BETWEEN 20 and 40;

-- Busca empleados cuyo nombre contenga la letra 'a'
SELECT * FROM empleados
WHERE nombre_empleado LIKE '%a%';

-- Selecciona las 5 prendas más caras
SELECT * FROM prendas
ORDER BY precio DESC
LIMIT 5;

-- Selecciona las compras de un cliente de un monto superior a 75
SELECT * FROM compras
WHERE monto_total > 75;

-- Selecciona las prendas de la talla M
SELECT * FROM prendas
WHERE talla = 'M';

-- Actualizar la talla de una prenda específica por su ID
UPDATE prendas SET talla = 'L'
WHERE id_prenda = 1;
SELECT * FROM prendas;

-- Selecciona todos los empleados contratados después del 1 enero 2022
SELECT * FROM empleados
WHERE fecha_contratacion < '2022-01-01';

-- Busca tiendas en "Barcelona"
SELECT * FROM tiendas
WHERE ciudad = 'Barcelona';

-- Elimina un empleado por su ID
DELETE FROM empleados
WHERE id_empleado = '1';
SELECT * FROM empleados;

-- Selecciona las compras que se realizaron antes del 1 julio 2023
SELECT * FROM compras
WHERE fecha_compra < '2023-07-01';

-- Busca prendas cuyo nombre termine en "eta"
SELECT * FROM prendas
WHERE tipo_prenda LIKE '%eta%';

-- Selecciona los clientes que no tengan un email registrado con hotmail
SELECT * FROM clientes
WHERE email_cliente NOT LIKE '%hotmail%';

-- Cuenta cuántas compras se realizaron en septiembre 2023
SELECT COUNT(*) FROM compras
WHERE fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';

-- Actualiza la dirección de una tienda por su ID
UPDATE tiendas SET direccion = "Casa"
WHERE id_tienda = 3;
SELECT * FROM tiendas;

-- Selecciona las prendas que sean camisetas
SELECT * FROM prendas
WHERE tipo_prenda = 'Camiseta';

-- Elimina todas las prendas cuyo precio sea menor a 20
DELETE FROM prendas WHERE precio < 20;
SELECT * FROM prendas;

-- Selecciona todas las tiendas y ordenalas por ciudad
SELECT * FROM tiendas
ORDER BY ciudad;

-- Selecciona los empleados que sean vendedores
SELECT * FROM empleados
WHERE puesto = 'vendedor';

-- Cuenta cuántas prendas son de color blanco
SELECT COUNT(*) FROM prendas
WHERE color = 'blanco';

-- Selecciona los clientes que tengan nombres de más de 10 caracteres
SELECT * FROM clientes 
WHERE LENGTH(nombre_cliente)>10;

-- Busca compras cuyo monto total esté entre 50 y 100
SELECT * FROM compras
WHERE monto_total BETWEEN 50 AND 100;

-- Selecciona las 3 compras más recientes
SELECT * FROM compras
ORDER BY fecha_compra DESC 
LIMIT 3;

-- Agrupa las prendas por color y cuenta cuántas hay de cada color
SELECT color, COUNT(*) FROM prendas
GROUP BY color;

-- Añade dos tiendas más que existan en Madrid y no estén en la base de datos
INSERT INTO tiendas (nombre_tienda, direccion, ciudad, pais) VALUES
('Maialen', 'Calle Prim', 'Madrid', 'España'), 
('Sofía', 'Calle Vergara', 'Madrid', 'España');
SELECT * FROM tiendas;

-- 42
UPDATE clientes 
SET nombre_cliente = 'Micaela' 
WHERE nombre_cliente = 'Miguel Torres';
SELECT * FROM clientes;
UPDATE clientes 
SET email_cliente = 'micaela@email.com'
WHERE nombre_cliente = 'Micaela';
SELECT * FROM clientes;
	



