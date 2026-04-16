package com.npm.fin;

import java.util.*;

//Custom Exception
class InSufficientFundsException extends Exception {
 public InSufficientFundsException(String message) {
     super(message);
 }
}

//Account Class
class Account {
 private String accountHolder;
 private double balance;
 private ArrayList<Double> transactions = new ArrayList<>();

 public Account(String accountHolder, double balance) {
     this.accountHolder = accountHolder;
     this.balance = balance;
 }

 public void deposit(double amount) {
     if (amount <= 0) {
         throw new IllegalArgumentException("Invalid deposit amount");
     }
     balance += amount;
     addTransaction(amount);
     System.out.println("Deposited: " + amount);
 }

 public void withdraw(double amount) throws InSufficientFundsException {
     if (amount < 0) {
         throw new IllegalArgumentException("Amount cannot be negative");
     }
     if (amount > balance) {
         throw new InSufficientFundsException("Insufficient Balance!");
     }
     balance -= amount;
     addTransaction(-amount);
     System.out.println("Withdrawn: " + amount);
 }

 private void addTransaction(double amount) {
     if (transactions.size() == 5) {
         transactions.remove(0);
     }
     transactions.add(amount);
 }

 public void printMiniStatement() {
     System.out.println("\n--- Last 5 Transactions ---");
     for (double t : transactions) {
         System.out.println(t);
     }
     System.out.println("Current Balance: " + balance);
 }
}

//Main Class
public class FinSafeApp {
 public static void main(String[] args) {
     Scanner sc = new Scanner(System.in);

     System.out.print("Enter Account Holder Name: ");
     String name = sc.nextLine();

     Account acc = new Account(name, 1000);

     while (true) {
         System.out.println("\n1. Deposit\n2. Withdraw\n3. Mini Statement\n4. Exit");
         System.out.print("Choose option: ");
         int choice = sc.nextInt();

         try {
             switch (choice) {
                 case 1:
                     System.out.print("Enter amount: ");
                     acc.deposit(sc.nextDouble());
                     break;

                 case 2:
                     System.out.print("Enter amount: ");
                     acc.withdraw(sc.nextDouble());
                     break;

                 case 3:
                     acc.printMiniStatement();
                     break;

                 case 4:
                     System.out.println("Thank you!");
                     return;

                 default:
                     System.out.println("Invalid choice!");
             }
         } catch (Exception e) {
             System.out.println("Error: " + e.getMessage());
         }
     }
 }
}