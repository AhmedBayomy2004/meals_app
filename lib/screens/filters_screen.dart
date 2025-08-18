import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/filters_provider.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filterProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Your filters')),
      body: Column(
        children: [
          SwitchListTile(
            title: Text('Gluten-free'),
            subtitle: Text('Only include gluten-free meals'),
            activeColor: Theme.of(context).colorScheme.tertiary,
            value: activeFilters[Filter.glutonFree]!,
            onChanged: (value) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.glutonFree, value);
            },
          ),
          SwitchListTile(
            title: Text('Lactose-free'),
            subtitle: Text('Only include lactose-free meals'),
            activeColor: Theme.of(context).colorScheme.tertiary,
            value: activeFilters[Filter.lactoseFree]!,
            onChanged: (value) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.lactoseFree, value);
            },
          ),
          SwitchListTile(
            title: Text('Vegetarian'),
            subtitle: Text('Only include vegetarian meals'),
            activeColor: Theme.of(context).colorScheme.tertiary,
            value: activeFilters[Filter.vegetarian]!,
            onChanged: (value) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.vegetarian, value);
            },
          ),
          SwitchListTile(
            title: Text('Vegan'),
            subtitle: Text('Only include vegan meals'),
            activeColor: Theme.of(context).colorScheme.tertiary,
            value: activeFilters[Filter.vegan]!,
            onChanged: (value) {
              ref.read(filterProvider.notifier).setFilter(Filter.vegan, value);
            },
          ),
        ],
      ),
    );
  }
}
