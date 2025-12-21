package entity;
import java.sql.Timestamp;

public class Comment {
    private int commentId;
    private int rating;
    private String content;
    private Timestamp createDate;

    public Comment() {}

	public Comment(int commentId, int rating, String content, Timestamp createDate) {
		super();
		this.commentId = commentId;
		this.rating = rating;
		this.content = content;
		this.createDate = createDate;
	}

	public int getCommentId() {
		return commentId;
	}

	public void setCommentId(int commentId) {
		this.commentId = commentId;
	}

	public int getRating() {
		return rating;
	}

	public void setRating(int rating) {
		this.rating = rating;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public Timestamp getCreateDate() {
		return createDate;
	}

	public void setCreateDate(Timestamp createDate) {
		this.createDate = createDate;
	}
  
}