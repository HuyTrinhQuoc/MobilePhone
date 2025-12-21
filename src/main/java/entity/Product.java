package entity;
import java.sql.Timestamp;

public class Product {
    private int productId;
    private String title;
    private double price;
    private String description;
    private String type;
    private int imgId; // ID của ảnh đại diện
    private int pdQuantity;
    private int addedByUser;
    private Timestamp createDate;

    public Product() {}

    public Product(int productId, String title, double price, String description, String type, int imgId, int pdQuantity) {
        this.productId = productId;
        this.title = title;
        this.price = price;
        this.description = description;
        this.type = type;
        this.imgId = imgId;
        this.pdQuantity = pdQuantity;
    }
    // Hãy Generate Getters & Setters

	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public int getImgId() {
		return imgId;
	}

	public void setImgId(int imgId) {
		this.imgId = imgId;
	}

	public int getPdQuantity() {
		return pdQuantity;
	}

	public void setPdQuantity(int pdQuantity) {
		this.pdQuantity = pdQuantity;
	}

	public int getAddedByUser() {
		return addedByUser;
	}

	public void setAddedByUser(int addedByUser) {
		this.addedByUser = addedByUser;
	}

	public Timestamp getCreateDate() {
		return createDate;
	}

	public void setCreateDate(Timestamp createDate) {
		this.createDate = createDate;
	}
}