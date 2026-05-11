package com.cognizant.AdventureAtlas.user.dao;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.cognizant.AdventureAtlas.user.entity.User;


@Repository
public class UserDaoImpl implements UserDao {
	private JdbcTemplate jdbcTemplate;

	@Autowired
	public UserDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public boolean insertUser(User user) {
		boolean status = false;

		int noOfRows = jdbcTemplate.update("INSERT INTO user_info (username, email, password, date_of_birth) VALUES(?,?,?,?)", user.getName(), user.getEmail(), user.getPassword(), user.getDob() );
		
		if (noOfRows != 0) {
			status = true;
		}

		return status;
	}

	@Override
	public boolean validateUser(User user) {
		boolean status = false;

		try {
			User resultEmployee = jdbcTemplate.queryForObject(
					"SELECT user_id, username, email, password, date_of_birth FROM user_info WHERE email = ? AND password = ?",
					getUserRowMapper(), user.getEmail(), user.getPassword() );

			
			user.setUserId(resultEmployee.getUserId());
			user.setName(resultEmployee.getName());
			user.setDob(resultEmployee.getDob());

			status = true;
		} catch (EmptyResultDataAccessException erdaEx) {
			erdaEx.printStackTrace();
		}

		return status;
	}
	
	@Override
	public boolean updateName(String userName, int userId) {
		boolean status = false;
		
		int noOfRows = jdbcTemplate.update("UPDATE user_info SET username=? WHERE user_id=?", userName, userId);
		
		if(noOfRows != 0) {
			status = true;
		}
		
		return status;
	}
	
	@Override
	public boolean updateEmail(String userEmail, int userId) {
		boolean status = false;
		
		int noOfRows = jdbcTemplate.update("UPDATE user_info SET email=? WHERE user_id=?", userEmail, userId);
		
		if(noOfRows != 0) {
			status = true;
		}
		
		return status;
	}
	
	@Override
	public boolean updatePassword(int userId, String newPassword) {
		boolean status = false;
		
		int noOfRows = jdbcTemplate.update("UPDATE user_info SET password=? WHERE user_id=?", newPassword, userId);
		if (noOfRows != 0) {
			status = true;
		}
		
		return status;
	}

//	@Override
//	public List<User> selectAllEmployees() {
//		List<User> employeesList = jdbcTemplate.query(
//				"SELECT id, first_name, second_name, email_address, password FROM employee_information",
//				getEmployeeRowMapper());
//
//		return employeesList;
//	}
	
//	@Override
//	public boolean deleteEmployeeByEmployeeId(int employeeId) {
//		boolean status = false;
//		
//		int noOfRows = jdbcTemplate.update("DELETE FROM employee_information WHERE id=?", employeeId);
//		if (noOfRows != 0) {
//			status = true;
//		}
//		
//		return status;
//	}
//	
//	@Override
//	public boolean updateLoginPassword(int employeeId, String newPassword) {
//		boolean status = false;
//		
//		int noOfRows = jdbcTemplate.update("UPDATE employee_information SET password=? WHERE id=?", newPassword, employeeId);
//		if (noOfRows != 0) {
//			status = true;
//		}
//		
//		return status;
//	}

	private RowMapper<User> getUserRowMapper() {
		RowMapper<User> userRowMapper = new RowMapper<User>() {
			
			@Override
			public User mapRow(ResultSet rs, int rowNum) throws SQLException {
				User user = new User();
				user.setUserId(rs.getInt(1));
				user.setName(rs.getString(2));
				user.setEmail(rs.getString(3));
				user.setPassword(rs.getString(4));
				user.setDob(rs.getString(5));

				return user;
			}
		};

		return userRowMapper;
	}
	
}