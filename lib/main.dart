import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(const HomeWork());
}

class HomeWork extends StatelessWidget {
  const HomeWork({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Home Work 2',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Home Work 2'),
          centerTitle: true,
        ),
        body: DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
                bottom: TabBar(
                    tabs: [
                      Tab(icon: Icon(Icons.list),text: "List",),
                      Tab(icon: Icon(Icons.insert_emoticon_outlined), text: "Icon",),
                    ]
                )
            ),
            body: TabBarView(
                children: [
                  Column(
                    children: [
                      Expanded(child:
                        ListView.separated(
                          itemCount: 11,
                          separatorBuilder: (context,index) => Divider(),
                          itemBuilder: (context,index){
                            return ListTile(
                              title: Text("Title $index"),
                              subtitle: Text("subtitle $index"),
                              leading: Icon(Icons.settings),
                              trailing: Icon(Icons.navigate_next),
                            );
                          }
                        )
                      ),
                    ]
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DropdownButton(
                          value: "Русский",
                          items: ["Русский", "English", "Українська", "Français"].map((String value) {
                            return DropdownMenuItem(value: value, child: Text(value));
                          }).toList(),
                          onChanged: (String? value){

                          }
                      ),
                      IconButton(
                        onPressed: (){},
                        icon: Icon(Icons.info),
                        iconSize: 40,
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 300,
                            height: 300,
                            child: Image.network('https://i.pinimg.com/1200x/d0/33/d1/d033d1f412cd95731ce00dabfee76517.jpg'),
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 90),
                            child: Text("Это фото сделано вручную без ии", style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white),),
                          )
                        ]
                      )
                    ],
                  )
                ]
            ),
          ),
        ),
      ),
    );
  }
}
