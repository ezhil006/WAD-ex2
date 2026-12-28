package in.kce.wad.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.kce.wad.model.ElectricityBill;
import in.kce.wad.util.DBUtil;

public class ElectricityBillDAO {

    public void insertBill(ElectricityBill bill) throws Exception {
        String sql = "INSERT INTO electricity_bills (consumer_no, units, tariff, bill_month) VALUES (?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, bill.getConsumerNo());
            ps.setInt(2, bill.getUnits());
            ps.setDouble(3, bill.getTariff());
            ps.setString(4, bill.getBillMonth());
            ps.executeUpdate();
        }
    }

    public List<ElectricityBill> getAllBills() throws Exception {
        List<ElectricityBill> list = new ArrayList<>();
        String sql = "SELECT id, consumer_no, units, tariff, bill_month FROM electricity_bills ORDER BY id";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ElectricityBill b = new ElectricityBill();
                b.setId(rs.getInt("id"));
                b.setConsumerNo(rs.getString("consumer_no"));
                b.setUnits(rs.getInt("units"));
                b.setTariff(rs.getDouble("tariff"));
                b.setBillMonth(rs.getString("bill_month"));
                list.add(b);
            }
        }
        return list;
    }
}