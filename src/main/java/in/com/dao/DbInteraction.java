package in.com.dao;

import java.net.Authenticator.RequestorType;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

import jakarta.servlet.http.HttpSession;
import in.com.dao.ConnectionClass;
import in.com.dto.*;

public class DbInteraction {

	public static Account login(String email, String pass) throws SQLException, ClassNotFoundException {

		String qry = "select * from bank.account where email= ? and pass=?";
		PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

		pstmt.setString(1, email);
		pstmt.setString(2, pass);

		ResultSet res = pstmt.executeQuery();
		Account ref1 = null;
		// System.out.println(res.next());
		while (res.next()) {
			Account ref = new Account();
			ref.setAccnum(res.getString(1));
			ref.setAccname(res.getString(2));
			ref.setEmail(res.getString(3));
			ref.setPhone(res.getLong(4));
			ref.setInitialbalance(res.getDouble(5));
			ref.setPass(res.getString(6));
			ref1 = ref;
		}

		return ref1;

	}

	public static Account createAccount(Account a) {
		Account ref = null;
		try {

			String type = "Account Creation";
			String qry = "insert into bank.account values(?,?,?,?,?,?)";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

			pstmt.setString(1, a.getAccnum());
			pstmt.setString(2, a.getAccname());
			pstmt.setString(3, a.getEmail());
			pstmt.setLong(4, a.getPhone());
			pstmt.setDouble(5, a.getInitialbalance());
			pstmt.setString(6, a.getPass());

			int res = pstmt.executeUpdate();
			if (res > 0) {
				System.out.println("Account created successfully " + a.getAccname());
				String Status = "Account created successfully";
				String details = null;
				LocalDateTime datetime = LocalDateTime.now();
				Transaction(type, Status, details, datetime, a.getAccnum());
				return ref = a;

			}

		} catch (SQLException | ClassNotFoundException e) {

			e.printStackTrace();
		}
		return ref;
	}

	public static void withdraw(double withamount, double amount, HttpSession hs) {
		try {
			String type = "Withdraw";
			String accountnum = (String) hs.getAttribute("account");
			System.out.println(withamount);
			if (withamount <= amount && withamount > 0) {
				amount = amount - withamount;
				hs.setAttribute("balance", amount);
				System.out.println(amount);
				String qry = "update bank.account set Initialbalance=? where accnum=?";
				PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

				pstmt.setDouble(1, amount);
				pstmt.setString(2, accountnum);
				System.out.println(accountnum);
				int res = pstmt.executeUpdate();
				System.out.println(res);
				if (res > 0) {
					String Status = "Withdraw successfull";
					String details = withamount + " rs";
					LocalDateTime datetime = LocalDateTime.now();
					Transaction(type, Status, details, datetime, accountnum);
					hs.setAttribute("status", Status);

				} else {
					System.out.println("Unsuccessfull");
				}
			} else {
				String Status = " Unsuccessfully";
				String details = "inavlid amount";
				LocalDateTime datetime = LocalDateTime.now();
				Transaction(type, Status, details, datetime, accountnum);
				System.out.println("Invalid amount ");
				hs.setAttribute("status", Status);

			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public static void deposit(double depoamount, double amount, HttpSession hs) {

		try {
			String type = "Deposit";
			String accountnum = (String) hs.getAttribute("account");
			if (depoamount > 0) {
				amount = amount + depoamount;
				hs.setAttribute("balance", amount);
				String qry = "update bank.account set Initialbalance=? where accnum=?";
				PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

				pstmt.setDouble(1, amount);
				pstmt.setString(2, accountnum);

				int res = pstmt.executeUpdate();
				if (res > 0) {
					String Status = "Deposit successfull";
					String details = depoamount + " rs";
					LocalDateTime datetime = LocalDateTime.now();
					Transaction(type, Status, details, datetime, accountnum);

					System.out.println("Amount Deposited Successfull");
				} else {

					System.out.println("Unsuccessfull");
				}
			} else {
				System.out.println("Invalid amount ");
				String Status = " Unsuccessfully";
				String details = "Invalid Amount";
				LocalDateTime datetime = LocalDateTime.now();
				Transaction(type, Status, details, datetime, accountnum);
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public static void Transaction(String type, String status, String details, LocalDateTime datetime, String accnum) {

		try {
			long timestamp = System.currentTimeMillis();
			int random = new Random().nextInt(99999);
			String transID = "TXN" + timestamp + random;

			String qry = "insert into bank.transaction values(?,?,?,?,?,?)";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

			pstmt.setString(1, transID);
			pstmt.setString(2, type);
			pstmt.setString(3, details);
			pstmt.setString(4, status);
			pstmt.setTimestamp(5, Timestamp.valueOf(datetime));
			pstmt.setString(6, accnum);

			int res = pstmt.executeUpdate();

		} catch (SQLException | ClassNotFoundException e) {
			e.printStackTrace();
		}

	}

	public static List<Transaction> transactionDetails(String accnum) {
		ArrayList<Transaction> a = new ArrayList<>();
		try {

			String qry = "select * from bank.transaction where accnum =?";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

			pstmt.setString(1, accnum);

			ResultSet res = pstmt.executeQuery();

			while (res.next()) {
				String id = res.getString(1);
				String type = res.getString(2);
				String details = res.getString(3) == null ? "-------" : res.getString(3);
				String status = res.getString(4);
				String date = res.getTimestamp(5).toString();
				Transaction txn = new Transaction(id, type, details, status, date);
				a.add(txn);

			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return a;

	}

	public static int totalAccounts() {

		try {

			String qry = "select count(*) from bank.account";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);


			ResultSet res = pstmt.executeQuery();

			if (res.next()) {
				int count = res.getInt(1);
				return count;
			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return 0;

	}
	public static int totalTransaction() {

		try {

			String qry = "select count(*) from bank.transaction";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);


			ResultSet res = pstmt.executeQuery();

			if (res.next()) {
				int count = res.getInt(1);
				return count;
			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return 0;

	}
	public static int totalAmount() {

		try {

			String qry = "select sum(Initialbalance) from bank.account";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);


			ResultSet res = pstmt.executeQuery();

			if (res.next()) {
				int count = res.getInt(1);
				return count;
			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return 0;

	}
	public static List<Account> allAccountDetails() {
		ArrayList<Account> a = new ArrayList<>();
		try {

			String qry = "select * from bank.account";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

			

			ResultSet res = pstmt.executeQuery();

			while (res.next()) {
				String accnum = res.getString(1);
				String accname = res.getString(2);
				String email = res.getString(3);
				long phone = res.getLong(4);
				double initialbalance=res.getDouble(5);
				String pass =res.getString(6);
				Account acc = new Account( accnum, accname,  email, phone, pass,  initialbalance);
				a.add(acc);

			}

		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return a;

	}
	public static Account getAccountDetailsbyacc(String id) {
		Account ref1 = null;
		try {

			String qry = "select * from bank.account where accnum=?";
			PreparedStatement pstmt = ConnectionClass.giveConnection().prepareStatement(qry);

			pstmt.setString(1, id);

			

			ResultSet res = pstmt.executeQuery();
			
			// System.out.println(res.next());
			while (res.next()) {
				Account ref = new Account();
				ref.setAccnum(res.getString(1));
				ref.setAccname(res.getString(2));
				ref.setEmail(res.getString(3));
				ref.setPhone(res.getLong(4));
				ref.setInitialbalance(res.getDouble(5));
				ref.setPass(res.getString(6));
				return ref;
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return ref1;

	}
}
