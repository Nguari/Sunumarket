void main() {
  exercice2_1();
  exercice2_2();
  exercice2_3();
}

// Exercice 2.1 : description facultative
void exercice2_1() {
  print("--- Exercice 2.1 ---");

  String? description;

  // ?.  null, sans plantage
  print(description?.length);

  // ??  valeur par défaut
  print(description ?? "Pas de description");

  // On donne une valeur
  description = "Sac à dos Fjallraven";
  print(description?.length);
  print(description ?? "Pas de description");
}

// Exercice 2.2 : Note client
void exercice2_2(){
  double?note;
  //Test note = null
  note = null;
  print(note!=null ? "Note : $note/5" : "Pas de note");

//Test note = 4.5
  note = 4.5;
  print(note!=null ? "Note : $note/5" : "Pas de note");

}

//Exerceice 2.3 : L'opérateur
void exercice2_3(){
String? description;

  //1. Quand description!lenght = null, on a une erreur et le programme plante
  description = null;
  //print(description!.length);
  //2. On peut l'utiliser quand on est sûr que la variable n'est pas null
  description = "Sac à dos Fjallraven";
  print(description!.length);

}