class EvenOddLogic {

  static String? checkNumber(String input) {
    final number = int.tryParse(input);

    if (number == null) return null;

    return number.isEven? "$number is an even number" : "$number is an odd number";
  }


static List<int> getEvenNumbersUpTo100() {
  return [for (int i=2; i<= 100; i += 2) i];
  
  }
}