//Partie4 : les fonctions
void main(){
  exercice4_1();
  exercice4_2();
  exercice4_3();
  exercice4_4();
  exercice4_5();
  exercice4_6();
}


//Exercice4_1: Total d'une ligne de panier
void exercice4_1(){
  double totalLigne(double prix, int quantite) {
  return prix * quantite;
}
  double total = totalLigne(22.3, 3);
  print("Le prix total des 3 t-shirt: ${total.toStringAsFixed(2)} €");

}


//Exercice4_2: Fonction fléchée
void exercice4_2(){
  int convertirEnCFA(double prixEuro) => (prixEuro * 655.957).toInt();
  int prixCFA = convertirEnCFA(109.95);
  print("Prix en CFA : ${prixCFA}");
}


//Exercice4_3: Paramètres nommés avec valeurs par défaut
void exercice4_3(){
  String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return "${montant.toStringAsFixed(decimales)} $devise";
  }

  print(formaterPrix(22.3));
  print(formaterPrix(14628, devise:'CFA',decimales: 0));
}


//Exercice4_4: Le mot clé required
void exercice4_4(){
  double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix - (prix * pourcentage / 100);
  }

  print(appliquerRemise(prix: 64.0).toStringAsFixed(2));                    // 57.60
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));  // 44.79
//Réponse : Lorsqu'on appelle la fonction appliquerRemise sans argument le programme ne compile pas parce que comme le prix est marqué comme required il faut donc que l'appant la renseigne

}


//Exercice4_5: Paramètre positionnel optionnel
void exercice4_5(){

  String messageBienvenue(String prenom, [String? ville]){
    if(ville == null){
      return "Bienvenue sur sunuMarket $prenom";
    }
    return "Bienvenue sur sunuMarket $prenom de $ville";
  }

  print(messageBienvenue("Moussa"));
  print(messageBienvenue("Moussa", "Dakar"));
}

//Exercice4_6: Fonction anonyme et fonction en argument
void exercice4_6(){
  final List<Map<String, dynamic>> catalogue = [ {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
                                                 {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1}, 
                                                 {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7}, 
                                                 {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6}, 
                                                 {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3}, 
                                                 {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9}, ];


  //where : produits à moins de 100 €
  var pasChers = catalogue.where((p) => p['price'] < 100);
  print("Moins de 100 € :");
  for (var p in pasChers) {
    print("- ${p['title']}");
  }


  //map : titres en majuscules
  List<String> titresMajuscules =
      catalogue.map((p) => p['title'].toString().toUpperCase()).toList();
  print(titresMajuscules);


  //fold : valeur totale puis prix moyen
  double total = catalogue.fold<double>(0.0, (somme, p) => somme + p['price']);
  double moyenne = total / catalogue.length;
  print("Total : ${total.toStringAsFixed(2)} €");
  print("Moyenne : ${moyenne.toStringAsFixed(2)} €");


  //Fonction de filtre
  var electronique = filtrer(catalogue, (p) => p['category'] == 'electronics');
  print("Electronics : ${electronique.map((p) => p['title']).toList()}");

  var bienNotes = filtrer(catalogue, (p) => p['rating'] >= 4.0);
  print("Bien notés : ${bienNotes.map((p) => p['title']).toList()}");
}
 List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  List<Map<String, dynamic>> resultat = [];
  for (var p in produits) {
    if(critere(p)) {
      resultat.add(p);
    }

    }
    return resultat;
    }

