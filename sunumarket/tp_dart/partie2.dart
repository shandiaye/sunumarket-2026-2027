void main()
{

    {
      //exercice 2.1
      String? description ;
      print(description?.length);
      print(description?? "Pas de description");

      description = "Sac à dos Fjallraven";
      print(description?.length);
      print(description?? "Pas de description");

    }

    {
      //exercice 2.2
      double?note;
      note = null;
      print(note != null? "Note : $note/5" : "Pas encore note");
      note = 4.5;
      print(note != null? "Note : $note/5" : "Pas encore note");
    }

    {
      //exercice 2.3
      String? description ;
      try {
        print(description!.length); //sans try catch on ne peut pas bien voir l'erreur car le programme s'arrete 
      } catch (e) { 
        print("Erreur : $e");
      }

      //avec description!.length le programme plante en affichant le message Erreur : Null check operator used on a null value
      //on peut utiliser le ! lorsqu'on est sur que la valeur n'est pas nulle
    }

}