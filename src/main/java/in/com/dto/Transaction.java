package in.com.dto;




public class Transaction {

	String id;
	String type;
	String details;
	String status;
	String date;
	
	public Transaction(String id, String type, String details, String status, String date) {
		super();
		this.id = id;
		this.type = type;
		this.details = details;
		this.status = status;
		this.date = date;
	}
	public String getId() {
		return id;
	}
	
	public String getType() {
		return type;
	}
	
	public String getDetails() {
		return details;
	}
	
	public String getStatus() {
		return status;
	}
	
	public String getDate() {
		return date;
	}
	
	
}
