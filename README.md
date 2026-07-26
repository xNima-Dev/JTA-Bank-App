# JTA Bank Application 🏦

![JTA Bank Cover](<img width="1279" height="750" alt="Screenshot 2026-07-26 at 10 33 48" src="https://github.com/user-attachments/assets/61f3858f-ff77-4df2-9321-7e287a09d8bd" />
)

A robust, enterprise-grade banking web application built with **Java EE (Jakarta EE)**, **EJB (Enterprise JavaBeans)**, and **JPA (Java Persistence API)**. It features a modern, premium **Dark Mode Glassmorphism** user interface.

## 🚀 Features

- **User Authentication**: Secure Registration and Login system.
- **Account Management**: Users can create and manage multiple bank accounts (Savings, Current).
- **Core Transactions**:
  - **Deposit**: Add funds to any of your accounts securely.
  - **Withdraw**: Withdraw funds with real-time balance checks and insufficient funds validation.
  - **Transfer**: Transfer money seamlessly between accounts.
- **Transaction History**: View detailed logs of all past transactions.
- **Premium UI/UX**: Custom CSS featuring dark mode, glassmorphism, responsive cards, and micro-animations.

## 🛠️ Technology Stack

- **Backend**: Java / Jakarta EE
- **Business Logic**: EJB (Stateless Session Beans)
- **Persistence / Database**: JPA (Hibernate / EclipseLink) & MySQL (via BankPU)
- **Frontend**: JSP (JavaServer Pages), Servlets, Vanilla CSS, HTML5
- **Server**: Apache Tomcat / TomEE / GlassFish (or any Java EE compliant application server)
- **Build Tool**: Maven

## 📸 Screenshots

*(Replace these placeholder links with actual screenshots of your application)*

| Dashboard | Transfer Funds |
| --- | --- |
| ![Dashboard](https://via.placeholder.com/500x300/1e1b4b/ffffff?text=Dashboard+Screenshot) | ![Transfer](https://via.placeholder.com/500x300/1e1b4b/ffffff?text=Transfer+Screenshot) |

## ⚙️ Setup and Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/JTA-Bank-App.git
   ```

2. **Configure Database:**
   - Create a relational database (e.g., MySQL) and name it according to your `persistence.xml` settings (`BankPU`).
   - Update your `persistence.xml` (located in `src/main/resources/META-INF/`) with your database credentials.

3. **Build the Project:**
   ```bash
   mvn clean install
   ```

4. **Deploy:**
   - Deploy the generated `.war` file located in the `target/` directory to your Java EE application server (e.g., Tomcat, GlassFish).
   - Alternatively, run it directly from your IDE (IntelliJ / Eclipse).

5. **Access the Application:**
   - Open your browser and navigate to `http://localhost:8080/JTA-Bank-App/` (port may vary based on your server configuration).

## 💡 Architecture Highlight
The application relies heavily on **EJB Container-Managed Transactions (CMT)**. Services like `TransferService` and `DepositService` are marked with `@TransactionAttribute(TransactionAttributeType.REQUIRED)` to ensure ACID properties during financial transactions.

## 🤝 Contributing
Contributions, issues, and feature requests are welcome!

---
*Designed & Developed with ❤️ by [Your Name]*
