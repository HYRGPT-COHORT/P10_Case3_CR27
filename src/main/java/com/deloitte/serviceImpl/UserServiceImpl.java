package com.deloitte.serviceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.exception.EmailAlreadyExistsException;
import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Service
public class UserServiceImpl implements UserService {

	@Autowired
	private UserDao userDao;

	@Override
	public void registerUser(User user) {
		
		// duplicate email check
		if(userDao.existsByEmail(user.getEmail())) {
			throw new EmailAlreadyExistsException ("Email already registered. Please choose another email","register");
		}
		user.setRole("USER");
		userDao.registerUser(user);
	}

	@Override
	public User loginUser(String email, String password) {
		return userDao.loginUser(email, password);
	}

}