import 'package:flutter_persistence/state/random_values.dart';
import 'package:uuid/uuid.dart';

class PersonEntity {
  String id;
  String firstName;
  String lastName;
  String phone;

  static const dbFileName = 'person_database.db';
  static const table = "persons";
  static const createDB =
      "CREATE TABLE persons("
      "id TEXT PRIMARY KEY,"
      "firstName TEXT,"
      "lastName TEXT,"
      "phone TEXT"
      ")";

  PersonEntity()
    : id = const Uuid().v4(),
      firstName = "",
      lastName = "",
      phone = "";

  PersonEntity.of({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
  });

  PersonEntity.copy({required PersonEntity personEntity})
    : id = personEntity.id,
      firstName = personEntity.firstName,
      lastName = personEntity.lastName,
      phone = personEntity.phone;

  PersonEntity.withPhone(this.phone)
    : id = const Uuid().v4(),
      firstName = '',
      lastName = '';

  @override
  String toString() {
    return 'PersonEntity{id: $id, firstName: $firstName, lastName: $lastName, phone: $phone}';
  }

  String? validateFirstName() {
    if (firstName.isEmpty) {
      return 'Please enter First Name';
    }
    return null;
  }

  String? validateLastName() {
    if (firstName.isEmpty) {
      return 'Please enter Last Name';
    }
    return null;
  }

  String? validatePhone() {
    if (firstName.isEmpty) {
      return 'Please enter phone number';
    }
    return null;
  }

  bool validate() {
    if (validateFirstName() != null) {
      return false;
    }
    if (validateLastName() != null) {
      return false;
    }

    if (validatePhone() != null) {
      return false;
    }
    return true;
  }

  static PersonEntity random() {
    const uuid = Uuid();
    PersonEntity personContact = PersonEntity();

    personContact.id = uuid.v4();
    personContact.firstName = RandomValues.randomFirstName();
    personContact.lastName = RandomValues.randomLastName();
    personContact.phone = RandomValues.randomPhone();

    return personContact;
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      "lastName": lastName,
      "phone": phone,
    };
  }
}
