package com.tianshi.Utils;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.InputStream;

public class LabUtils {
    private static SqlSessionFactory sqlSessionFactory;

    //ThreadLocal确保每个线程都能使用独立的sqlsession
    private static ThreadLocal<SqlSession> t1 = new ThreadLocal<>();

    //静态代码块
    static {
        try (InputStream is = Resources.getResourceAsStream("mybatis-config.xml")){
            //读取mybatis配置文件
            //创建sqlsessionfactory
            sqlSessionFactory = new SqlSessionFactoryBuilder().build(is);
        }
        catch (Exception e){
            e.printStackTrace();
        }
    }

    //获取sqlsession方法
    public static SqlSession getSqlSession(){
        //尝试从Threadlocal中获取SqlSession
        SqlSession sqlSession = t1.get();
        try{
            if (sqlSession == null){
                //创建sqlsession
                sqlSession = sqlSessionFactory.openSession();

                //将sqlsession对象存入ThreadLocal
                t1.set(sqlSession);
            }
        }
        catch (Exception e){
            e.printStackTrace();
            throw new RuntimeException(e);
        }
        return sqlSession;
    }

    //关闭sqlsession的方法
    public static void close(){
        SqlSession sqlSession = t1.get();
        t1.remove();
        if (sqlSession != null){
            try {
                sqlSession.commit();
            } finally {
                sqlSession.close();
            }
        }
    }

    // 回滚并关闭 session（异常时调用）
    public static void rollbackAndClose(){
        SqlSession sqlSession = t1.get();
        t1.remove();
        if (sqlSession != null){
            try {
                sqlSession.rollback();
            } finally {
                sqlSession.close();
            }
        }
    }

    public static SqlSession getSqlsession1(){
        return sqlSessionFactory.openSession();
    }
}
