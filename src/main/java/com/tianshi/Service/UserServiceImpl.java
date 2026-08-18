package com.tianshi.Service;

import com.tianshi.Dao.AccountDao;
import com.tianshi.Dao.UserDao;
import com.tianshi.Utils.LabUtils;
import com.tianshi.entity.Account;
import com.tianshi.entity.User;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class UserServiceImpl implements UserService{
    @Override
    public int addUser(User user) {
        // 1. 获取SqlSession（默认手动提交事务）
        SqlSession sqlSession = LabUtils.getSqlSession();
        UserDao userDao = sqlSession.getMapper(UserDao.class);

        try {
            // 2. 业务逻辑1：先查询用户名是否已存在
            User existUsers = userDao.selectUser(user.getUsername());
            if (existUsers != null && !existUsers.getUsername().isEmpty()) {
                // 用户名已存在，返回-1
                return -1;
            }

            // 3. 业务逻辑2：用户名不存在，执行插入
            int rows = userDao.addUser(user);

            // 4. 提交事务（MyBatis默认手动提交，必须显式调用）
            sqlSession.commit();

            // 5. 返回受影响的行数（1=成功）
            return rows;

        } catch (Exception e) {
            // 出现异常，回滚事务
            sqlSession.rollback();
            e.printStackTrace();
            // 数据库操作失败，返回0
            return 0;
        }
    }

    @Override
    public User selectUser(String username) {
        try {
            SqlSession sqlSession = LabUtils.getSqlSession();
            UserDao userDao = sqlSession.getMapper(UserDao.class);
            User user = userDao.selectUser(username);
            return user;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public int registerUser(User user) {
        SqlSession sqlSession = LabUtils.getSqlSession();
        UserDao userDao = sqlSession.getMapper(UserDao.class);
        AccountDao accountDao = sqlSession.getMapper(AccountDao.class);

        try {
            // 1. 检查用户名是否已存在
            User existUsers = userDao.selectUser(user.getUsername());
            if (existUsers != null && !existUsers.getUsername().isEmpty()) {
                return -1; // 用户名已存在
            }

            // 2. 插入用户
            int userRows = userDao.addUser(user);
            if (userRows <= 0) {
                sqlSession.rollback();
                return 0;
            }

            // 3. 插入账户（user.getId() 已通过 MyBatis useGeneratedKeys 回填）
            Account account = new Account(null, 0.0, user.getId(), null);
            int accRows = accountDao.addAcount(account);
            if (accRows <= 0) {
                sqlSession.rollback();
                return 0;
            }

            // 4. 统一提交（用户+账户一起落库，原子操作）
            sqlSession.commit();
            return userRows;
        } catch (Exception e) {
            sqlSession.rollback();
            e.printStackTrace();
            return 0;
        }
    }
}
