import 'dart:math';

class RandomValues {
  static final random = Random();
  static final firstNames = [
    "James",
    "Olivia",
    "Noah",
    "Emma",
    "Liam",
    "Charlotte",
    "Mason",
    "Amelia",
    "Ethan",
    "Isabella",
    "Benjamin",
    "Ella",
    "Samuel",
    "Elizabeth",
    "David",
    "Sofia",
    "Joseph",
    "Avery",
    "Carter",
    "Scarlett",
  ];
  static final lastNames = [
    "Smith",
    "Johnson",
    "Williams",
    "Brown",
    "Jones",
    "Garcia",
    "Miller",
    "Davis",
    "Rodriguez",
    "Martinez",
    "White",
    "Harris",
    "Sanchez",
    "Clark",
    "Ramirez",
    "Lewis",
    "Robinson",
    "Walker",
    "Young",
    "Allen",
  ];

  static String randomFirstName() {
    return firstNames[random.nextInt(firstNames.length - 1)];
  }

  static String randomLastName() {
    return lastNames[random.nextInt(lastNames.length - 1)];
  }
  static String randomPhone() {
    int min = 79000000000;
    int max = 79999999999;
    int phone = min + random.nextInt(max - min);
    return "+$phone";
  }
}
