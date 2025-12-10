namespace demo;


entity Customers {
    key ID : Integer;
    name   : String;
    city   : String;

    
    orders : Association to many Orders on orders.customerID = ID;
}


entity Orders {
    key ID       : Integer;
    orderNo      : String;
    status       : String;
    customerID   : Integer; 
    to_Customer    : Association to Customers on to_Customer.ID = customerID;
    items        : Association to many OrderItems on items.orderID = ID;
}

entity OrderItems {
    key ID       : Integer;
    products     : String;   
    quantity     : Integer;
    orderID      : Integer;
    // image: String; 
    to_order: Association to Orders on to_order.ID = orderID;
    
}
 
