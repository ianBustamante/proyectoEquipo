-- --------------------------------------------------------
-- Creación de Tablas (Estructura)
-- --------------------------------------------------------

--
-- Tabla: Categoria
-- Propósito: Almacena las categorías o tipos de productos.
-- Relaciones: Es una tabla "maestra". Es referenciada por `Producto`.
--
CREATE TABLE Categoria (
  idCategoria INT AUTO_INCREMENT PRIMARY KEY,
  Nombre VARCHAR(100) NOT NULL,
  Descripcion TEXT
);

--
-- Tabla: Cliente
-- Propósito: Almacena la información de los clientes que compran.
-- Relaciones: Es una tabla "maestra". Es referenciada por `Venta`.
--
CREATE TABLE Cliente (
  idCliente INT AUTO_INCREMENT PRIMARY KEY,
  Nombre VARCHAR(100) NOT NULL,
  Apellido VARCHAR(100) NOT NULL,
  Telefono VARCHAR(20),
  Direccion VARCHAR(255),
  Correo VARCHAR(100),
  contrasena VARCHAR(255) NOT NULL -- Campo nuevo para la contraseña (debería guardarse hasheada)
);

--
-- Tabla: Empleado
-- Propósito: Almacena la información de los empleados que registran ventas.
-- Relaciones: Es una tabla "maestra". Es referenciada por `Venta`.
--
CREATE TABLE Empleado (
  idEmpleado INT AUTO_INCREMENT PRIMARY KEY,
  Nombre VARCHAR(100) NOT NULL,
  Apellido VARCHAR(100) NOT NULL,
  Puesto VARCHAR(100),
  Telefono VARCHAR(20),
  Salario DECIMAL(10, 2),
  Correo VARCHAR(100),
  contrasena VARCHAR(255) NOT NULL -- Campo nuevo para la contraseña (debería guardarse hasheada)
);

--
-- Tabla: Producto
-- Propósito: Almacena cada producto individual de la tienda.
-- Relaciones:
--   - FK (idCategoria): Se conecta con `Categoria` para saber de qué tipo es el producto.
--
CREATE TABLE Producto (
  idProducto INT AUTO_INCREMENT PRIMARY KEY,
  Nombre VARCHAR(150) NOT NULL,
  Descripcion TEXT,
  Precio DECIMAL(10, 2) NOT NULL,
  Stock INT NOT NULL DEFAULT 0,
  idCategoria INT NOT NULL,
  FOREIGN KEY (idCategoria) REFERENCES Categoria(idCategoria) -- Relación con Categoria
);

--
-- Tabla: Venta
-- Propósito: Almacena la "cabecera" de una transacción de venta.
-- Relaciones:
--   - FK (idCliente): Se conecta con `Cliente` para saber quién compró.
--   - FK (idEmpleado): Se conecta con `Empleado` para saber qué empleado registró la venta.
--
CREATE TABLE Venta (
  idVenta INT AUTO_INCREMENT PRIMARY KEY,
  Fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  Total DECIMAL(10, 2) NOT NULL,
  idCliente INT NOT NULL,
  idEmpleado INT NOT NULL,
  FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente), -- Relación con Cliente
  FOREIGN KEY (idEmpleado) REFERENCES Empleado(idEmpleado) -- Relación con Empleado
);

--
-- Tabla: DetalleVenta
-- Propósito: Es una tabla "pivote" que describe el contenido de cada venta.
--            Cada fila es un producto vendido dentro de una venta específica.
-- Relaciones:
--   - FK (idVenta): Se conecta con `Venta` para saber a qué venta pertenece este detalle.
--   - FK (idProducto): Se conecta con `Producto` para saber qué producto se vendió.
--
CREATE TABLE DetalleVenta (
  idDetalleVenta INT AUTO_INCREMENT PRIMARY KEY,
  idVenta INT NOT NULL,
  idProducto INT NOT NULL,
  Cantidad INT NOT NULL,
  PrecioUnitario DECIMAL(10, 2) NOT NULL,
  subtotal DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (idVenta) REFERENCES Venta(idVenta), -- Relación con Venta
  FOREIGN KEY (idProducto) REFERENCES Producto(idProducto) -- Relación con Producto
);