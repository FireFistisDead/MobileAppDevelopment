void main() {
  Bank b1 = new Bank(1000);
  b1.deposit(500);
  print("Current Amount: ${b1.get_amount()}");
  b1.withdraw(400);
  print("Current Amount: ${b1.get_amount()}");
}

class Bank {
  dynamic amount = 0;
  Bank(amount) {
    this.amount = amount;
  }
  deposit(amount) {
    this.amount += amount;
  }

  get_amount() {
    return this.amount;
  }

  withdraw(amount) {
    if (this.amount - amount < 1000) {
      print("Can't Withdraw, Minimum balance should be 1000");
    } else {
      this.amount -= amount;
    }
  }
}
