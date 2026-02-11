package common;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class MysqlConnect {
	public Connection con;
	public Statement stmt;
	public PreparedStatement ps;
	public ResultSet rs;
	
	public MysqlConnect() {
		String url="jdbc:mysql://localhost:3306/jspdb";
		String id="ihb";
		String pass="1234";
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(url,id,pass);
			System.out.println("mysql db 연결 성공(기본생성자)");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}
	
	
	public void close() {
		try {
			if(rs !=null)rs.close();
			if(stmt !=null)stmt.close();
			if(ps !=null)ps.close();
			if(con !=null)con.close();
			System.out.println("JDBC 자원 해제");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}

}
