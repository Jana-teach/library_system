class BooksModel{
  final int id ;
  final String imageUrl;
  final int price ;
  final String title ;
  final String author ;
  final String description;
  final num rate ;

  BooksModel({required this.id, required this.imageUrl, required this.price, required this.title, required this.author, required this.description, required this.rate});


}

class BooksList{
  List<BooksModel>? books ;

  BooksList({required this.books});

  factory BooksList.fromjson(List json){
    List<BooksModel> temp = json.map<BooksModel>((item){
      return BooksModel(id: item["id"], imageUrl: item["imageUrl"], price: item["price"], title: item["title"], author: item["author"], description: item["description"], rate: item["rate"]);
    }).toList();
    return BooksList(books: temp);
  }
}


