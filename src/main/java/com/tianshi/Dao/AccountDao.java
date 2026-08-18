package com.tianshi.Dao;

import com.tianshi.entity.Account;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface AccountDao {
    //添加数据
    public int addAcount (@Param("account") Account account);

    //user_id查询个人账户
    public List<Account> selectMyAccount (@Param("userId") Integer userId);

}
