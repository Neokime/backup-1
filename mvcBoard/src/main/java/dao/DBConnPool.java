package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

public class DBConnPool {
	protected Connection conn=null;
	protected Statement stmt=null;
	protected PreparedStatement ps=null;
	protected ResultSet rs=null;
	
	public DBConnPool(){
		try {
			Context initContext = new InitialContext();
			Context envContext  = (Context)initContext.lookup("java:/comp/env");
			DataSource ds = (DataSource)envContext.lookup("jdbc_oracle");
			conn = ds.getConnection();
			System.out.println("db 연결 성공");
		}catch(Exception ex) {
			System.out.println("DB 연결 실패");
			ex.printStackTrace();
		}
	}
	public void close() {
		try {
			if(rs!=null) rs.close();
			if(stmt !=null) stmt.close();
			if(ps !=null) ps.close();
			if(conn !=null) conn.close();
			
			System.out.println("DB 자원해제 성공");
			
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}
	

}
