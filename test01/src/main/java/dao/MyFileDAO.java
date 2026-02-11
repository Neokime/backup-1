package dao;

import java.util.List;
import java.util.Vector;

import common.DBConnPool;
import dto.MyFileDTO;


public class MyFileDAO extends DBConnPool {
	public int insertFile(MyFileDTO dto) {
		int result=0;
		String sql="insert into myfile(idx,title,cate,ofile,sfile) "
				+ "values(seq_board_num.nextval,?,?,?,?)";
		try {
			ps=con.prepareStatement(sql);
			ps.setString(1, dto.getTitle());
			ps.setString(2, dto.getCate());
			ps.setString(3, dto.getOfile());
			ps.setString(4, dto.getSfile());
			result=ps.executeUpdate();
			if(result==1) {
				System.out.println("테이블 저장 완료");
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return result;
	}
	
	public List<MyFileDTO> myFileList(){
		List<MyFileDTO> list=new Vector<>();
		
		String sql="select * from myfile order by idx desc";
		try {
			ps=con.prepareStatement(sql);
			rs=ps.executeQuery();
			
			while(rs.next()) {
				MyFileDTO dto=new MyFileDTO();
				dto.setIdx(rs.getInt("idx"));
				dto.setTitle(rs.getString("title"));
				dto.setCate(rs.getString("cate"));
				dto.setOfile(rs.getString("ofile"));
				dto.setSfile(rs.getString("sfile"));
				dto.setPostdate(rs.getDate("postdate"));
				list.add(dto);
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return list;
	}
}

