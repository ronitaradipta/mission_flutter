bool checkPalindrome(String kata) {
  String reversedKata = kata.toLowerCase().split('').reversed.join('');
  if (kata.toLowerCase() == reversedKata) {
    return true;
  }

  return false;
}

int checkJumlahVokal(String kata) {
  int jumlahVokal = 0;
  List<String> vokal = ['a', 'e', 'i', 'o', 'u'];

  for (int i = 0; i < kata.length; i++) {
    if (vokal.contains(kata[i].toLowerCase())) {
      jumlahVokal++;
    }
  }

  return jumlahVokal;
}

void caseStudy03() {
  String kata = "Katak";

  print("🔠 Analisis Kata: \"$kata\"");
  print("- Status Palindrome: ${checkPalindrome(kata) ? "IYA!" : "TIDAK!"}");
  print("- Jumlah Huruf Vokal: ${checkJumlahVokal(kata)}");
}
