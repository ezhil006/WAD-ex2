<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.*, in.kce.wad.model.ElectricityBill, in.kce.wad.dao.ElectricityBillDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Electricity Bill List</title>
    <style>
        * { box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #064e3b, #0d9488, #34d399);
            padding: 40px 20px;
        }
        .container {
            max-width: 820px;
            margin: 0 auto;
            background: #fff;
            padding: 32px;
            border-radius: 16px;
            box-shadow: 0 20px 45px rgba(0,0,0,0.28);
        }
        .header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 10px;
        }
        h2 { margin: 0; color: #064e3b; }
        .btn-add {
            padding: 10px 18px;
            background: #059669;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.9rem;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
        }
        th {
            background: #064e3b;
            color: #a7f3d0;
            padding: 14px;
            text-align: left;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        td { padding: 13px 14px; border-bottom: 1px solid #e5e7eb; color: #1f2937; }
        tr:nth-child(even) td { background: #f0fdf4; }
        tr:hover td { background: #d1fae5; }
        .month-pill {
            display: inline-block;
            background: #ccfbf1;
            color: #0f766e;
            padding: 4px 10px;
            border-radius: 14px;
            font-weight: 600;
            font-size: 0.85rem;
        }
        .footer {
            margin-top: 24px; padding-top: 12px;
            border-top: 1px dashed #d1d5db; font-size: 0.82rem;
            color: #6b7280; text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header-row">
            <h2>&#128202; Electricity Bill Records (MySQL)</h2>
            <a href="add.html" class="btn-add">+ Add Another Bill</a>
        </div>
        <%
            ElectricityBillDAO dao = new ElectricityBillDAO();
            List<ElectricityBill> bills = dao.getAllBills();
        %>
        <table>
            <tr>
                <th>ID</th>
                <th>Consumer No</th>
                <th>Units</th>
                <th>Tariff (Rs.)</th>
                <th>Month</th>
            </tr>
            <% for (ElectricityBill b : bills) { %>
            <tr>
                <td>#<%= b.getId() %></td>
                <td><b><%= b.getConsumerNo() %></b></td>
                <td><%= b.getUnits() %> kWh</td>
                <td>Rs. <%= b.getTariff() %></td>
                <td><span class="month-pill"><%= b.getBillMonth() %></span></td>
            </tr>
            <% } %>
        </table>
        <div class="footer">
            Student: 717823FXXX | Server time: <%= new Date() %>
        </div>
    </div>
</body>
</html>