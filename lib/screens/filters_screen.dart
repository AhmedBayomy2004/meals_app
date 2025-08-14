import 'package:flutter/material.dart';

bool glutenFree = false;
bool lactoseFree = false;
bool vegetarian = false;
bool vegan = false;

enum Filter { glutonFree, lactoseFree, vegetarian, vegan }

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your filters')),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          Navigator.of(context).pop({
            Filter.glutonFree: glutenFree,
            Filter.lactoseFree: lactoseFree,
            Filter.vegetarian: vegan,
            Filter.vegan: vegetarian,
          });
        },
        child: Column(
          children: [
            SwitchListTile(
              title: Text('Gluten-free'),
              subtitle: Text('Only include gluten-free meals'),
              activeColor: Theme.of(context).colorScheme.tertiary,
              value: glutenFree,
              onChanged: (value) {
                setState(() {
                  glutenFree = value;
                });
              },
            ),
            SwitchListTile(
              title: Text('Lactose-free'),
              subtitle: Text('Only include lactose-free meals'),
              activeColor: Theme.of(context).colorScheme.tertiary,
              value: lactoseFree,
              onChanged: (value) {
                setState(() {
                  lactoseFree = value;
                });
              },
            ),
            SwitchListTile(
              title: Text('Vegetarian'),
              subtitle: Text('Only include vegetarian meals'),
              activeColor: Theme.of(context).colorScheme.tertiary,
              value: vegetarian,
              onChanged: (value) {
                setState(() {
                  vegetarian = value;
                });
              },
            ),
            SwitchListTile(
              title: Text('Vegan'),
              subtitle: Text('Only include vegan meals'),
              activeColor: Theme.of(context).colorScheme.tertiary,
              value: vegan,
              onChanged: (value) {
                setState(() {
                  vegan = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
