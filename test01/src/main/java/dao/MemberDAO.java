package dao;

import common.JDBConnect;
import dto.MemberDTO;

public class MemberDAO extends JDBConnect{
	public MemberDAO() {}
	public MemberDAO(String drv,String url,String id, String pw) {
		super(drv, url, id, pw);
	}
	
	public MemberDTO getMemberDTO(String uid, String upass) {
		MemberDTO dto=new MemberDTO();
		String sql="select * from member where id=? and pass=?";
		
		try {
			ps=con.prepareStatement(sql);
			ps.setString(1, uid);
			ps.setString(2, upass);
			rs=ps.executeQuery();
			
			if(rs.next()) {
				dto.setId(rs.getString("id"));
				dto.setPass(rs.getString("pass"));
				dto.setName(rs.getString("name"));
				dto.setRegidate(rs.getDate("regidate"));
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}finally {
			close();
		}
		
		return dto;
	}

}
