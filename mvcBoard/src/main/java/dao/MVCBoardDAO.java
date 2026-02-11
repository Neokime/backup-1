package dao;

import java.util.List;
import java.util.Map;
import java.util.Vector;

import dto.MVCBoardDTO;

public class MVCBoardDAO extends DBConnPool{
	
	public List<MVCBoardDTO> selectList(Map<String, Object> map){
		List<MVCBoardDTO> boardList=new Vector<MVCBoardDTO>();
		
		String sql="select * from mvcboard";
				
		if(map.get("searchWord")!=null) {
			sql+=" where "+map.get("searchField") +" like '%"+map.get("searchWord")+"%'";
		}
			sql	+= " order by idx desc";
			
		try {
			ps=conn.prepareStatement(sql);
			rs=ps.executeQuery();
			
			while(rs.next()) {
				MVCBoardDTO dto=new MVCBoardDTO();
				dto.setIdx(rs.getInt("idx"));
				dto.setName(rs.getString("name"));
				dto.setTitle(rs.getString("title"));
				dto.setContent(rs.getString("content"));
				dto.setPostdate(rs.getDate("postdate"));
				dto.setOfile(rs.getString("ofile"));
				dto.setSfile(rs.getString("sfile"));
				dto.setDowncount(rs.getInt("downcount"));
				dto.setPass(rs.getString("pass"));
				dto.setVisitcount(rs.getInt("visitcount"));
				boardList.add(dto);
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return boardList;
	}

	public int insertWrite(MVCBoardDTO dto) {
		// TODO Auto-generated method stub
		int result=0;
		String sql="insert into mvcboard(idx, name, title, content, pass, ofile, sfile)"
				+ " values(seq_board_num.nextval, ?,?,?,?,?,?)";
		try {
			ps=conn.prepareStatement(sql);
			ps.setString(1, dto.getName());
			ps.setString(2, dto.getTitle());
			ps.setString(3, dto.getContent());
			ps.setString(4, dto.getPass());
			ps.setString(5, dto.getOfile());
			ps.setString(6, dto.getSfile());
			result=ps.executeUpdate();
			System.out.println(result+"개 데이터 저장");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return result;
	}
	
	public MVCBoardDTO getBoard(int idx) {
		MVCBoardDTO dto=null;
		String sql="select * from mvcboard where idx=?";
		try {
			ps=conn.prepareStatement(sql);
			ps.setInt(1, idx);
			rs=ps.executeQuery();
			if(rs.next()) {
				dto=new MVCBoardDTO();
				dto.setIdx(rs.getInt("idx"));
				dto.setName(rs.getString("name"));
				dto.setTitle(rs.getString("title"));
				dto.setContent(rs.getString("content"));
				dto.setPostdate(rs.getDate("postdate"));
				dto.setOfile(rs.getString("ofile"));
				dto.setSfile(rs.getString("sfile"));
				dto.setDowncount(rs.getInt("downcount"));
				dto.setPass(rs.getString("pass"));
				dto.setVisitcount(rs.getInt("visitcount"));
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return dto;
	}
	
	
	
	
	

}
