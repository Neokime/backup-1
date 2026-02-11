package model;

import dto.Member;

public class MemberDAO extends DBConnpool{
	public int insertMember(Member member) {
		String sql="insert into member(id,pass,name)values(?,?,?)";
		int result=0;
		try {
			ps=conn.prepareStatement(sql);
			ps.setString(1, member.getId());
			ps.setString(2, member.getPass());
			ps.setString(3, member.getName());
			
			result=ps.executeUpdate();
			if(result==1) {
				System.out.println("회원가입 성공");
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return result;
	}
	
	public Member getMember(String id, String pass) {
		Member member=null;
		String sql="select * from member where id=? and pass=?";
		
		try {
			ps=conn.prepareStatement(sql);
			ps.setString(1, id);
			ps.setString(2, pass);
			rs=ps.executeQuery();
			if(rs.next()) {
				member=new Member();
				member.setId(rs.getString("id"));
				member.setPass(rs.getString("pass"));
				member.setName(rs.getString("name"));
				member.setRegidate(rs.getDate("regidate"));
			}
			
		}catch (Exception ex) {
		    ex.printStackTrace();
		}
		
		return member;
	}
}
