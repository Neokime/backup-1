package common;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import jakarta.servlet.ServletContext;

public class JDBConnect {
	public Connection con;
	public Statement stmt;
	public PreparedStatement ps;
	public ResultSet rs;
	
	public JDBConnect() {
		String url="jdbc:oracle:thin:@localhost:1521:xe";
		String id="ihb";
		String pw="12345";
		
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver"); 

			con=DriverManager.getConnection(url,id,pw);
			System.out.println("db연결 성공(기본 생성자)");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}
	
	public JDBConnect(String driver, String url, String id, String pwd) {
		try {
			Class.forName(driver);
			con=DriverManager.getConnection(url,id,pwd);
			System.out.println("db 연결 성공(인수 생성자1)"); // 닫힘 누락 수정
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}
	
	public JDBConnect(ServletContext application) {
		String driver=application.getInitParameter("OracleDriver");
		String url=application.getInitParameter("OracleURL");
		String id=application.getInitParameter("OracleId");
		String pw=application.getInitParameter("OraclePw");
		
		try {
			Class.forName(driver);
			con=DriverManager.getConnection(url,id,pw);
			System.out.println("db연결 성공(인수 생성자2)"); 
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		
	}
	
	
	public void close() {
		try {
			if(rs != null) try { rs.close(); } catch(SQLException ignore) {}
			if(stmt != null) try { stmt.close(); } catch(SQLException ignore) {}
			if(ps != null) try { ps.close(); } catch(SQLException ignore) {}
			if(con != null) try { con.close(); } catch(SQLException ignore) {}
			System.out.println("JDBC 자원 해제");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}

}
