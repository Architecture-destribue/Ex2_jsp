<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Calculette JSP</title>
</head>
<body>
    <h2>Calculette</h2>
    <form method="post" action="calculette.jsp">
        Nombre 1 : <input type="text" name="op1"><br><br>
        Nombre 2 : <input type="text" name="op2"><br><br>
        Opération :
        <select name="operation">
            <option value="add">Addition</option>
            <option value="sub">Soustraction</option>
            <option value="mul">Multiplication</option>
            <option value="div">Division</option>
        </select><br><br>
        <input type="submit" value="Calculer">
    </form>

    <%
        String op1 = request.getParameter("op1");
        String op2 = request.getParameter("op2");
        String operation = request.getParameter("operation");

        if(op1 != null && op2 != null && operation != null){
            try {
                double a = Double.parseDouble(op1);
                double b = Double.parseDouble(op2);
                double res = 0;

                switch(operation){
                    case "add": res = a + b; break;
                    case "sub": res = a - b; break;
                    case "mul": res = a * b; break;
                    case "div": res = b!=0 ? a / b : Double.NaN; break;
                }
    %>
        <h3>Résultat : <%= res %></h3>
    <%
            } catch(NumberFormatException e){
    %>
        <p style="color:red;">Veuillez entrer des nombres valides.</p>
    <%
            }
        }
    %>
</body>
</html>