package entity;
import java.sql.Timestamp;

public class Image {
    private int imgId;
    private String fileName;
    private String fileType;
    private String description;
    private Timestamp createDate;
    private Timestamp updateDate;
    private byte[] data; // Dữ liệu ảnh nhị phân (LONGBLOB)

    public Image() {}

    public Image(int imgId, String fileName, String fileType, String description, Timestamp createDate, byte[] data) {
        this.imgId = imgId;
        this.fileName = fileName;
        this.fileType = fileType;
        this.description = description;
        this.createDate = createDate;
        this.data = data;
    }

	public int getImgId() {
		return imgId;
	}

	public void setImgId(int imgId) {
		this.imgId = imgId;
	}

	public String getFileName() {
		return fileName;
	}

	public void setFileName(String fileName) {
		this.fileName = fileName;
	}

	public String getFileType() {
		return fileType;
	}

	public void setFileType(String fileType) {
		this.fileType = fileType;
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

	public byte[] getData() {
		return data;
	}

	public void setData(byte[] data) {
		this.data = data;
	}
 
}