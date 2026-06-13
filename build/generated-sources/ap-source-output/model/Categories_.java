package model;

import javax.annotation.Generated;
import javax.persistence.metamodel.CollectionAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;
import model.Products;

@Generated(value="EclipseLink-2.7.9.v20210604-rNA", date="2026-05-07T19:52:30")
@StaticMetamodel(Categories.class)
public class Categories_ { 

    public static volatile CollectionAttribute<Categories, Products> productsCollection;
    public static volatile SingularAttribute<Categories, String> memo;
    public static volatile SingularAttribute<Categories, Integer> typeId;
    public static volatile SingularAttribute<Categories, String> categoryName;

}