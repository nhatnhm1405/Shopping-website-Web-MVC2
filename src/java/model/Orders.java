package model;

import java.io.Serializable;
import java.util.Collection;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

@Entity
@Table(name = "orders")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Orders.findAll", query = "SELECT o FROM Orders o"),
    @NamedQuery(name = "Orders.findByOrderId", query = "SELECT o FROM Orders o WHERE o.orderId = :orderId"),
    @NamedQuery(name = "Orders.findByCustName", query = "SELECT o FROM Orders o WHERE o.custName = :custName"),
    @NamedQuery(name = "Orders.findByCustAddr", query = "SELECT o FROM Orders o WHERE o.custAddr = :custAddr"),
    @NamedQuery(name = "Orders.findByCustPhone", query = "SELECT o FROM Orders o WHERE o.custPhone = :custPhone"),
    @NamedQuery(name = "Orders.findByOrderDate", query = "SELECT o FROM Orders o WHERE o.orderDate = :orderDate"),
    @NamedQuery(name = "Orders.findByDeliveredDate", query = "SELECT o FROM Orders o WHERE o.deliveredDate = :deliveredDate"),
    @NamedQuery(name = "Orders.findByTotalValue", query = "SELECT o FROM Orders o WHERE o.totalValue = :totalValue"),
    @NamedQuery(name = "Orders.findByOrdState", query = "SELECT o FROM Orders o WHERE o.ordState = :ordState")})
public class Orders implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "orderId")
    private String orderId;
    @Basic(optional = false)
    @Column(name = "custName")
    private String custName;
    @Basic(optional = false)
    @Column(name = "custAddr")
    private String custAddr;
    @Basic(optional = false)
    @Column(name = "custPhone")
    private String custPhone;
    @Basic(optional = false)
    @Column(name = "orderDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date orderDate;
    @Column(name = "deliveredDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date deliveredDate;
    @Basic(optional = false)
    @Column(name = "totalValue")
    private int totalValue;
    @Basic(optional = false)
    @Column(name = "ordState")
    private int ordState;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "orderId")
    private Collection<OrderDetails> orderDetailsCollection;
    @JoinColumn(name = "account", referencedColumnName = "account")
    @ManyToOne(optional = false)
    private Accounts account;

    public Orders() {
    }

    public Orders(String orderId) {
        this.orderId = orderId;
    }

    public Orders(String orderId, String custName, String custAddr, String custPhone, Date orderDate, int totalValue, int ordState) {
        this.orderId = orderId;
        this.custName = custName;
        this.custAddr = custAddr;
        this.custPhone = custPhone;
        this.orderDate = orderDate;
        this.totalValue = totalValue;
        this.ordState = ordState;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getCustName() {
        return custName;
    }

    public void setCustName(String custName) {
        this.custName = custName;
    }

    public String getCustAddr() {
        return custAddr;
    }

    public void setCustAddr(String custAddr) {
        this.custAddr = custAddr;
    }

    public String getCustPhone() {
        return custPhone;
    }

    public void setCustPhone(String custPhone) {
        this.custPhone = custPhone;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public Date getDeliveredDate() {
        return deliveredDate;
    }

    public void setDeliveredDate(Date deliveredDate) {
        this.deliveredDate = deliveredDate;
    }

    public int getTotalValue() {
        return totalValue;
    }

    public void setTotalValue(int totalValue) {
        this.totalValue = totalValue;
    }

    public int getOrdState() {
        return ordState;
    }

    public void setOrdState(int ordState) {
        this.ordState = ordState;
    }

    @XmlTransient
    public Collection<OrderDetails> getOrderDetailsCollection() {
        return orderDetailsCollection;
    }

    public void setOrderDetailsCollection(Collection<OrderDetails> orderDetailsCollection) {
        this.orderDetailsCollection = orderDetailsCollection;
    }

    public Accounts getAccount() {
        return account;
    }

    public void setAccount(Accounts account) {
        this.account = account;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (orderId != null ? orderId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Orders)) {
            return false;
        }
        Orders other = (Orders) object;
        if ((this.orderId == null && other.orderId != null) || (this.orderId != null && !this.orderId.equals(other.orderId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "model.Orders[ orderId=" + orderId + " ]";
    }

    public String getOrdStateText() {
        switch (ordState) {
            case 0:
                return "New";
            case 1:
                return "Approved";
            case 2:
                return "Pending";
            case 3:
                return "Delivery";
            case -1:
                return "Rejected";
            default:
                return "Unknown";
        }
    }

    public String getOrdStateLabelClass() {
        switch (ordState) {
            case 0:
                return "label-primary";
            case 1:
                return "label-success";
            case 2:
                return "label-warning";
            case 3:
                return "label-info";
            case -1:
                return "label-danger";
            default:
                return "label-default";
        }
    }

}
