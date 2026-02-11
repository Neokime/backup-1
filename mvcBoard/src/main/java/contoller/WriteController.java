package contoller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import utils.FileUtils;
import utils.JSFunction;

import java.io.IOException;

import dao.MVCBoardDAO;
import dto.MVCBoardDTO;

/**
 * Servlet implementation class WriteController
 */
@WebServlet("/write.do")
@MultipartConfig(
	maxFileSize=1024*1024*5,
	maxRequestSize=1024*1024*20
)
public class WriteController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public WriteController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		request.getRequestDispatcher("/mvcboard/Write.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String saveDirectory=request.getServletContext().getRealPath("/Uploads");
		String originalFileName="";
		try {
			originalFileName=FileUtils.uploadFile(request, saveDirectory);
		}catch(Exception e) {
			e.printStackTrace();
			JSFunction.alertLocation(response, "파일 업로드 오류입니다","./write.do");
		}
		
		MVCBoardDTO dto=new MVCBoardDTO();
		dto.setName(request.getParameter("name"));
		dto.setTitle(request.getParameter("title"));
		dto.setContent(request.getParameter("content"));
		dto.setPass(request.getParameter("pass"));
		
		if(originalFileName !="") {
			String savedFilename=FileUtils.renameFile(saveDirectory, originalFileName);
			dto.setOfile(originalFileName);
			dto.setSfile(savedFilename);
		}
		
		MVCBoardDAO dao=new MVCBoardDAO();
		int result=dao.insertWrite(dto);
		dao.close();
		
		if(result==1) {
			response.sendRedirect("./list.do");
		}else {
			// 글쓰기 실패
			JSFunction.alertLocation(response, "클쓰기 실패", "./write.do");
		}
	}

}



