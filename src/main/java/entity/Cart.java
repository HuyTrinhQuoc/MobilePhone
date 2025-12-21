package entity;
import java.sql.Timestamp;

public class Cart {
    private int cartId;
    private int userId;
    private String status;
    private Timestamp createDate;

    public Cart() {}
    // Constructor & Getter/Setter...

	public Cart(int cartId, int userId, String status, Timestamp createDate) {
		super();
		this.cartId = cartId;
		this.userId = userId;
		this.status = status;
		this.createDate = createDate;
	}

	public int getCartId() {
		return cartId;
	}

	public void setCartId(int cartId) {
		this.cartId = cartId;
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

	public Timestamp getCreateDate() {
		return createDate;
	}

	public void setCreateDate(Timestamp createDate) {
		this.createDate = createDate;
	}
	
}