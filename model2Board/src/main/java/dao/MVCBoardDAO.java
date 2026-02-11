package dao;

import java.util.ArrayList;
import java.util.Map;

import dto.MVCBoardDTO;

public class MVCBoardDAO extends DBConnpool {

    public int insertBoard(MVCBoardDTO board) {
        int result = 0;

        String sql = "INSERT INTO board(num, title, content, id) VALUES(seq_board_num.nextval, ?, ?, ?)";
        try {
            ps = conn.prepareStatement(sql);
            ps.setString(1, board.getTitle());
            ps.setString(2, board.getContent());
            ps.setString(3, board.getId());
            result = ps.executeUpdate();
            if (result == 1) {
                System.out.println("데이터 저장 성공");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return result;
    }

    public int updateBoard(MVCBoardDTO board) {
        int result = 0;
        String sql = "UPDATE board SET title = ?, content = ? WHERE num = ?";
        try {
            ps = conn.prepareStatement(sql);
            ps.setString(1, board.getTitle());
            ps.setString(2, board.getContent());
            ps.setInt(3, board.getNum());
            result = ps.executeUpdate();
            System.out.println(result + "개의 레코드 수정됨");
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return result;
    }

    public int deleteBoard(int num) {
        int result = 0;
        String sql = "DELETE FROM board WHERE num = ?";

        try {
            ps = conn.prepareStatement(sql);
            ps.setInt(1, num);
            result = ps.executeUpdate();
            System.out.println(result + "개 데이터 삭제됨");
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return result;
    }

    public void updateVisitcount(int num) {
        String sql = "UPDATE board SET visitcount = visitcount + 1 WHERE num = ?";
        try {
            ps = conn.prepareStatement(sql);
            ps.setInt(1, num);
            int result = ps.executeUpdate();
            if (result == 1) {
                System.out.println("조회수 update 처리가 됨");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public MVCBoardDTO getBoard(int num) {
        MVCBoardDTO board = null;
        String sql = "SELECT * FROM board WHERE num = ?";

        try {
            ps = conn.prepareStatement(sql);
            ps.setInt(1, num);
            rs = ps.executeQuery();
            if (rs.next()) {
                board = new MVCBoardDTO();
                board.setNum(rs.getInt("num"));
                board.setTitle(rs.getString("title"));
                board.setContent(rs.getString("content"));
                board.setId(rs.getString("id"));
                board.setPass(rs.getString("pass"));
                board.setPostdate(rs.getTimestamp("postdate"));
                board.setVisitcount(rs.getInt("visitcount"));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return board;
    }

    public ArrayList<MVCBoardDTO> boardList(Map<String, Object> map) {
        ArrayList<MVCBoardDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM board";

        if (map.get("searchWord") != null) {
            sql += " WHERE " + map.get("searchField") + " LIKE ?";
        }

        sql += " ORDER BY num DESC";

        try {
            ps = conn.prepareStatement(sql);

            if (map.get("searchWord") != null) {
                ps.setString(1, "%" + map.get("searchWord") + "%");
            }

            rs = ps.executeQuery();
            while (rs.next()) {
                MVCBoardDTO board = new MVCBoardDTO();

                board.setNum(rs.getInt("num"));
                board.setTitle(rs.getString("title"));
                board.setContent(rs.getString("content"));
                board.setId(rs.getString("id"));
                board.setPass(rs.getString("pass"));
                board.setPostdate(rs.getTimestamp("postdate"));
                board.setVisitcount(rs.getInt("visitcount"));

                list.add(board);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return list;
    }

}
