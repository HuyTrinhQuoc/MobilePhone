package entity;
import java.sql.Timestamp;

public class Information {
    private int infoId;
    private String name;
    private String phoneNumber;
    private String cccd;
    private Timestamp birth;
    private String email;
    private int imgId; // Khóa ngoại sang bảng Image
    private int userId;

    public Information() {}
    // Constructor & Getter/Setter...

	public Information(int infoId, String name, String phoneNumber, String cccd, Timestamp birth, String email,
			int imgId, int userId) {
		super();
		this.infoId = infoId;
		this.name = name;
		this.phoneNumber = phoneNumber;
		this.cccd = cccd;
		this.birth = birth;
		this.email = email;
		this.imgId = imgId;
		this.userId = userId;
	}

	public int getInfoId() {
		return infoId;
	}

	public void setInfoId(int infoId) {
		this.infoId = infoId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	public String getCccd() {
		return cccd;
	}

	public void setCccd(String cccd) {
		this.cccd = cccd;
	}

	public Timestamp getBirth() {
		return birth;
	}

	public void setBirth(Timestamp birth) {
		this.birth = birth;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public int getImgId() {
		return imgId;
	}

	public void setImgId(int imgId) {
		this.imgId = imgId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}
	
}