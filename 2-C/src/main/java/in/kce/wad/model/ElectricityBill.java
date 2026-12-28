package in.kce.wad.model;

public class ElectricityBill {
    private int id;
    private String consumerNo;
    private int units;
    private double tariff;
    private String billMonth;

    public ElectricityBill() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getConsumerNo() { return consumerNo; }
    public void setConsumerNo(String consumerNo) { this.consumerNo = consumerNo; }

    public int getUnits() { return units; }
    public void setUnits(int units) { this.units = units; }

    public double getTariff() { return tariff; }
    public void setTariff(double tariff) { this.tariff = tariff; }

    public String getBillMonth() { return billMonth; }
    public void setBillMonth(String billMonth) { this.billMonth = billMonth; }
}