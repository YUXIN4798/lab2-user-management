package com.tianshi.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class User implements Serializable {
    private Integer id;
    private String username;
    private String password;


    private Account account;
    private Double balance;
    public Double getBalance(){
        if (account == null){
            return 0.0;
        }
        return account.getBalance();
    }

    public void setBalance(Double balance){
        this.account.setBalance(balance);
    }
}
