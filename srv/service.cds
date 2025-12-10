
using { demo as custdetails } from '../db/schema';

service Customerservice {

    @UI.HeaderInfo: {
        TypeName: 'Customer',
        TypeNamePlural: 'Customers',
        Title: { Value: ID },
        Description: { Value: name }
    }
    @UI.LineItem: [
        { Value: ID, Label: 'CUSTOMER_ID' },
        { Value: name, Label: 'CUSTOMER_NAME' },
        { Value: city, Label: 'CITY' }
    ]
    @UI.Identification: [
        { Value: ID, Label: 'CUSTOMER_ID' },
        { Value: name, Label: 'CUSTOMER_NAME' },
        { Value: city, Label: 'CUSTOMER_CITY' }
    ]
    @UI.Facets: [
        { $Type: 'UI.ReferenceFacet', Label: 'CUSTOMER DETAILS', Target: '@UI.Identification' },
        { $Type: 'UI.ReferenceFacet', Label: 'CUSTOMER ORDERS', Target: 'orders/@UI.LineItem' }
    ]
    @UI.SelectionFields: [ ID, name, city ]
    
    entity Customers as projection on custdetails.Customers {
        ID,
        name,
        city,
        orders
    };

    @UI.HeaderInfo: {
        TypeName: 'Order',
        TypeNamePlural: 'Orders',
        Title: { Value: orderNo },
        Description: { Value: status }
    }
    @UI.LineItem: [
        { Value: ID, Label: 'ORDER_ID' },
        { Value: orderNo, Label: 'ORDER_NO' },
        { Value: status, Label: 'STATUS' }
    ]
    @UI.Identification: [
        { Value: ID, Label: 'ORDER_ID' },
        { Value: orderNo, Label: 'ORDER_NO' },
        { Value: status, Label: 'STATUS' },
        { Value: customerID, Label: 'CUSTOMER_ID' }
    ]
    @UI.Facets: [
        { $Type: 'UI.ReferenceFacet', Label: 'ORDER DETAILS', Target: '@UI.Identification' },
        { $Type: 'UI.ReferenceFacet', Label: 'ORDER ITEMS', Target: 'items/@UI.LineItem' }
    ]
    entity Orders as projection on custdetails.Orders {
        ID,
        orderNo,
        status,
        customerID,
        to_Customer,
        items
    };

    @UI.HeaderInfo: {
        TypeName: 'Order Item',
        TypeNamePlural: 'Order Items',
        Title: { Value: products },
        Description: { Value: quantity }
    }
    @UI.LineItem: [
        { Value: ID, Label: 'ITEM_ID' },
        { Value: products, Label: 'PRODUCT' },
        { Value: quantity, Label: 'QUANTITY' },
        { Value: orderID, Label: 'ORDER_ID' },
        { Value: image, Label: 'PRODUCT IMAGE' }
    ]
    @UI.Identification: [
        { Value: ID, Label: 'ITEM_ID' },
        { Value: products, Label: 'PRODUCT' },
        { Value: quantity, Label: 'QUANTITY' },
        { Value: orderID, Label: 'ORDER_ID' }
    ]
    @UI.Facets: [
        { $Type: 'UI.ReferenceFacet', Label: 'ITEM DETAILS', Target: '@UI.Identification' }
    ]
    entity OrderItems as projection on custdetails.OrderItems;

    // annotate OrderItems with {
    //     image @UI.IsImage: true;
    // };
}
