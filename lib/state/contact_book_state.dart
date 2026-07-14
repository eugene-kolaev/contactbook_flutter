import 'package:flutter/foundation.dart';
import 'package:flutter_persistence/db/dto/person_entity.dart';
import 'package:flutter_persistence/db/service/db_service.dart';
import 'package:uuid/uuid.dart';

enum Status {
  empty,loading, done;
}

class ContactBookState extends ChangeNotifier{
  List<PersonEntity> contacts = [];
  Status status = Status.empty;

  PersonEntity? byId(String id) {
    for (PersonEntity personContact in contacts) {
      if (personContact.id == id) return personContact;
    }
    return null;
  }

  void edit(PersonEntity personEntity) async {
    for(int i = 0; i<contacts.length; i++) {
      if (contacts[i].id == personEntity.id) {
        contacts[i] = personEntity;
        await DbService.instance().update(personEntity);
        notifyListeners();
        return;
      }
    }
  }

  void delete(PersonEntity personEntity) async {
    for(int i = 0; i<contacts.length; i++) {
      if (contacts[i].id == personEntity.id) {
        contacts.removeAt(i);
        await DbService.instance().delete(personEntity.id);
        notifyListeners();
        return;
      }
    }
  }

  void create(PersonEntity personEntity) async {
    personEntity.id = Uuid().v4();
    await DbService.instance().insert(personEntity);
    contacts.insert(0, personEntity);
    notifyListeners();
  }

  void load() async {
    Future.delayed(Duration(seconds: 2), () async{
      status = Status.loading;
      notifyListeners();

      List<PersonEntity> all = await DbService.instance().list();
      contacts.clear();

      if(all.isEmpty) {
        for(int i = 0; i < 10; i++) {
          PersonEntity personEntity = PersonEntity.random();
          await DbService.instance().insert(personEntity);
          contacts.add(personEntity);
        }
      } else {
        contacts.addAll(all);
      }

      status = Status.done;
      notifyListeners();
    });
  }
}