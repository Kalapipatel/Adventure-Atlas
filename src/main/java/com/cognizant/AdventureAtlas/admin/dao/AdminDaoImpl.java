package com.cognizant.AdventureAtlas.admin.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.cognizant.AdventureAtlas.blog.entity.Blog;
import com.cognizant.AdventureAtlas.user.entity.User;

@Repository
public class AdminDaoImpl implements AdminDao{
	private JdbcTemplate jdbcTemplate;

	@Autowired
	public AdminDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public List<User> selectAllUser(){
		List<User> userList = jdbcTemplate.query("SELECT user_id, username, email, date_of_birth  FROM user_info ORDER BY created_at DESC", getUserRowMapper() );

		System.out.println("User list created of size: " + userList.size());
		return userList;
	}

	@Override
	public boolean deleteUsersByUserId(List<Integer> userIdsToDelete) {
		if (userIdsToDelete == null || userIdsToDelete.isEmpty()) {
			return true;
		}

		System.out.println("user ids to be deleted: " + userIdsToDelete);
		int[][] updateCounts = jdbcTemplate.batchUpdate("DELETE FROM user_info WHERE user_id=?", userIdsToDelete, userIdsToDelete.size(), (ps, userId) -> ps.setInt(1, userId));

		for (int count[] : updateCounts) {
			if (count.length <= 0) {
				return false;
			}
		}

		return true;
	}

	@Override
	public boolean deleteBlogsByBlogIds(List<Integer> blogIdsToDelete) {
		if (blogIdsToDelete == null || blogIdsToDelete.isEmpty()) {
			return true;
		}

		System.out.println("blog ids to be deleted: " + blogIdsToDelete);
		int[][] updateCounts = jdbcTemplate.batchUpdate("DELETE FROM blog WHERE blog_id=?", blogIdsToDelete, blogIdsToDelete.size(), (ps, blogId) -> ps.setInt(1, blogId));

		for (int count[] : updateCounts) {
			if (count.length <= 0) {
				return false;
			}
		}

		return true;
	}

	@Override
	public List<Blog> selectBlogRequests(){
		String sql = "SELECT blog_id, user_id, title, content, image_url, created_at, updated_at, username FROM blog_request ORDER BY created_at DESC";

		List<Blog> blogRequestList = jdbcTemplate.query(sql, getBlogRowMapper() );

		System.out.println("Blog Request list created of size: " + blogRequestList.size());
		return blogRequestList;
	}

	@Override
	public boolean removeRecordFromBlogRequest(int blogId) {
		boolean status = false;
		String sql = "DELETE FROM blog_request WHERE blog_id=?";

		int noOfRows = jdbcTemplate.update(sql, blogId);
		if(noOfRows > 0) {
			status = true;
		}

		return status;
	}

	@Override
	public boolean deleteBlogByBlogId(int blogId) {
		boolean status = false;
		String sql = "DELETE FROM blog WHERE blog_id=?";

		int noOfRows = jdbcTemplate.update(sql, blogId);
		if(noOfRows > 0) {
			status = true;
		}

		return status;
	}

	private RowMapper<User> getUserRowMapper() {
		RowMapper<User> userRowMapper = new RowMapper<User>() {

			@Override
			public User mapRow(ResultSet rs, int rowNum) throws SQLException {
				User user = new User();
				user.setUserId(rs.getInt(1));
				user.setName(rs.getString(2));
				user.setEmail(rs.getString(3));
				user.setDob(rs.getString(4));

				return user;
			}
		};

		return userRowMapper;
	}

	private RowMapper<Blog> getBlogRowMapper() {
		RowMapper<Blog> blogRowMapper = new RowMapper<Blog>() {
			@Override
			public Blog mapRow(ResultSet rs, int rowNum) throws SQLException {
				Blog blog = new Blog();
				blog.setBlogId(rs.getInt(1));
				blog.setUserId(rs.getInt(2));
				blog.setTitle(rs.getString(3));
				blog.setContent(rs.getString(4));
				blog.setImageUrl(rs.getString(5));
				blog.setCreatedAt(rs.getTimestamp(6));
				blog.setUpdatedAt(rs.getTimestamp(7));
				blog.setUserName(rs.getString(8));

				return blog;
			}
		};

		return blogRowMapper;
	}

}
