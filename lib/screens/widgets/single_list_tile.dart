import 'package:flutter/material.dart';
import '../../model/item.dart';

class SingleListItem extends StatelessWidget {
  const SingleListItem({
    super.key,
    required this.index,
    required this.item,
    required this.items,
    required this.itemKey,
    required this.deleteItem,
    required this.editHandle,
    required this.deleteDialog,
  });

  final int index;
  final Item item;
  final List<Map<String, dynamic>> items;
  final int itemKey;

  final Function({required int key}) deleteDialog;
  final Function({required Item item, required int key}) editHandle;
  final Function({required int key}) deleteItem;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.brown.shade200,
          child: Text('${index + 1}'),
        ),
        title: Text(item.title),
        subtitle: Text('Quantity: ${item.quantity}'),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              editHandle(item: item, key: itemKey);
            } else if (value == 'delete') {
              deleteDialog(key: itemKey);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
