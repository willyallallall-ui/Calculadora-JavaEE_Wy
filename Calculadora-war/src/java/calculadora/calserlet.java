/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package calculadora;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 *
 * @author Willi
 */
public class calserlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @EJB
    private CalBeanLocal CalBean;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String result = "";
        String error = "";

        try {
            String operation = request.getParameter("operation");

            if (operation != null) {
                double num1 = Double.parseDouble(request.getParameter("num1"));

                if ("square".equals(operation)) {
                    double res = CalBean.square(num1);
                    result = num1 + "² = " + formatResult(res);
                } else {
                    double num2 = Double.parseDouble(request.getParameter("num2"));
                    double res;

                    switch (operation) {
                        case "add":
                            res = CalBean.add(num1, num2);
                            result = num1 + " + " + num2 + " = " + formatResult(res);
                            break;
                        case "subtract":
                            res = CalBean.subtract(num1, num2);
                            result = num1 + " - " + num2 + " = " + formatResult(res);
                            break;
                        case "multiply":
                            res = CalBean.multiply(num1, num2);
                            result = num1 + " × " + num2 + " = " + formatResult(res);
                            break;
                        case "divide":
                            res = CalBean.divide(num1, num2);
                            result = num1 + " ÷ " + num2 + " = " + formatResult(res);
                            break;
                        case "modulo":
                            res = CalBean.modulo(num1, num2);
                            result = num1 + " % " + num2 + " = " + formatResult(res);
                            break;
                        default:
                            error = "Operación no reconocida.";
                    }
                }
            }
        } catch (ArithmeticException e) {
            error = "Error matemático: " + e.getMessage();
        } catch (NumberFormatException e) {
            error = "Por favor ingrese números válidos.";
        }

        request.setAttribute("result", result);
        request.setAttribute("error", error);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    private String formatResult(double value) {
        if (value == (long) value)
            return String.valueOf((long) value);
        return String.valueOf(value);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet Calculadora";
    }

}
