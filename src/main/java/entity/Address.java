package entity;
import java.sql.Timestamp;

public class Address {
    private int id;
    private int userId;
    private String fullName;
    private String phone;
    private String addressDetail;
    private int districtId;
    private String wardCode;
    private boolean isDefault; // Ánh xạ từ cột BIT/BOOLEAN

    public Address() {}

    public Address(int id, int userId, String fullName, String phone, String addressDetail, int districtId, String wardCode, boolean isDefault) {
        this.id = id;
        this.userId = userId;
        this.fullName = fullName;
        this.phone = phone;
        this.addressDetail = addressDetail;
        this.districtId = districtId;
        this.wardCode = wardCode;
        this.isDefault = isDefault;
    }

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getFullName() {
		return fullName;
	}

	public void setFullName(String fullName) {
		this.fullName = fullName;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddressDetail() {
		return addressDetail;
	}

	public void setAddressDetail(String addressDetail) {
		this.addressDetail = addressDetail;
	}

	public int getDistrictId() {
		return districtId;
	}

	public void setDistrictId(int districtId) {
		this.districtId = districtId;
	}

	public String getWardCode() {
		return wardCode;
	}

	public void setWardCode(String wardCode) {
		this.wardCode = wardCode;
	}

	public boolean isDefault() {
		return isDefault;
	}

	public void setDefault(boolean isDefault) {
		this.isDefault = isDefault;
	}

}