package com.deloitte.service;

import com.deloitte.model.User;

public interface UserService {
	
	void registerUser(User user);
	
	User loginUser(String email, String password);
	
	


	}


