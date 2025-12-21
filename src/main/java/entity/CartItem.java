package entity;

public class CartItem {
	private int cartItemId;
	private int cartId;
	private int quantity;
	private int productId;
	private String status;

	private Product product;

	public CartItem() {
	}

	public CartItem(Product product, int quantity) {
		this.product = product;
		this.productId = product.getProductId(); 
		this.quantity = quantity;
		this.status = "active"; 
	}

	public CartItem(int cartItemId, int cartId, int quantity, int productId, String status) {
		this.cartItemId = cartItemId;
		this.cartId = cartId;
		this.quantity = quantity;
		this.productId = productId;
		this.status = status;
	}


	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product) {
		this.product = product;
		if (product != null) {
			this.productId = product.getProductId(); // Đồng bộ ID
		}
	}


	public int getCartItemId() {
		return cartItemId;
	}

	public void setCartItemId(int cartItemId) {
		this.cartItemId = cartItemId;
	}

	public int getCartId() {
		return cartId;
	}

	public void setCartId(int cartId) {
		this.cartId = cartId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
	
	// Hàm tính tổng tiền
	public double getTotalPrice() {
		if (product != null) {
			return product.getPrice() * quantity;
		}
		return 0;
	}
}