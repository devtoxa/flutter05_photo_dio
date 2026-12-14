import 'package:flutter05_photo_dio/Photo.dart';
import 'package:flutter05_photo_dio/PhotoRepositoryDio.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(PhothDio());
}

class PhothDio extends StatefulWidget {
  @override
  State<PhothDio> createState() => PhothHttpState();
}

class PhothHttpState extends State<PhothDio> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('test DIO photo')),
        body: FutureBuilder(
          future: Photorepositorydio().findAll(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              List<Photo> photoList = snapshot.data;
              return ListView.separated(
                itemCount: snapshot.data.length,
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey, height: 1, thickness: 1);
                },
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("albumId: ${photoList[index].albumId.toString()}"),
                        Text("ID: ${photoList[index].id.toString()}"),
                        Text("Title: ${photoList[index].title}"),
                        Text("url: ${photoList[index].url}"),
                        Text("url: ${photoList[index].thumbnailUrl}"),
                        Image.network(
                          photoList[index].thumbnailUrl,
                          width: 100,
                          height: 100,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("Error!!", style: TextStyle(color: Colors.red)),
              );
            } else {
              return Center(child: CircularProgressIndicator(strokeWidth: 2));
            }
          },
        ),
      ),
    );
  }
}
