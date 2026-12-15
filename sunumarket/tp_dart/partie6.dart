
final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];
const double tauxFcfa = 655.957;

//on recupere nos fonctions dans les parties 4 et 5
double totalLigne(double prix, int quantite) => prix * quantite;

int convertirEnFcfa(double prixEuro) => (prixEuro * tauxFcfa).round();

double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0.0 : 5.0;

double reductionPromo(String code, double sousTotal) {
  switch (code) {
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

Map<String, dynamic>? trouverProduit(int id){
  for(var p in catalogue){
    if(p['id'] == id){
      return p;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}){
  if(trouverProduit(idProduit) == null){
    print('Produit introuvable !');
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0)+ quantite; //si le produit est déjà dedans, on obtient sa quantité (par exemple 3) s'il n'y est pas on obtient null 

}

void  retirerDuPanier(Map<int, int> panier, int idProduit){
  int? quantite = panier[idProduit];
  if(quantite == null){ //c'est a dire que le dire n'est pas dans le panier
    return;
  }
  if(quantite <= 1){
    panier.remove(idProduit); // si la quantite est de 1 on supprime le produit de notre panier
  }else{
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier){
  double total =0;
  for(var p in panier.entries){
    var produit = trouverProduit(p.key); //on lui passe l'id du produit qui est la cle 
    if(produit != null){
      total += totalLigne(produit['price'], p.value); // on lui passe le prix du produit x sa quantite
    }
  }
  return total;
} 

void afficherRecu(Map<int, int> panier, {String? codePromo}){
    print('======== Reçu SunuMarket ========');

    for(var p in panier.entries){
      var produit = trouverProduit(p.key);
      if(produit == null){
        continue;
      }

      double ligne = totalLigne(produit['price'], p.value);
      print('${produit['title']} x${p.value} : ${ligne.toStringAsFixed(2)} €');
    }

    double st = sousTotal(panier);
    double reduction = codePromo == null ? 0.0 : reductionPromo(codePromo, st);
    double apresReduc = st - reduction;
    double livraison = fraisLivraison(apresReduc);
    double total = apresReduc +  livraison;

    String TexteL = livraison == 0? 'offerte' : '${livraison.toStringAsFixed(2)} €';

    print('Sous-total : ${st.toStringAsFixed(2)} €');
    if(codePromo != null){
        print('Reduction ($codePromo) : ${reduction.toStringAsFixed(2)} €'); 
    }
    print('Livraison : $TexteL');
    print('Total : ${total.toStringAsFixed(2)} € soit ${convertirEnFcfa(total)} FCFA');
    print('======================================');
    
}      
 
void main()
{
  Map<int, int> panier = {};
  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2,quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5);

  retirerDuPanier(panier, 5);
  ajouterAuPanier(panier, 42);

  afficherRecu(panier, codePromo: 'TABASKI');

  // le bonus
  List<Map<String, dynamic>> catalogue2 = [...catalogue];
  catalogue2.sort((a,b) => a['price'].compareTo(b['price']));
  print('Les 3 produits les mois chers : ');
  for(var p in catalogue2.take(3)){
    print('${p['title']} - ${p['price'].toStringAsFixed(2)} €');
  }
}