//1. Fiche produit
String titre =  "Fjallraven Backpack";
double prix = 109.95;
int stock = 12;
bool enPromo = true;

String interpolation1 = "$titre : $prix € => ${prixCFA.toStringAsFixed(0)} ($stock en stock)";
String interpolation2 = "${titre} : ${prix} € (${stock} en stock)";


// 2. inférence de type
// Réponse : Nous avons une erreur pour toutes les variables parce que le type de la variable n'est pas défini 
//et Dart ne peut pas inférer le type automatiquement. Il est donc nécessaire de spécifier le type de la variable.

//3. Cons ou Final
const nomApp = "SunuMarket";
// Justification : La variable nomApp est une constante et ne peut pas être modifiée après sa déclaration.

final double tauxCFA = 655.957;
// Justification : La variable tauxCFA est une constante finale elle est initialisée à une valeur fixe et ne changera pas pendant l'exécution du programme

final DateTime dateCommande = DateTime.now();
// Justification : La variable dateCommande est une constante finale qui est initialisée à la date et l'heure actuelles au moment de l'exécution du programme. Elle ne peut pas être modifiée après sa déclaration.


//4. Prix en CFA
double prixCFA = prix * tauxCFA;

//5. Etiquette multi-lignes
void main() {
  String etiquette = """
  $titre
  Prix : $prix € => ${prixCFA.toStringAsFixed(0)} CFA
  $enPromo
  """;
  print (etiquette);
}