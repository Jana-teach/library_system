import 'package:flutter/material.dart';
import 'package:library_system/providers/book_provider.dart';
import 'package:library_system/widgets/bookwidget.dart';
import 'package:provider/provider.dart';

class searchpage extends StatelessWidget {
  TextEditingController controller = TextEditingController();
  searchpage({super.key});
/////kjshdkhsafajO
  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<book_provider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search Books",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              hintText: "Search...."
            ),
            onChanged: (txt) {
              prov.getbookbysearch(query: txt);
            },
          ),
          Expanded(
            child: Consumer<book_provider>(
              builder: (BuildContext context, value, Widget? child) {
                if (value.serchbooks == null) {
                  return Text("No Books found");
                } else {
                  var bookss = value.serchbooks?.books;
                  return ListView.builder(
                    itemCount: bookss?.length,
                    itemBuilder: (context, index) => bookwidget(book: bookss![index])
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
