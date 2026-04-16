# FinSafe – Transaction Validator

## Project Overview
FinSafe is a console-based Java application that simulates a digital wallet system. It validates transactions and prevents overdraft errors.

## Features
- Deposit and withdraw money
- Prevent overdraft using custom exceptions
- Maintain last 5 transaction history
- Display mini statement

## Concepts Used
- Encapsulation (private variables)
- Custom Exception Handling
- ArrayList (Collections)
- Object-Oriented Programming principles

## Project Structure

- Account class: Handles balance and transactions
- InSufficientFundsException: Custom exception class
- FinSafeApp: Main driver program

## How It Works

1. User enters account holder name
2. Initial balance is assigned
3. User can:
   - Deposit money
   - Withdraw money
   - View mini statement
4. Errors handled:
   - Negative amount
   - Insufficient balance

## How to Run

Using Terminal:
javac FinSafeApp.java  
java FinSafeApp  

Using IDE (Eclipse/IntelliJ):
- Create a Java project
- Add the class file
- Run as Java Application

## Tools Used
- Java (JDK 8 or higher)

## Outcome
- Secure transaction processing
- Error handling using exceptions
- Practical understanding of OOP concepts
