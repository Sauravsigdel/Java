# Tomcat Practice

This is a separate servlet and JSP practice app that targets Tomcat 10.1+.

## What is included

- A servlet at `/hello`
- A demo servlet at `/demo`
- A JSP form at `index.jsp`
- A JSP view under `WEB-INF/views/hello.jsp`
- A JSP result page under `WEB-INF/views/demo.jsp`
- A plain Tomcat exploded-app build using `javac`

## Requirements

- JDK 11 or newer
- Tomcat 10.1+ installed locally
- The `TOMCAT_HOME` environment variable set to your Tomcat install folder

## Build

```powershell
cd tomcat-practice
.\build.ps1
.\deploy.ps1
```

Then start Tomcat. If it is already running, reload after deploy.

Open these pages in your browser:

```text
http://localhost:8080/tomcat-practice/
http://localhost:8080/tomcat-practice/hello?name=Saura
http://localhost:8080/tomcat-practice/demo?first=10&second=20
```

## Practice ideas

- Add form handling with `doPost`
- Add a second servlet and forward to another JSP
- Read query parameters and validation errors
- Add JSTL loops and conditionals
