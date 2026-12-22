//Partie 5 : Les structures de contrôle
void main() {
  exercice5_1();
  exercice5_2();
  exercice5_3();
  exercice5_4();
}

final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];

//Exercice 5.1 : Badge de prix
void exercice5_1() {
  for (var p in catalogue){
      if(p['price'] < 50){
        print("${p['title']} - (${p['price']} €) : Petit prix");
      } else if(p['price'] < 100){
        print("${p['title']} - (${p['price']} €) : Prix moyen");
      } else {
        print("${p['title']} - (${p['price']} €) : Premium");
      }
  }
}


//Exercice 5.2 : Frais de livraison (opérateur ternaire)
void exercice5_2(){
     double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

     print("Frais de livraison pour un panier de 30 € : ${fraisLivraison(30).toStringAsFixed(2)} €");
     print("Frais de livraison pour un panier de 120 € : ${fraisLivraison(120).toStringAsFixed(2)} €");
}


//Exercice 5.3 :  Les boucles

void exercice5_3(){
   
   //for classique produits numérotés à partir de 1
  print("Catalogue :");
  for (int i = 0; i < catalogue.length; i++) {
    print("${i + 1}. ${catalogue[i]['title']}");
  }

  // for-in  nombre de produits avec une note >= 4
  int nombreBienNotes = 0;
  for (var p in catalogue) {
    if (p['rating'] >= 4) {
      nombreBienNotes++;
    }
  }
  print("Produits notés 4 ou plus : $nombreBienNotes");

  //while produits avec un prix < 100
  int stock = 5;
  while (stock >= 2) {
    stock -=2;
    print("Un client vient d'acheté 2 prod il reste : $stock prod");

  }
  print("Rupture de stock");

}


//Exercice 5.4 : Les codes promo (switch / case)
void exercice5_4(){
  double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;
    case 'TABASKI':
      return sousTotal * 0.20;
    case 'SUNU5':
      return 5;
    default:
      print("Code promo invalide");
      return 0;
  }
}

print("BIENVENUE: ${reductionPromo('BIENVENUE', 100).toStringAsFixed(2)} €");
print("TABASKI: ${reductionPromo('TABASKI', 100).toStringAsFixed(2)} €");
print("SUNU5: ${reductionPromo('SUNU5', 100).toStringAsFixed(2)} €");
print("PROMO123: ${reductionPromo('PROMO123', 100).toStringAsFixed(2)} €");
}