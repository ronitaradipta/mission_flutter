void caseStudy01() {
  List<Map<String, dynamic>> temans = [
    {'nama': 'Budi', 'ultah': '2000-01-15'},
    {'nama': 'Agus', 'ultah': '1999-05-20'},
    {'nama': 'Ryan', 'ultah': '2001-12-30'},
    {'nama': 'Dani', 'ultah': null},
    {'nama': 'Roni', 'ultah': '2002-11-25'},
    {'nama': 'Rina', 'ultah': '2000-01-10'},
    {'nama': 'Tina', 'ultah': '1998-09-05'},
    {'nama': 'Trump', 'ultah': ''},
    {'nama': 'John', 'ultah': '2003-03-18'},
    {'nama': 'Wati', 'ultah': '1997-07-22'},
  ];

  int currentMonth = DateTime.now().month;
  String currentMonthName = [
    '',
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ][currentMonth];

  int currentYear = DateTime.now().year;
  int totalBirthdayThisMonth = 0;
  int number = 1;
  List<String> incompleteMessages = [];

  print("📅 DAFTAR ULANG TAHUN BULAN ${currentMonthName.toUpperCase()}:");

  temans.forEach((teman) {
    if (teman['ultah'] == null || teman['ultah'].isEmpty) {
      incompleteMessages.add('- Data ${teman['nama']} tidak lengkap.');
      return;
    }

    DateTime ultah = DateTime.parse(teman['ultah']);
    int age = currentYear - ultah.year;

    if (ultah.month == currentMonth) {
      print(
        '$number. Risers ${teman['nama']}: Wah, lagi ultah nih! Umurnya sekarang $age Tahun.',
      );
      number++;
      totalBirthdayThisMonth++;
    }
  });

  // print incomplete data after listing birthdays
  incompleteMessages.forEach((msg) => print(msg));

  print("--------------------------------------");
  print("(Total ada $totalBirthdayThisMonth teman yang harus kamu hubungi!)");
}
