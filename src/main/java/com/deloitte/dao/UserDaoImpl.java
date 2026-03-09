package com.deloitte.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.UserRowMapper;
import com.deloitte.model.User;

@Repository
public class UserDaoImpl implements UserDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public void registerUser(User user) {

		String sql = "INSERT INTO user(email,password,role) VALUES(?,?,?)";
		jdbcTemplate.update(sql, user.getEmail(), user.getPassword(), user.getRole());

	}

	@Override
	public User loginUser(String email, String password) {

		String sql = "SELECT * FROM user WHERE email=? AND password=?";
		try {
			return jdbcTemplate.queryForObject(sql, new UserRowMapper(), email, password);
		} 
		catch (Exception e) {
			return null;
		}

	}
	
	// to check if an email already exists wile signing up

	@Override
	public boolean existsByEmail(String email) {
		// TODO Auto-generated method stub
		String sql="select count(*) from user where email=?";
		Integer count=jdbcTemplate.queryForObject(sql,  Integer.class,email);
		return count!=null&& count>0;
	}

}
