void main()
{

   {
        //exercice 1.1
        String titre = "Fjallraven Backpack";
        num prix = 109.95;
        int stock = 12;
        bool enPromo = true;

        print("$titre : $prix € ($stock en stock)");
    }
    
    {
        //exercice 1.2
        var titre = "Fjallraven Backpack";
        var prix = 109.95;
        var stock = 12;
        var enPromo = true;

        //On nous affiche une erreur : Error: A value of type 'String' can't be assigned to a variable of type 'double' 
        //avec var dart infere automatiquement le type de la variable en fonction de la valeur qui lui est assignée. 
    }

    {
        //exercice 1.3
        const String nomApp = "Sunumarket"; 
        const double tauxFcfa = 655.957;
        final DateTime dateCommande = DateTime.now();

        //nomApp et taux sont const parce que leur valeur est connu des la compilation et donc ne changeront jamais.
        //dateCommande est final parce que sa valeur est connue seulement à l'execution et aussi c'est une valeur dynamique.
        //dateCommande ne peut pas etre const car sa valeur depend du moment ou le programme tourne et donc le compilateur ne peut pas connaitre sa valeur en avance 
    }

    {
        //exercice 1.4
        num prix = 109.95;
        const double tauxFcfa = 655.957;
        num prixFcfa = (prix * tauxFcfa).round();

        print("Prix : $prix € soit $prixFcfa FCFA");

    }

    {
        //exercice 1.5
        String titre = 'Fjallraven Backpack';
        double prix = 109.95;
        bool enPromo = true;
        const String nomApp = "Sunumarket"; 

        print('''
            ==== $nomApp ====
            $titre
            Prix : $prix €
            En promo : $enPromo
            ====================
        ''');
    }

    
   
   
}