use std::io;
use std::io::Read;

fn main() {
    println!("Welcome to the Database for Globacom Ltd");
    println!("\nThis application provides access to specific data depending on the user");
    println!("Choose amongst these options which of them you belong under:");
    println!("a. Administrator");
    println!("b. Project Manager");
    println!("c. Employee");
    println!("d. Customer");
    println!("e. Vendor");
    println!("\nChoose only the option letters and not the position");
    let mut option = String::new();
    io::stdin().read_line(&mut option).unwrap();
    let option:char = option.trim().parse().unwrap();

    if option == 'a'{
        admin();
    } else if option == 'b'{
     proj_mang();   
    } else if option == 'c'{
        empl();
    } else if option == 'd' {
        cus();
    } else if option == 'e' {
        ven();
    } else {
        println!("\nPlease enter a suitable option letter");
    }
}

fn admin(){
   let mut a = std::fs::File::open("Globacom_dbase.sql").unwrap();
   let mut db = String::new();
   a.read_to_string(&mut db).unwrap();
   println!("\nFor Administrator");
   println!("\n{}", db);
   println!("Please use the data provided securely");
}

fn proj_mang(){
    let mut b = std::fs::File::open("Project_tb.sql").unwrap();
    let mut tb = String::new();
    b.read_to_string(&mut tb).unwrap();
    println!("\nFor Project Manager");
    println!("\n{}", tb);
    println!("Please use the data provided securely");
}

fn empl(){
    let mut c = std::fs::File::open("Staff_tb.sql").unwrap();
    let mut tc = String::new();
    c.read_to_string(&mut tc).unwrap();
    println!("\nFor Employee");
    println!("\n{}", tc);
    println!("Please use the data provided securely");
}

fn cus(){
    let mut d = std::fs::File::open("Customer_tb.sql").unwrap();
    let mut td = String::new();
    d.read_to_string(&mut td).unwrap();
    println!("\nFor Customer");
    println!("\n{}", td);
    println!("Please use the data provided securely");
}

fn ven(){
    let mut e = std::fs::File::open("Dataplan_tb.sql").unwrap();
    let mut te = String::new();
    e.read_to_string(&mut te).unwrap();
    println!("\nFor Vendor");
    println!("\n{}", te);
    println!("Please use the data provided securely");
}