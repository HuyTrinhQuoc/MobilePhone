package entity;
import java.sql.Timestamp;

public class TransactionItem {
    private int transactionItemId;
    private int transactionId;
    private int orderItemId;
    private int quantity;
    private double price;
    private Timestamp createDate;
    private Timestamp updateDate;

    public TransactionItem() {}

    public TransactionItem(int transactionItemId, int transactionId, int orderItemId, int quantity, double price) {
        this.transactionItemId = transactionItemId;
        this.transactionId = transactionId;
        this.orderItemId = orderItemId;
        this.quantity = quantity;
        this.price = price;
    }

	public int getTransactionItemId() {
		return transactionItemId;
	}

	public void setTransactionItemId(int transactionItemId) {
		this.transactionItemId = transactionItemId;
	}

	public int getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(int transactionId) {
		this.transactionId = transactionId;
	}

	public int getOrderItemId() {
		return orderItemId;
	}

	public void setOrderItemId(int orderItemId) {
		this.orderItemId = orderItemId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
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