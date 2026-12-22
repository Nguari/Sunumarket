//Partie 6 : Mini-projet, le panier SunuMarket en console

import 'partiel5.dart';
import 'partiel4.dart';
void main(){
  Map<int, int> panier = {};

  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2,quantite : 3);
  ajouterAuPanier(panier, 5,quantite : 2);
  ajouterAuPanier(panier, 5);
  ajouterAuPanier( panier,5);
  retirerDuPanier(panier, 5);
  ajouterAuPanier(panier, 42);

}

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

//2. Retourne le produit ou null s'il n'existe pas
Map<String, dynamic>? trouverProduit(int id) {
  for (var p in catalogue) {
    if (p['id'] == id) {
      return p;
    }
  }
  return null;
}

//3. Ajoute ou augmente la quantité
void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print("Produit introuvable");
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}


  //4. Diminue de 1, et retire le produit à 0
void retirerDuPanier(Map<int, int> panier, int idProduit) {
  int? quantite = panier[idProduit];
  if (quantite == null) {
    print("Ce produit n'est pas dans le panier");
    return;
  }
  if (quantite <= 1) {
    panier.remove(idProduit);
  } else {
    panier[idProduit] = quantite - 1;
  }
}

//5. Somme des prix
double sousTotal(Map<int,int>panier){
  double total = 0.0;
  panier.forEach((id, quantite) {
    Map<String, dynamic>? produit = trouverProduit(id);
    if (produit != null) {
      total += produit['price'] * quantite;
    }
  });
  return total;
}
