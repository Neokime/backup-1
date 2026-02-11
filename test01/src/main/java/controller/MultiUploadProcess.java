package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import utils.FileUtils;

import java.io.IOException;
import java.util.ArrayList;

import dao.MyFileDAO;
import dto.MyFileDTO;

/**
 * Servlet implementation class MultiUploadProcess
 */
@WebServlet("/MultiUpload.do")
@MultipartConfig( // 👉 멀티 파일 업로드 처리 가능하게 추가
    fileSizeThreshold = 1024 * 1024, // 메모리에 저장할 임시 사이즈 (1MB)
    maxFileSize = 1024 * 1024 * 50,  // 개별 파일 최대 50MB
    maxRequestSize = 1024 * 1024 * 100 // 전체 요청 최대 100MB
)
public class MultiUploadProcess extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public MultiUploadProcess() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 업로드 요청에서 한글 파라미터가 섞여 있을 수 있으니 인코딩 지정
        request.setCharacterEncoding("UTF-8");

        try {
            // 물리적 디렉토리 경로
            String saveDirectory = getServletContext().getRealPath("/Uploads");

            // 다중 파일 업로드 처리 (유틸에서 원본 파일명 리스트 반환한다고 가정)
            ArrayList<String> listFileName = FileUtils.multipleFile(request, saveDirectory);

            if (listFileName == null || listFileName.isEmpty()) {
                throw new RuntimeException("업로드된 파일이 없습니다");
            }

            // 업로드된 각 파일에 대해 저장명 변경 및 DB 입력
            for (String originalFileName : listFileName) {
                // 저장 파일명 생성(중복 방지 리네임)
                String saveFileName = FileUtils.renameFile(saveDirectory, originalFileName);

                // 파일 메타 + 폼 값 저장
                insertMyFile(request, originalFileName, saveFileName);
            }

            // 목록으로 이동
            response.sendRedirect("/test01/FileList.do");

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
        String cate;
        if (cateArray == null || cateArray.length == 0) {
            cate = "선택한 항목 없음";
        } else {
            // 끝에 불필요한 쉼표가 붙지 않도록 정리
            cate = String.join(", ", cateArray);
        }

        System.out.println("파일 외 폼 값: " + title + "\n" + cate);

        MyFileDTO dto = new MyFileDTO();
        dto.setTitle(title);
        dto.setCate(cate);
        dto.setOfile(oFilename);
        dto.setSfile(sFileName);

        MyFileDAO dao = new MyFileDAO();
        try {
            dao.insertFile(dto);
        } finally {
            dao.close();
        }
    }
}
