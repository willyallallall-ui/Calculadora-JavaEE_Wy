<%-- 
    Document   : index
    Created on : 15/03/2026, 09:41:12 PM
    Author     : Willi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calculadora Java EE</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e0e0e0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .calculadora {
            background: linear-gradient(145deg, #c8c8c8, #a0a0a0);
            border-radius: 18px;
            padding: 20px;
            box-shadow: 6px 6px 15px #888, -3px -3px 10px #fff;
            width: 280px;
        }

        /* Pantalla azul */
        .pantalla {
            background: linear-gradient(180deg, #a8d8f0, #5aaed8);
            border-radius: 10px;
            padding: 12px 15px;
            margin-bottom: 15px;
            box-shadow: inset 2px 2px 6px rgba(0,0,0,0.3);
            min-height: 55px;
            text-align: right;
        }
        .pantalla .expresion {
            font-size: 13px;
            color: #1a5a7a;
            min-height: 18px;
        }
        .pantalla .valor {
            font-size: 26px;
            font-weight: bold;
            color: #003355;
            word-break: break-all;
        }

        /* Grilla de botones */
        .botones {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 8px;
        }

        button {
            background: linear-gradient(145deg, #d5d5d5, #b0b0b0);
            border: none;
            border-radius: 8px;
            padding: 14px 0;
            font-size: 16px;
            font-weight: bold;
            color: #333;
            cursor: pointer;
            box-shadow: 3px 3px 6px #888, -1px -1px 4px #fff;
            transition: all 0.1s;
        }
        button:active {
            box-shadow: inset 2px 2px 4px #888;
            transform: scale(0.96);
        }
        button.operacion {
            color: #1a5a9a;
        }
        button.igual {
            background: linear-gradient(145deg, #6ab0e0, #3a80c0);
            color: white;
        }
        button.limpiar {
            background: linear-gradient(145deg, #e08080, #c05050);
            color: white;
            grid-column: span 2;
        }
        button.cuadrado {
            font-size: 13px;
        }

        /* Mensaje resultado/error debajo */
        .mensaje {
            margin-top: 12px;
            text-align: center;
            font-size: 14px;
            min-height: 20px;
            color: #333;
        }
    </style>

    <script>
        var num1 = "";
        var num2 = "";
        var operacion = "";
        var esperandoNum2 = false;
        var soloUnNumero = false; // para cuadrado

        function actualizarPantalla(valor, expresion) {
            document.getElementById("display").innerText = valor || "0";
            document.getElementById("expresion").innerText = expresion || "";
        }

        function presionarNumero(n) {
            if (esperandoNum2) {
                num2 += n;
                actualizarPantalla(num2, num1 + " " + simbolo(operacion));
            } else {
                num1 += n;
                actualizarPantalla(num1, "");
            }
        }

        function presionarPunto() {
            if (esperandoNum2) {
                if (!num2.includes(".")) num2 += ".";
                actualizarPantalla(num2, num1 + " " + simbolo(operacion));
            } else {
                if (!num1.includes(".")) num1 += ".";
                actualizarPantalla(num1, "");
            }
        }

        function presionarOperacion(op) {
            if (num1 === "") return;
            operacion = op;
            if (op === "square") {
                // Calcular inmediatamente
                enviarFormulario();
            } else {
                esperandoNum2 = true;
                actualizarPantalla(num1, num1 + " " + simbolo(op));
            }
        }

        function simbolo(op) {
            switch(op) {
                case "add":      return "+";
                case "subtract": return "-";
                case "multiply": return "×";
                case "divide":   return "÷";
                case "modulo":   return "%";
                case "square":   return "²";
            }
            return "";
        }

        function limpiar() {
            num1 = ""; num2 = ""; operacion = ""; esperandoNum2 = false;
            actualizarPantalla("0", "");
            document.getElementById("mensaje").innerText = "";
        }

        function enviarFormulario() {
            if (num1 === "") return;
            if (operacion !== "square" && num2 === "") return;
            document.getElementById("fNum1").value = num1;
            document.getElementById("fNum2").value = num2;
            document.getElementById("fOp").value = operacion;
            document.getElementById("fCalc").submit();
        }
    </script>
</head>
<body>

<div class="calculadora">

    <!-- Pantalla -->
    <div class="pantalla">
        <div class="expresion" id="expresion">
            <% if (request.getAttribute("result") != null && !request.getAttribute("result").toString().isEmpty()) { %>
                ${result}
            <% } %>
        </div>
        <div class="valor" id="display">
            <% if (request.getAttribute("error") != null && !request.getAttribute("error").toString().isEmpty()) { %>
                ERR
            <% } else { %>
                0
            <% } %>
        </div>
    </div>

    <!-- Botones -->
    <div class="botones">

        <!-- Fila 1 -->
        <button class="limpiar" onclick="limpiar()">C</button>
        <button class="operacion cuadrado" onclick="presionarOperacion('square')">x²</button>
        <button class="operacion" onclick="presionarOperacion('divide')">/</button>

        <!-- Fila 2 -->
        <button onclick="presionarNumero('7')">7</button>
        <button onclick="presionarNumero('8')">8</button>
        <button onclick="presionarNumero('9')">9</button>
        <button class="operacion" onclick="presionarOperacion('multiply')">*</button>

        <!-- Fila 3 -->
        <button onclick="presionarNumero('4')">4</button>
        <button onclick="presionarNumero('5')">5</button>
        <button onclick="presionarNumero('6')">6</button>
        <button class="operacion" onclick="presionarOperacion('subtract')">-</button>

        <!-- Fila 4 -->
        <button onclick="presionarNumero('1')">1</button>
        <button onclick="presionarNumero('2')">2</button>
        <button onclick="presionarNumero('3')">3</button>
        <button class="operacion" onclick="presionarOperacion('add')">+</button>

        <!-- Fila 5 -->
        <button onclick="presionarNumero('0')">0</button>
        <button onclick="presionarPunto()">.</button>
        <button class="operacion" onclick="presionarOperacion('modulo')">%</button>
        <button class="igual" onclick="enviarFormulario()">=</button>

    </div>

    <div class="mensaje" id="mensaje">
        <% if (request.getAttribute("error") != null && !request.getAttribute("error").toString().isEmpty()) { %>
            ⚠ ${error}
        <% } %>
    </div>

</div>

<!-- Formulario oculto que envía al servlet -->
<form id="fCalc" action="calculate" method="post" style="display:none">
    <input type="hidden" id="fNum1" name="num1"/>
    <input type="hidden" id="fNum2" name="num2"/>
    <input type="hidden" id="fOp"   name="operation"/>
</form>

</body>
</html>