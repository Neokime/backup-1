package utils;

import java.io.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import jakarta.servlet.ServletException;

public class FileUtils {

    public static String uploadFile(HttpServletRequest req, String sDirectory)
            throws ServletException, IOException {

        // part 객체를 통해 서버로 전송된 파일명 읽어오기
        Part part = req.getPart("ofile");  // ✅ 오타 수정 ("oflie" → "ofile")

        // part 객체의 헤더값 중 content-disposition 읽어오기
        String partHeader = part.getHeader("content-disposition");
        System.out.println("partHeader=" + partHeader);
        // 출력결과 : form-data; name="ofile"; filename="파일명.jpg"
        String[] phArr = partHeader.split("filename=");
        String originalFileName = phArr[1].trim().replace("\"", "");

        if (!originalFileName.isEmpty()) {
            part.write(sDirectory + File.separator + originalFileName);
        }
        return originalFileName;
    }
    
    public static ArrayList<String> multipleFile(HttpServletRequest req, String sDirectory) 
    		throws ServletException, IOException {
    	ArrayList<String>listFileName=new ArrayList<>();
    	//복수개 파일을 위한 parts
    	Collection<Part> parts=req.getParts();
    	for(Part part:parts) {
    		if(!part.getName().equals("ofile")) {
    			continue;
    		}
    		 String partHeader = part.getHeader("content-disposition");
    	        System.out.println("partHeader=" + partHeader);
    	        // 출력결과 : form-data; name="ofile"; filename="파일명.jpg"
    	        String[] phArr = partHeader.split("filename=");
    	        String originalFileName = phArr[1].trim().replace("\"", "");

    	        if (!originalFileName.isEmpty()) {
    	            part.write(sDirectory + File.separator + originalFileName);
    	        }
    	        listFileName.add(originalFileName);
    	}
		return listFileName;
    }

    // 파일 이름 변경
    public static String renameFile(String sDirectory, String fileName) {
        // 원본에서 확장자 잘라내기
        String ext = fileName.substring(fileName.lastIndexOf(".")); // .jpg
        String now = new SimpleDateFormat("yyyyMMdd_HmsS").format(new Date());
        String newFileName = now + ext; // 20250916_1435.jpg
        File oldFile = new File(sDirectory + File.separator + fileName);
        File newFile = new File(sDirectory + File.separator + newFileName);
        oldFile.renameTo(newFile);
        return newFileName;
    }
    public static void download(HttpServletRequest req, HttpServletResponse resp,
    		String sDirectory, String sfileName, String ofileName) {
    	try {
    		File file=new File(sDirectory, sfileName);
    		InputStream iStream=new FileInputStream(file);
    		
    		//한글 파일명 깨짐 방지
    		String client=req.getHeader("User-Agent");
    		if(client.indexOf("WOW64")==-1) {
    			ofileName=new String(ofileName.getBytes("UTF-8"), "ISO-8859-1");
    		
    		}else {
    			ofileName=new String(ofileName.getBytes("KSC5601"), "ISO-8859-1");
    		}
    		
    		//파일 다운로드용 응답헤더 설정
    		resp.reset();
    		resp.setContentType("application/octet-stream");
    		resp.setHeader("Content-Disposition", "attachment;filename=\""+ofileName+"\"" );
    		resp.setHeader("Content-Length", ""+file.length());
    		
    		//response 내장 객체로부터 새로운 출력 스트림 생성
    		OutputStream oStream=resp.getOutputStream();
    		int readBuffer=0;
    		byte[]b=new byte[((int)file.length())];
    		while((readBuffer=iStream.read(b))>0) {
    			oStream.write(b, 0, readBuffer);
    		}
    		iStream.close();
    		oStream.close();
    		
    	}catch(Exception ex) {
    		ex.printStackTrace();
    	}
    	
    }
}
