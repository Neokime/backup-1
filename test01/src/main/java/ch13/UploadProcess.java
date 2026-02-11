package ch13;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import utils.FileUtils;

import java.io.IOException;

import dao.MyFileDAO;
import dto.MyFileDTO;

/**
 * Servlet implementation class UploadProcess
 */
@WebServlet("/UploadProcess.do")
@MultipartConfig(
        maxFileSize = 1024 * 102 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class UploadProcess extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public UploadProcess() {
        super();
        // TODO Auto-generated constructor stub
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO Auto-generated method stub
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO Auto-generated method stub
        //doGet(request, response);

        try {
            // 물리적 디렉토리 경로 가져오기
            String saveDirectory = getServletContext().getRealPath("/Uploads");
            // 파일 업로드하기
            String originalFileName = FileUtils.uploadFile(request, saveDirectory);
            // 저장된 파일명 변경
            String saveFileName = FileUtils.renameFile(saveDirectory, originalFileName);

            insertMyFile(request, originalFileName, saveFileName);
            response.sendRedirect("FileList.do");

        } catch (Exception ex) {
            ex.printStackTrace();
            request.setAttribute("errorMessage", "파일 업로드 오류");
            request.getRequestDispatcher("FileUploadMain.jsp").forward(request, response);
        }
    }

    private void insertMyFile(HttpServletRequest req, String oFilename, String sFileName) {
        String title = req.getParameter("title");

     
        if (title == null || title.trim().isEmpty()) {
            title = "(제목 없음)";
        }

        String[] cateArray = req.getParameterValues("cate");
        StringBuffer cateBuf = new StringBuffer();
        if (cateArray == null) {
            cateBuf.append("선택한 항목 없음");
        } else {
            for (String s : cateArray) {
                cateBuf.append(s + ", ");
            }
        }
        System.out.println("파일 외 폼 값:" + title + "\n" + cateBuf);

        MyFileDTO dto = new MyFileDTO();
        dto.setTitle(title);
        dto.setCate(cateBuf.toString());
        dto.setOfile(oFilename);
        dto.setSfile(sFileName);

        MyFileDAO dao = new MyFileDAO();
        dao.insertFile(dto);
        dao.close();
    }

}
