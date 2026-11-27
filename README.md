# Personal Profile Web Application

Individual Assignment 1 for **CSC584 (Enterprise Programming)**.  
A web application built with **HTML5**, **CSS3**, **Java Servlet (Jakarta EE 10)**, and **JavaServer Pages (JSP)** that collects user profile details via an HTTP `POST` request and renders a formatted profile page without requiring a database.

## Tech Stack
* **Language:** Java (OpenJDK 17 / 21)
* **Build Tool:** Java Ant
* **Web / API:** Jakarta EE 10 (`jakarta.servlet.*`), JSP (EL)
* **Server:** GlassFish Server 7.0.0
* **Frontend:** HTML5, CSS3 (Dark Slate Bento layout)

## Project Structure
```text
PersonalProfileApp/
├── src/
│   └── java/
│       └── com/
│           └── profile/
│               └── ProfileServlet.java
├── web/
│   ├── index.html
│   └── profile.jsp
└── README.md
