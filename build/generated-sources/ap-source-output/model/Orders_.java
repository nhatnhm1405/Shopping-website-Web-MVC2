package model;

import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.CollectionAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;
import model.Accounts;
import model.OrderDetails;

@Generated(value="EclipseLink-2.7.9.v20210604-rNA", date="2026-05-07T19:52:30")
@StaticMetamodel(Orders.class)
public class Orders_ { 

    public static volatile SingularAttribute<Orders, Date> deliveredDate;
    public static volatile SingularAttribute<Orders, Integer> totalValue;
    public static volatile SingularAttribute<Orders, String> orderId;
    public static volatile SingularAttribute<Orders, Integer> ordState;
    public static volatile CollectionAttribute<Orders, OrderDetails> orderDetailsCollection;
    public static volatile SingularAttribute<Orders, String> custAddr;
    public static volatile SingularAttribute<Orders, String> custName;
    public static volatile SingularAttribute<Orders, String> custPhone;
    public static volatile SingularAttribute<Orders, Date> orderDate;
    public static volatile SingularAttribute<Orders, Accounts> account;

}