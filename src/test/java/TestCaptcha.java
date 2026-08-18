import cn.hutool.captcha.CaptchaUtil;
import cn.hutool.captcha.LineCaptcha;

import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.util.Scanner;

public class TestCaptcha {
    public static void main(String[] args) throws FileNotFoundException {
        //创建验证码
        //                                                     宽          高        字符数       干扰线数量
        LineCaptcha lineCaptcha = CaptchaUtil.createLineCaptcha(200,40,4,50);

        //获得生成的验证码真实码值
        String code = lineCaptcha.getCode();
        System.out.println(code);

        //将验证码图片输出到d盘根目录
        lineCaptcha.write(new FileOutputStream("D:/text.png"));

        System.out.println("请输入验证码：");
        Scanner scanner = new Scanner(System.in);
        String captch = scanner.next();

        //equalsIgnoreCase取消判断大小写
        if (captch.equals(code)){
            System.out.println("验证码正确！");
        }
        else {
            System.out.println("验证码错误！");
        }
    }
}
