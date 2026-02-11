package dto;

import java.util.Date;

public class Board {
	private int num;
	private String title;
	private String content;
	private String id;
	private Date Postdate;
	private int visitcount;
	public Board() {}
	public int getNum() {
		return num;
	}
	public void setNum(int num) {
		this.num = num;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	
	public Date getPostdate() {
		return Postdate;
	}
	public void setPostdate(Date postdate) {
		Postdate = postdate;
	}

	
	public int getVisitcount() {
		return visitcount;
	}
	public void setVisitcount(int visitcount) {
		this.visitcount = visitcount;
	}
	@Override
	public String toString() {
		return num + " " + title + " "+ content + " " + id + " "
				+ Postdate + " " + visitcount;
	}
	
	
	
	

}
