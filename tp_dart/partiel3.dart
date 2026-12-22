void main(){
  exercice3_1();
  exercice3_2();
  exercice3_3();
  exercice3_4();
}

final List<Map<String, dynamic>> catalogue = [ {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
                                                 {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1}, 
                                                 {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7}, 
                                                 {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6}, 
                                                 {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3}, 
                                                 {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9}, ];



//Exercice 3.1 : Les catégorires
void exercice3_1(){

  List<String> categories = ['electronics', 'jewelery', "men's clothing", "women's clothing"];
  print(categories);
//La taille de la liste
  print(categories.length);

//Ajout de la catégorie alimentation
  categories.add('alimentation');
  print(categories);

//Vérificztion de l'existence de jewerly
  print(categories.contains('jewelery'));

//Suppression de la catégorie women's clothing
  categories.remove("women's clothing");
  print(categories);
}

//Execice 3.2 : Un produit sous forma de map
void exercice3_2(){
  Map<String, dynamic> produit = {
    'titre': 'Fjallraven Backpack',
    'prix': 109.95,
    'stock': 12,
    'enPromo': true
  };

  //Titre et le prix via les clés
  print("Titre : ${produit['titre']}");
  print("Prix : ${produit['prix']} €");

  //Passer le prix à 99.95
  produit['prix'] = 99.95;
  print("Nouveau prix: ${produit['prix']} €");

  //Ajouter une clé stock de valeur 12
  produit['stock'] = 12;
  print("Stock : ${produit['stock']}");

  //Verifier sis description existe
  if(produit.containsKey('description')){
    print("Description : ${produit['description']}");
    
  }

  //Afficher chaque paire sous forme clé -> valeur;
  produit.forEach((cle, valeur) {
    print("$cle -> $valeur");
  });
}

//Exercie3_3 : Affichage catalogue
void exercice3_3(){
  
  //Afficher le catalogue
  print("Catalogue :");
  catalogue.forEach((produit) {
    print("${produit['id']}. ${produit['title']} : ${produit['price']} €");});                                                 
}

//Exercice 3.4 : L'opérateur spread
void exercice3_4(){
  final nouveautes = [ {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "w omen's clothing", 'rating': 3.8}, 
                       {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jeweler y', 'rating': 3.0}, ];

  //Créez catalogueComplet qui contient d'abord les nouveautés puis le catalogue, avec l'opérateur ... , sans modifier les listes d'origine. Affichez sa taille (8 attendu).
  final catalogueComplet = [...nouveautes,...catalogue];
  print("Catalogue complet :");
  catalogueComplet.forEach((produit) {
    print("${produit['id']}. ${produit['title']} : ${produit['price']} €");});
}