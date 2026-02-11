package dto;

import java.util.Date;

public class Member {
    private String id;
    private String pass;
    private String name;
    private Date regidate;  

    public Member() {}

    public String getId() {
        return id;
    }
    public void setId(String id) {
        this.id = id;
    }
    public String getPass() {
        return pass;
    }
    public void setPass(String pass) {
        this.pass = pass;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public Date getRegidate() {
        return regidate;
    }
    public void setRegidate(Date regidate) {
        this.regidate = regidate;
    }

    @Override
    public String toString() {
        return id + " " + pass + " " + name + " " + regidate;
    }
}
