package com.cognizant.AdventureAtlas.user.dao;

import com.cognizant.AdventureAtlas.user.entity.User;


public interface UserDao {
	public boolean insertUser(User user);
	public boolean validateUser(User user);
	
	public boolean updateName(String userName, int userId);
	public boolean updateEmail(String userEmail, int userId);
	public boolean updatePassword(int userId, String newPassword);
	
//	public List<User> selectAllEmployees();
//	public boolean deleteEmployeeByEmployeeId(int employeeId);
//	public boolean updateLoginPassword(int employeeId, String newPassword);
}