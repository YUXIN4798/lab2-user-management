package com.tianshi.Dao;

import com.tianshi.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserDao {
    //添加数据
    public int addUser (@Param("user") User user);

    //用户名查询数据
    public User selectUser (@Param("username") String username);

    //id查询用户
    public User selectUserById (@Param("id") Integer id);

    //查询所有用户
    public List<User> selectUserAll ();

    //根据id删除用户
    public int deleteUser (@Param("id") Integer id);

    //修改用户信息
    public int updateUser (User user);

    //修改个人资料（仅用户名和密码）
    public int updateOwnInfo (@Param("user") User user);
}
