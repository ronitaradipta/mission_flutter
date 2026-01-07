class BankAccount {
  String? namaPemilik;
  double saldo = 0;

  BankAccount(this.namaPemilik, this.saldo) {
    print("💰 Halo ${this.namaPemilik}!");
    print("Saldo awal: Rp ${this.saldo.toStringAsFixed(1)}");
  }

  void setor(double jumlah) {
    this.saldo += jumlah;
    print("Setor tunai: Rp ${jumlah.toStringAsFixed(1)} -> Sukses!");
  }

  void tarik(double jumlah) {
    if (jumlah > this.saldo) {
      print(
        "⚠️ Gagal: Maaf, saldo kamu kurang Rp ${(jumlah - this.saldo).toStringAsFixed(1)} lagi nih!",
      );
    } else {
      this.saldo -= jumlah;
      print("Sukses! Saldo tersisa: Rp ${this.saldo.toStringAsFixed(1)}");
    }
  }

  void cekSaldo() {
    print("Saldo sekarang: Rp ${this.saldo.toStringAsFixed(1)}");
  }
}

void caseStudy02() {
  BankAccount account = BankAccount('MR STARK!', 1000000);
  account.setor(500000);
  account.cekSaldo();
  account.tarik(2000000);
}
