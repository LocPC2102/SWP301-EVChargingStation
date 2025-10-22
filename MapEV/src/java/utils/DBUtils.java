package utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtils {
    public static Connection getConnection() throws Exception {

    String url = "jdbc:sqlserver://localhost:1433;databaseName=EVPower_12;encrypt=true;trustServerCertificate=true;sendStringParametersAsUnicode=true";

        String user = "sa";
        String password = "12345";
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, password);
    }
}
