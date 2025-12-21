package entity;

public class RoleUser {
    private int roleUserId;
    private int roleId;
    private int userId;
    private String status;

    public RoleUser() {}

	public RoleUser(int roleUserId, int roleId, int userId, String status) {
		super();
		this.roleUserId = roleUserId;
		this.roleId = roleId;
		this.userId = userId;
		this.status = status;
	}

	public int getRoleUserId() {
		return roleUserId;
	}

	public void setRoleUserId(int roleUserId) {
		this.roleUserId = roleUserId;
	}

	public int getRoleId() {
		return roleId;
	}

	public void setRoleId(int roleId) {
		this.roleId = roleId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}