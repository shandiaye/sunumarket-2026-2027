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
}

  //exo1
  String badgePrix(double prix){
    if(prix <20){
      return('Petit prix');
    }else if(prix <100){
      return('Prix moyen');
    }else{
      return('Premium');
    }
  }

  void exo1(){
    for(var p in catalogue){
      print('${p['title']} - Badge : ${badgePrix(p['price'])}');
    }
  }

  //exo2
  double fraisLivraison(double totalPanier) => totalPanier>=50 ?0.0 : 5.0 ;
  void exo2(){
    print('Livraison pour 30  € : ${fraisLivraison(30)} €');
    print('Livraison pour 120  € : ${fraisLivraison(120)} €');
  }

  //exo3
  void exo3(){
    for (int i = 0; i< catalogue.length; i++){
        print('${i+1}. ${catalogue[i]['title']}');
    }

    int cptNote = 0;
    for(var p in catalogue){
      if(p['rating'] >= 4 ){
        cptNote++;
      }
    }
    print('Il y a : $cptNote produits dont la note est >= 4');

    int stock = 5;
    while(stock >=2){
      stock -=2;
      print('Stock apres achat : $stock');
    }
    print('Rupture de stock');

  }

  //exo4
    double reductionPromo(String code, double sousTotal){
      switch(code){
        case 'BIENVENUE':
          return sousTotal * 0.10;

        case 'TABASKI':
          return sousTotal * 0.20;  

        case 'SUNU5':
          return 5.0;  
          
        default:
          print('Code promo invalide');
          return 0.0;  
      }
    }

    void exo4(){
      print(reductionPromo('BIENVENUE', 100).toStringAsFixed(2));
      print(reductionPromo('TABASKI', 100).toStringAsFixed(2));
      print(reductionPromo('SUNU5', 100).toStringAsFixed(2));
      print(reductionPromo('aicha', 100).toStringAsFixed(2));
    }
  
  