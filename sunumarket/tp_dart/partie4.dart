final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];
const double tauxFcfa = 655.957;

void main()
{

  exo1();
  exo2();
  exo3();
  exo4();
  exo5();
  exo6();
}

  //exercie 4.1
  double totalLigne(double prix, int quantite){
      return prix * quantite;
  }
  void exo1(){
    double total = totalLigne(22.3, 3);
    print('Total : ${total.toStringAsFixed(2)} €');
  }

//exercice 4.2
  int convertirEnFcfa(double prixEuro) => (prixEuro*tauxFcfa).round();
  void exo2(){
    print(convertirEnFcfa(109.95));
  }

  //exercice 4.3
  String formaterPrix(double montant, {String devise = '€', int decimales = 2}){
    return '${montant.toStringAsFixed(decimales)} $devise';
  }

  void exo3(){
    print(formaterPrix(22.3));
    print(formaterPrix(4628, devise: 'FCFA', decimales: 0));
  }

  //erxercice 4.4
  double appliquerRemise({required double prix, double pourcentage = 10}){
    return prix - (prix*0.10);
  }

  void exo4(){
    print(appliquerRemise(prix: 64.0).toStringAsFixed(2));
    print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));

    //appliquerRemise(); 
    //sans les arguments notre programme ne compilera pas et dart signale l'erreur prix is required , required nous oblige a fournir le prix mais pourcentage lui il a une valeur par defaut
      
  }

  //exercice 4.5
  String messageBienvenue(String prenom, [String? ville]){
    if(ville == null){
      return ('Bienvenue sur SunuMarket, $prenom !');
    }else{
      return('Bienvenue sur SunuMarket, $prenom de $ville !');
    }
  }

  void exo5(){
    print(messageBienvenue('Awa'));
    print(messageBienvenue('Awa', 'Thies'));
  }
    
  
  //exercice 4.6
  void exo6(){

    List<Map<String, dynamic>> filtrer(
      List<Map<String, dynamic>> produits, bool Function (Map<String, dynamic>) critere,){

        List<Map<String, dynamic>> resultat = [];

        for(var p in produits){
          if(critere(p)){
            resultat.add(p);
          }
        }  
        return resultat;    
      }  

    var moins100 = catalogue.where((p) => p['price'] < 100).toList(); //pour chaque produit dont le prix est inferieur a 100 on le filtre dans le where et le net dans une nouvelle liste
      for(var p in moins100){
        print('Moins de 100 euro : ${p['title']} - ${p['price']}');
      }

      List<String> titresMajuscules =
      catalogue.map((p) => p['title'].toString().toUpperCase()).toList();
      print(titresMajuscules);

      double total = catalogue.fold<double>(0.0, (somme, p) => somme+p['price']); //on part de 0.0, et à chaque produit on ajoute son prix à somme. Le <double> précise le type du résultat.
      double moyenne = total / catalogue.length;
      print('La valeur totale : ${total.toStringAsFixed(2)} €');
      print('Prix moyen : ${moyenne.toStringAsFixed(2)} €');

      var elec = filtrer(catalogue, (p) => p['category'] == 'electronics');
      for (var p in elec){
        print('Electronics : ${p['title']}');
      }

      var notes = filtrer(catalogue, (p) => p['rating'] >= 4);
      print('Notes >= 4 : ${notes.length} produits');
      for(var p in notes){
        print('${p['title']} - ${p['rating']}');
      }
  }
  
  
  
  
  