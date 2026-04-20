//Sets are perfect for showing how Dart handles duplicates.
import 'dart:io';

void main() {
  // A Set only stores UNIQUE values
  Set<String> guestList = {};

  print("--- Party Guest Registration ---");

  stdout.write("Enter the number of guests : ");
  String? val = stdin.readLineSync();
  int? i = int.tryParse(val ?? "0");

  if (i == null) {
    print("Error!");
    return; // The program stops here if i is null
  }

  for (int j = 0; j < i; j++) {
    stdout.write("Enter guest name ${j + 1}: ");
    String name = stdin.readLineSync() ?? "";

    bool isNew = guestList.add(
      name,
    ); // .add() returns false if name already exists
    if (!isNew) {
      print("Note: $name is already on the list!");
      j--;
    }
  }

  print("Final Unique Guest List: $guestList");
}


//sample output

// Enter the number of guests : 3
// Enter guest name 1: Amal
// Enter guest name 2: Bina
// Enter guest name 3: Amal
// Note: Amal is already on the list!
// Final Unique Guest List: {Amal, Bina}