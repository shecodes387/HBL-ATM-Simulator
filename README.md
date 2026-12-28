# 🏧 HBL ATM Simulator

16-Bit x86 Assembly Language Project

## 📌 Overview

HBL ATM Simulator is a console-based ATM simulation project developed using 16-bit x86 Assembly Language.

The application provides a simple ATM banking interface that allows users to authenticate using a four-digit PIN and perform basic banking operations.

It uses DOS interrupts for keyboard input, screen output, and program termination, along with assembly-level arithmetic and memory operations.

This project demonstrates fundamental low-level programming concepts and practical implementation of an interactive ATM system.

## ✨ Features

- **PIN Authentication:** Secure-style login interface using a four-digit PIN.
- **Masked PIN Input:** Displays asterisks (*) instead of entered PIN digits.
- **Balance Inquiry:** Check the current account balance.
- **Cash Deposit:** Add money to the account balance.
- **Cash Withdrawal:** Withdraw money after checking available balance.
- **Insufficient Balance Detection:** Prevents withdrawals exceeding the available balance.
- **Interactive ATM Menu:** Provides options for different banking operations.
- **Colorful DOS Interface:** Uses BIOS video interrupts for colored text output.
- **Session Management:** Provides logout and exit functionality.
- **Input and Output Handling:** Uses DOS interrupts for keyboard input and displaying information.

## 🛠️ Technologies Used

- Programming Language: 16-Bit x86 Assembly Language
- Assembler: NASM (Netwide Assembler)
- Execution Environment: DOS
- Emulator: DOSBox
- Memory Model: 16-Bit Real Mode
- Program Format: COM Executable
- **Interrupts:**
  - INT 10h – BIOS Video Services
  - INT 21h – DOS Services
- **Core Concepts:**
  - Registers and Memory
  - Arithmetic Operations
  - Conditional Jumps
  - Loops
  - Procedures and Subroutines
  - Stack Operations
  - Keyboard Input and Screen Output
  - PIN Verification

## ▶️ How to Run

**Prerequisites**

Before running the project, install:

1. NASM (Netwide Assembler)
2. DOSBox Emulator
3. Windows, Linux, or macOS

**Step 1:** Clone the Repository

Open your terminal and execute:

git clone https://github.com/shecodes387/HBL-ATM-Assembly-Project.git

**Step 2:** Navigate to the Project Folder

cd HBL-ATM-Assembly-Project

**Step 3:** Assemble the Source Code

Use NASM to generate the DOS COM executable:

nasm -f bin src/hbl_atm.asm -o hbl_atm.com

**Step 4:** Open DOSBox

Launch the DOSBox emulator.

Mount your project directory as a virtual drive.

For example, on Windows:

mount c C:\path\to\HBL-ATM-Assembly-Project

Then execute:

c:
hbl_atm.com

The ATM simulator will start inside DOSBox.

# 🔐 Default Login Credentials

   **Credential| Value**
     
            PIN| 1234 
            
Initial Balance| Rs. 10,000

# 💳 Available ATM Operations

**Option| Operation** 

       1| Check Balance

       2| Deposit Cash

       3| Withdraw Cash

       4| Logout & Exit

# 🎯 Project Objective

The objective of this project is to understand and implement fundamental Assembly Language concepts through a practical ATM simulation.

It demonstrates how low-level instructions, registers, memory, interrupts, arithmetic operations, and conditional branching can be used to develop an interactive application.

# 🚀 Future Improvements

- Multiple user accounts.
- Improved PIN security.
- Transaction history.
- Input validation for deposit and withdrawal.
- PIN change functionality.
- More advanced ATM interface.
- Persistent account balance storage.

# 👩‍💻 Author

**Nida Eman**

BS Computer Science

University of Mianwali, Pakistan

---


⭐ If you find this project interesting, don't forget to star the repository!
