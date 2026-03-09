package com.deloitte.dao;

import com.deloitte.model.User;

public interface UserDao {
	void registerUser(User user);
	
	User loginUser(String email,String password);
	
	//to check if the email already exists
	boolean existsByEmail(String email);
	

}
