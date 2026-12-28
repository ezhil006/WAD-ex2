<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.Date, in.kce.wad.model.ElectricityBill, in.kce.wad.dao.ElectricityBillDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Record Saved</title>
    <style>
        * { box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #064e3b, #0d9488, #34d399);
            padding: 20px;
        }
        .card {
            background: #fff;
            max-width: 440px;
            width: 100%;
            padding: 36px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 20px 45px rgba(0,0,0,0.28);
        }
        .check {
            width: 64px; height: 64px; line-height: 64px;
            border-radius: 50%; background: #d1fae5; color: #059669;
            font-size: 32px; font-weight: bold; margin: 0 auto 14px;
        }
        h2 { color: #064e3b; margin: 0 0 8px; }
        .btn {
            display: inline-block; margin-top: 16px; padding: 12px 24px;
            background: #059669; color: #fff; text-decoration: none;
            border-radius: 10px; font-weight: 700;
        }
        .footer {
            margin-top: 24px; padding-top: 12px;
            border-top: 1px dashed #d1d5db; font-size: 0.82rem; color: #6b7280;
        }
    </style>
</head>
<body>
    <%
        ElectricityBill bill = new ElectricityBill();
        bill.setConsumerNo(request.getParameter("consumerNo"));
        bill.setUnits(Integer.parseInt(request.getParameter("units")));
        bill.setTariff(Double.parseDouble(request.getParameter("tariff")));
        bill.setBillMonth(request.getParameter("billMonth"));

        ElectricityBillDAO dao = new ElectricityBillDAO();
        dao.insertBill(bill);
    %>
    <div class="card">
        <div class="check">&#10003;</div>
        <h2>Record Saved!</h2>
        <p style="color:#4b5563;">Bill for <b><%= bill.getConsumerNo() %></b> has been saved to MySQL.</p>
        <a href="list.jsp" class="btn">View All Bills &#10140;</a>
        <div class="footer">
            Student: 717823FXXX | Server time: <%= new Date() %>
        </div>
    </div>
</body>
</html>