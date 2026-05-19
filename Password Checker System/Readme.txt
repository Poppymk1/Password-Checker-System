# 🔐 8086 Assembly Password Checker

## 📌 Overview
This is a simple 8086 Assembly Language program that simulates a secure password checking system.  
The user gets **3 attempts** to enter the correct 4-digit password. After that, the account is locked.

---

## ⚙️ Features
- 4-digit password authentication
- Input validation using character-by-character comparison
- Limited login attempts (3 tries)
- Account lock mechanism after failures
- Simple DOS interrupt-based I/O

---

## 🔑 Default Password "1234"

## 🧠 How It Works
1. Program prompts user to enter a 4-digit password
2. Input is stored in memory
3. Input is compared with stored password
4. If correct → **Access Granted**
5. If incorrect → attempts decrease
6. After 3 failed attempts → **Account Locked**

---


---

## 💻 How to Run

### 🛠 Requirements
You need an 8086 emulator:
- DOSBox
- TASM / MASM

---

