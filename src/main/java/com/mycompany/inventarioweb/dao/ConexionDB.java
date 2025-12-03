package com.mycompany.inventarioweb.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConexionDB {

    private static final String URL = "jdbc:postgresql://localhost:5432/muebleria_db";
    private static final String USER = "postgres";
    private static final String PASSWORD = "temp0r@l";

   public static Connection getConnection() {
    Connection con = null;
    try {
        System.out.println("Intentando conectar a: " + URL);
        Class.forName("org.postgresql.Driver");
        con = DriverManager.getConnection(URL, USER, PASSWORD);
        System.out.println("Conexión exitosa a PostgreSQL");
    } catch (Exception e) {
        System.out.println("Error de conexión: " + e.getMessage());
    }
    return con;
}

}
