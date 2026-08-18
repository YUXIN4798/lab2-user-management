package com.tianshi.Service;

import com.tianshi.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserService {
    //添加数据
    public int addUser (@Param("user") User user);

    //用户名查询数据
    public User selectUser (@Param("username") String username);

    //注册用户（原子操作：创建用户+创建账户，同一事务）
    public int registerUser(User user);
}
