package business;

import business.exceptions.IllegalOrphanException;
import business.exceptions.NonexistentEntityException;
import business.exceptions.PreexistingEntityException;
import java.io.Serializable;
import javax.persistence.Query;
import javax.persistence.EntityNotFoundException;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;
import model.Accounts;
import model.OrderDetails;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import model.Orders;

public class OrdersJpaController implements Serializable {

    public OrdersJpaController() {
        this.emf = Persistence.createEntityManagerFactory("ProductIntroPU");
    }

    public OrdersJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Orders orders) throws PreexistingEntityException, Exception {
        if (orders.getOrderDetailsCollection() == null) {
            orders.setOrderDetailsCollection(new ArrayList<OrderDetails>());
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Accounts account = orders.getAccount();
            if (account != null) {
                account = em.getReference(account.getClass(), account.getAccount());
                orders.setAccount(account);
            }
            Collection<OrderDetails> attachedOrderDetailsCollection = new ArrayList<OrderDetails>();
            for (OrderDetails orderDetailsCollectionOrderDetailsToAttach : orders.getOrderDetailsCollection()) {
                orderDetailsCollectionOrderDetailsToAttach = em.getReference(orderDetailsCollectionOrderDetailsToAttach.getClass(), orderDetailsCollectionOrderDetailsToAttach.getDetailId());
                attachedOrderDetailsCollection.add(orderDetailsCollectionOrderDetailsToAttach);
            }
            orders.setOrderDetailsCollection(attachedOrderDetailsCollection);
            em.persist(orders);
            if (account != null) {
                account.getOrdersCollection().add(orders);
                account = em.merge(account);
            }
            for (OrderDetails orderDetailsCollectionOrderDetails : orders.getOrderDetailsCollection()) {
                Orders oldOrderIdOfOrderDetailsCollectionOrderDetails = orderDetailsCollectionOrderDetails.getOrderId();
                orderDetailsCollectionOrderDetails.setOrderId(orders);
                orderDetailsCollectionOrderDetails = em.merge(orderDetailsCollectionOrderDetails);
                if (oldOrderIdOfOrderDetailsCollectionOrderDetails != null) {
                    oldOrderIdOfOrderDetailsCollectionOrderDetails.getOrderDetailsCollection().remove(orderDetailsCollectionOrderDetails);
                    oldOrderIdOfOrderDetailsCollectionOrderDetails = em.merge(oldOrderIdOfOrderDetailsCollectionOrderDetails);
                }
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (findOrders(orders.getOrderId()) != null) {
                throw new PreexistingEntityException("Orders " + orders + " already exists.", ex);
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Orders orders) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Orders persistentOrders = em.find(Orders.class, orders.getOrderId());
            Accounts accountOld = persistentOrders.getAccount();
            Accounts accountNew = orders.getAccount();
            Collection<OrderDetails> orderDetailsCollectionOld = persistentOrders.getOrderDetailsCollection();
            Collection<OrderDetails> orderDetailsCollectionNew = orders.getOrderDetailsCollection();
            List<String> illegalOrphanMessages = null;
            for (OrderDetails orderDetailsCollectionOldOrderDetails : orderDetailsCollectionOld) {
                if (!orderDetailsCollectionNew.contains(orderDetailsCollectionOldOrderDetails)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain OrderDetails " + orderDetailsCollectionOldOrderDetails + " since its orderId field is not nullable.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            if (accountNew != null) {
                accountNew = em.getReference(accountNew.getClass(), accountNew.getAccount());
                orders.setAccount(accountNew);
            }
            Collection<OrderDetails> attachedOrderDetailsCollectionNew = new ArrayList<OrderDetails>();
            for (OrderDetails orderDetailsCollectionNewOrderDetailsToAttach : orderDetailsCollectionNew) {
                orderDetailsCollectionNewOrderDetailsToAttach = em.getReference(orderDetailsCollectionNewOrderDetailsToAttach.getClass(), orderDetailsCollectionNewOrderDetailsToAttach.getDetailId());
                attachedOrderDetailsCollectionNew.add(orderDetailsCollectionNewOrderDetailsToAttach);
            }
            orderDetailsCollectionNew = attachedOrderDetailsCollectionNew;
            orders.setOrderDetailsCollection(orderDetailsCollectionNew);
            orders = em.merge(orders);
            if (accountOld != null && !accountOld.equals(accountNew)) {
                accountOld.getOrdersCollection().remove(orders);
                accountOld = em.merge(accountOld);
            }
            if (accountNew != null && !accountNew.equals(accountOld)) {
                accountNew.getOrdersCollection().add(orders);
                accountNew = em.merge(accountNew);
            }
            for (OrderDetails orderDetailsCollectionNewOrderDetails : orderDetailsCollectionNew) {
                if (!orderDetailsCollectionOld.contains(orderDetailsCollectionNewOrderDetails)) {
                    Orders oldOrderIdOfOrderDetailsCollectionNewOrderDetails = orderDetailsCollectionNewOrderDetails.getOrderId();
                    orderDetailsCollectionNewOrderDetails.setOrderId(orders);
                    orderDetailsCollectionNewOrderDetails = em.merge(orderDetailsCollectionNewOrderDetails);
                    if (oldOrderIdOfOrderDetailsCollectionNewOrderDetails != null && !oldOrderIdOfOrderDetailsCollectionNewOrderDetails.equals(orders)) {
                        oldOrderIdOfOrderDetailsCollectionNewOrderDetails.getOrderDetailsCollection().remove(orderDetailsCollectionNewOrderDetails);
                        oldOrderIdOfOrderDetailsCollectionNewOrderDetails = em.merge(oldOrderIdOfOrderDetailsCollectionNewOrderDetails);
                    }
                }
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                String id = orders.getOrderId();
                if (findOrders(id) == null) {
                    throw new NonexistentEntityException("The orders with id " + id + " no longer exists.");
                }
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void destroy(String id) throws IllegalOrphanException, NonexistentEntityException {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Orders orders;
            try {
                orders = em.getReference(Orders.class, id);
                orders.getOrderId();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The orders with id " + id + " no longer exists.", enfe);
            }
            List<String> illegalOrphanMessages = null;
            Collection<OrderDetails> orderDetailsCollectionOrphanCheck = orders.getOrderDetailsCollection();
            for (OrderDetails orderDetailsCollectionOrphanCheckOrderDetails : orderDetailsCollectionOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Orders (" + orders + ") cannot be destroyed since the OrderDetails " + orderDetailsCollectionOrphanCheckOrderDetails + " in its orderDetailsCollection field has a non-nullable orderId field.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            Accounts account = orders.getAccount();
            if (account != null) {
                account.getOrdersCollection().remove(orders);
                account = em.merge(account);
            }
            em.remove(orders);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Orders> findOrdersEntities() {
        return findOrdersEntities(true, -1, -1);
    }

    public List<Orders> findOrdersEntities(int maxResults, int firstResult) {
        return findOrdersEntities(false, maxResults, firstResult);
    }

    private List<Orders> findOrdersEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Orders.class));
            Query q = em.createQuery(cq);
            if (!all) {
                q.setMaxResults(maxResults);
                q.setFirstResult(firstResult);
            }
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public Orders findOrders(String id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Orders.class, id);
        } finally {
            em.close();
        }
    }

    public int getOrdersCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Orders> rt = cq.from(Orders.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public List<Orders> findOrdersByAccount(String account) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                    "SELECT o FROM Orders o WHERE o.account.account = :account ORDER BY o.orderDate DESC",
                    Orders.class)
                    .setParameter("account", account)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public String getNextOrderId() {
        EntityManager em = getEntityManager();
        try {
            List<String> ids = em.createQuery(
                    "SELECT o.orderId FROM Orders o ORDER BY o.orderId DESC", String.class)
                    .setMaxResults(1)
                    .getResultList();

            if (ids.isEmpty()) {
                return "ORD001";
            }

            String lastId = ids.get(0);
            int num = Integer.parseInt(lastId.substring(3));
            return String.format("ORD%03d", num + 1);
        } finally {
            em.close();
        }
    }

}
