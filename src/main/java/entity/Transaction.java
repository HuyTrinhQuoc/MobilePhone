package entity;
import java.sql.Timestamp;

public class Transaction {
    private int transactionId;
    private int orderId;
    private int userId;
    private String currency;        // VND, USD
    private String transactionType; // Payment, Refund...
    private String status;          // Success, Failed, Pending
    private String paymentMethod;   // Momo, Banking, COD
    private String description;
    private Timestamp createDate;
    private Timestamp updateDate;

    public Transaction() {}

    public Transaction(int transactionId, int orderId, int userId, String currency, String transactionType, String status, String paymentMethod, String description) {
        this.transactionId = transactionId;
        this.orderId = orderId;
        this.userId = userId;
        this.currency = currency;
        this.transactionType = transactionType;
        this.status = status;
        this.paymentMethod = paymentMethod;
        this.description = description;
    }
    // Nhớ Generate Getters & Setters nhé

	public int getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(int transactionId) {
		this.transactionId = transactionId;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getCurrency() {
		return currency;
	}

	public void setCurrency(String currency) {
		this.currency = currency;
	}

	public String getTransactionType() {
		return transactionType;
	}

	public void setTransactionType(String transactionType) {
		this.transactionType = transactionType;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getPaymentMethod() {
		return paymentMethod;
	}

	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public Timestamp getCreateDate() {
		return createDate;
	}

	public void setCreateDate(Timestamp createDate) {
		this.createDate = createDate;
	}

	public Timestamp getUpdateDate() {
		return updateDate;
	}

	public void setUpdateDate(Timestamp updateDate) {
		this.updateDate = updateDate;
	}
}