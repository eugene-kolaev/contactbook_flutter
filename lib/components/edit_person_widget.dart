import 'package:flutter/material.dart';
import 'package:flutter_persistence/db/dto/person_entity.dart';
import 'package:flutter_persistence/state/contact_book_state.dart';
import 'package:flutter_persistence/state/number_formatted.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EditPersonWidget extends StatefulWidget {
  const EditPersonWidget({super.key, required this.id});

  final String id;

  @override
  State<EditPersonWidget> createState() => _EditPersonWidgetState();
}

class _EditPersonWidgetState extends State<EditPersonWidget> {
  final _formKey = GlobalKey<FormState>();
  PersonEntity? personContact;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        ContactBookState state = Provider.of<ContactBookState>(
          context,
          listen: false,
        );
        personContact = PersonEntity.copy(personEntity: state.byId(widget.id)!);
      });
    });
  }

  void _save() {
    ContactBookState state = Provider.of<ContactBookState>(
        context, listen: false);
    state.edit(personContact!);
    context.pop();
  }

  void _delete() {
    ContactBookState state = Provider.of<ContactBookState>(context, listen: false);
    state.delete(personContact!);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Edit person'),
      ),
      body: personContact != null ? Container(
        padding: const EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                initialValue: personContact!.firstName,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'First name',
                ),
                onChanged: (value) {
                  setState(() {
                    personContact!.firstName = value;
                  });
                },
                validator: (value) => personContact!.validateFirstName(),
              ),
              const SizedBox(height: 16, width: double.infinity),
              TextFormField(
                initialValue: personContact!.lastName,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Last name',
                ),
                onChanged: (value) {
                  setState(() {
                    personContact!.lastName = value;
                  });
                },
                validator: (value) => personContact!.validateLastName(),
              ),
              const SizedBox(height: 16, width: double.infinity),
              TextFormField(
                initialValue: personContact!.phone,
                keyboardType: TextInputType.phone,
                autocorrect: false,
                inputFormatters: [NumberFormatted()],
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Phone number',
                ),
                onChanged: (value) {
                  setState(() {
                    personContact!.phone = value;
                  });
                },
                validator: (value) => personContact!.validatePhone(),
              ),
              const SizedBox(height: 16, width: double.infinity),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: personContact!.validate() ? _save : null,
                      child: const Text('Save'),
                    ),
                    const SizedBox(height: 8, width: 8),
                    ElevatedButton(
                      onPressed: () {
                        context.pop();
                      },
                      child: Text('Cancel'),
                    ),
                    const SizedBox(height: 8, width: 8),
                    ElevatedButton(
                      onPressed: _delete,
                      child: Text('Remove'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ) : null,
    );
  }
}
