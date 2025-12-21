package entity;

public class Evaluate {
    private int evaluateId;
    private int userId;
    private int productId;
    private int commentId;

    public Evaluate() {}
    // Constructor & Getter/Setter...

	public Evaluate(int evaluateId, int userId, int productId, int commentId) {
		super();
		this.evaluateId = evaluateId;
		this.userId = userId;
		this.productId = productId;
		this.commentId = commentId;
	}

	public int getEvaluateId() {
		return evaluateId;
	}

	public void setEvaluateId(int evaluateId) {
		this.evaluateId = evaluateId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getProductId() {
		return productId;
	}

	public void setProductId(int productId) {
		this.productId = productId;
	}

	public int getCommentId() {
		return commentId;
	}

	public void setCommentId(int commentId) {
		this.commentId = commentId;
	}
	
	
}