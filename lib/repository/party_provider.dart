import 'package:flutter/widgets.dart';
import 'package:zestics/models/order.dart';
import 'package:zestics/models/party.dart';
import 'package:zestics/models/item.dart';

class PartyProvider extends ChangeNotifier {
  List<Party> parties = [];
  void notifiy() {
    notifyListeners();
  }

  void rebuildPartiesFromOrders(List<Order> orders) {
    parties.clear();
    Map<int, Party> partyMap = {};

    for (var p in parties) {
      partyMap[p.partynumber] = p;
    }

    for (var order in orders) {
      int customerMobile = order.customerMobile;
      if (partyMap.containsKey(customerMobile)) {
        Party existingParty = partyMap[customerMobile]!;
        existingParty.partyordereditems ?? [];
        for (var item in order.items) {
          existingParty.partyordereditems!.add(
            Item(
              name: item['name'],
              price: (item['price'] as num).toDouble(),
              image: item['image'] ?? '',
            ),
          );
        }
      } else {
        List<Item> orderedItems = [];
        for (var item in order.items) {
          orderedItems.add(
            Item(
              name: item['name'],
              price: (item['price'] as num).toDouble(),
              image: item['image'] ?? '',
            ),
          );
        }
        partyMap[customerMobile] = Party(
          partyname: order.customerName,
          partynumber: order.customerMobile,
          email: order.customerEmail,
          partyaddress: null,
          partyordereditems: orderedItems,
        );
      }
    }
    parties = partyMap.values.toList();
    notifyListeners();
  }
}



// Function: rebuildPartiesFromOrders



// 🟨 For each party in the existing parties list:

// Add the party to partyMap using its phone number.

// 🟩 For each order in the list of orders:

// Check if the customer's phone number already exists in partyMap.

// ✅ If it exists:

// Get the party from the map.

// If that party doesn't already have a list of ordered items, create an empty list for it.

// Convert each item in the order to an Item object (with name, price, image), and add it to the party's ordered items list.

// ❌ If it does not exist:

// Create a new list of Item objects from the order's items.

// Create a new party using the customer's name, phone number, email, and the item list.

// Add this new party to partyMap.

// 🟪 Once all orders are processed:

// Replace the old parties list with all values from partyMap.

// 🟨 Finally, tell the UI to update itself by calling notifyListeners().

