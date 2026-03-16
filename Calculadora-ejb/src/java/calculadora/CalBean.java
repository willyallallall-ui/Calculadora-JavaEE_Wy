/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package calculadora;

import javax.ejb.Stateless;

/**
 *
 * @author Willi
 */
@Stateless
public class CalBean implements CalBeanLocal {

    // Add business logic below. (Right-click in editor and choose
    // "Insert Code > Add Business Method")
    @Override
    public double add(double a, double b) {
        return a + b;
    }

    @Override
    public double subtract(double a, double b) {
        return a - b;
    }

    @Override
    public double multiply(double a, double b) {
        return a * b;
    }

    @Override
    public double divide(double a, double b) {
        if (b == 0) throw new ArithmeticException("No se puede dividir por cero");
        return a / b;
    }

    @Override
    public double modulo(double a, double b) {
        if (b == 0) throw new ArithmeticException("No se puede calcular módulo con cero");
        return a % b;
    }

    @Override
    public double square(double a) {
        return a * a;
    }
}
