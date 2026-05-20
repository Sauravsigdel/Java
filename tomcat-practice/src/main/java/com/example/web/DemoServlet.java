package com.example.web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/demo")
public class DemoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String firstNumberText = request.getParameter("first");
        String secondNumberText = request.getParameter("second");

        int firstNumber = parseNumber(firstNumberText);
        int secondNumber = parseNumber(secondNumberText);
        int sum = firstNumber + secondNumber;

        request.setAttribute("first", firstNumber);
        request.setAttribute("second", secondNumber);
        request.setAttribute("sum", sum);
        request.getRequestDispatcher("/WEB-INF/views/demo.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private int parseNumber(String value) {
        if (value == null || value.trim().isEmpty()) {
            return 0;
        }

        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException exception) {
            return 0;
        }
    }
}
