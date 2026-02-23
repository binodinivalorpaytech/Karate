package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DBUtils {

	    private Connection conn;

	    public DBUtils(String url, String user, String password) throws Exception {
	        conn = DriverManager.getConnection(url, user, password);
	    }

	    public List<Map<String, Object>> readRows(String query) throws Exception {
	        List<Map<String, Object>> result = new ArrayList<>();
	        Statement stmt = conn.createStatement();
	        ResultSet rs = stmt.executeQuery(query);

	        ResultSetMetaData meta = rs.getMetaData();
	        int count = meta.getColumnCount();

	        while (rs.next()) {
	            Map<String, Object> row = new HashMap<>();
	            for (int i = 1; i <= count; i++) {
	                row.put(meta.getColumnName(i), rs.getObject(i));
	            }
	            result.add(row);
	        }
	        return result;
	    }

	    public void close() throws Exception {
	        conn.close();
	    }
	}

