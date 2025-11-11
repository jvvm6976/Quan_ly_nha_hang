package model;

/**
 * Model class cho tblCustomer
 * Kế thừa từ Member, đại diện cho khách hàng
 */
public class Customer extends Member {

    // Constructor
    public Customer() {
        super();
        this.setRole("CUSTOMER");
    }

    public Customer(Integer id, String name, String username, String password,
                    java.util.Date birthDate, String address, String email,
                    String phone, String note) {
        super(id, name, username, password, birthDate, address, email, phone, "CUSTOMER", note);
    }
    public Customer(Integer id, String name){
        super(id,name);
    }
    @Override
    public String toString() {
        return "Customer{" +
                "id=" + getId() +
                ", name='" + getName() + '\'' +
                ", phone='" + getPhone() + '\'' +
                ", email='" + getEmail() + '\'' +
                '}';
    }
}
