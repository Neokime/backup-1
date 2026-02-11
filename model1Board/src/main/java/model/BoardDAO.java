package model;

import java.util.ArrayList;
import java.util.Map;

import dto.Board;

public class BoardDAO extends DBConnpool {
	
	public int insertBoard(Board board) {
		int result=0;
		
		String sql="insert into board(num, title, content,id) values(seq_board_num.nextval,?,?,?)";
		try {
			ps=conn.prepareStatement(sql);
			ps.setString(1,board.getTitle());
			ps.setString(2, board.getContent());
			ps.setString(3, board.getId());
			result=ps.executeUpdate();
			if(result==1) {
				System.out.println("데이터 저장 성공");
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return result;
	}
	public int updateBoard(Board board) {
		int result=0;
		String sql="update board set title=?, content=? where num=?";
		try {
			ps=conn.prepareStatement(sql);
			ps.setString(1, board.getTitle());
			ps.setString(2, board.getContent());
			ps.setInt(3, board.getNum());
			result=ps.executeUpdate();
			System.out.println(result+"개의 레코드 수정됨");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return result;
	}
	
	public int deleteBoard(int num) {
		int result=0;
		String sql="delete from board where num=?";
		
		try {
			ps=conn.prepareStatement(sql);
			ps.setInt(1, num);
			result=ps.executeUpdate();
			System.out.println(result+"개 데이터 삭제됨");
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		
		return result;
	}
	
	public void updateVisitcount(int num) {
		String sql="update board set visitcount=visitcount+1 where num=?";
		try {
			ps=conn.prepareStatement(sql);
			ps.setInt(1, num);
			int result=ps.executeUpdate();
			if(result==1) {
				System.out.println("조회수 update 처리가 됨");
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
	}
	
	public Board getBoard(int num) {
		Board board=null;
		String sql="select * from board where num=?";
		
		try {
			ps=conn.prepareStatement(sql);
			ps.setInt(1, num);
			rs=ps.executeQuery();
			if(rs.next()) {
				board=new Board();
				board.setNum(rs.getInt("num"));
				board.setTitle(rs.getString("title"));
				board.setContent(rs.getString("content"));
				board.setId(rs.getString("id"));
				board.setPostdate(rs.getTimestamp("postdate"));
				board.setVisitcount(rs.getInt("visitcount"));
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}

		return board;
	}
	
	public ArrayList<Board> boardList(Map<String, Object> map){
		ArrayList<Board> list=new ArrayList<>();
		String sql="select * from board";
		if(map.get("searchWord")!=null){
			sql+=" where "+map.get("searchField")+" "
				+" Like '%"+map.get("searchWord")+"%'";
		}
		sql+=" order by num desc";
				
		// select * from board where title like '%abc%' order by num desc;
		try {
			ps=conn.prepareStatement(sql);
			rs=ps.executeQuery();
			while(rs.next()) {
				Board b=new Board();
				
				b.setNum(rs.getInt("num"));
				b.setTitle(rs.getString("title"));
				b.setContent(rs.getString("content"));
				b.setId(rs.getString("id"));
				b.setPostdate(rs.getTimestamp("postdate"));
				b.setVisitcount(rs.getInt("visitcount"));
				
				list.add(b);
			}
		}catch(Exception ex) {
			ex.printStackTrace();
		}
		return list;
	}

}
