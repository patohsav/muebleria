<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.inventarioweb.model.Producto" %>

<!DOCTYPE html>
<html>
<head>
    <title>Inventario de Productos</title>
    <style>
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid gray;
            text-align: center;
        }
        a.boton {
            padding: 6px 12px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        a.eliminar {
            background-color: red;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">Inventario de Productos</h2>

<div style="text-align:center; margin-bottom:15px;">
    <a href="ProductoServlet?accion=nuevo" class="boton">Agregar Producto</a>
</div>

<table>
    <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Precio</th>
        <th>Stock</th>
        <th>Categoría</th>
        <th>Imagen</th>
        <th>Acciones</th>
    </tr>

    <%
        List<Producto> lista = (List<Producto>) request.getAttribute("lista");

        if (lista != null) {
            for (Producto p : lista) {
    %>

    <tr>
        <td><%= p.getIdProducto() %></td>
        <td><%= p.getNombre() %></td>
        <td>$ <%= p.getPrecio() %></td>
        <td><%= p.getStock() %></td>
        <td><%= p.getIdCategoria() %></td>
        <td><%= p.getImagen() %></td>

        <td>
            <a class="boton" href="ProductoServlet?accion=editar&id=<%= p.getIdProducto() %>">Editar</a>
            <a class="boton eliminar" href="ProductoServlet?accion=eliminar&id=<%= p.getIdProducto() %>"
               onclick="return confirm('¿Desea eliminar este producto?');">Eliminar</a>
        </td>
    </tr>

    <%
            }
        }
    %>

</table>

</body>
</html>
