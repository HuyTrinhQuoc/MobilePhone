package entity;
import java.sql.Timestamp;

public class HistorySearch {
    private int hisId;
    private int userId;
    private String content; 
    private Timestamp createDate;

    public HistorySearch() {}

    public HistorySearch(int hisId, int userId, String content, Timestamp createDate) {
        this.hisId = hisId;
        this.userId = userId;
        this.content = content;
        this.createDate = createDate;
    }

	public int getHisId() {
		return hisId;
	}

	public void setHisId(int hisId) {
		this.hisId = hisId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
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