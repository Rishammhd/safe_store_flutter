import 'package:flutter/material.dart';
import 'package:safe_store/database/firestoredatabase.dart';
import 'package:safe_store/service/authhelper.dart';
import 'package:safe_store/widgets/floatingshowdialogue.dart';
import 'package:safe_store/widgets/logoutshowdailog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SafeStore",
          style: TextStyle(
            fontFamily: "Montserrat",
            fontWeight: FontWeight.w900,
            color: Colors.white,
            fontSize: 25,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        // centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              logoutdailog(context);
            },
            icon: Image.asset("asset/image/logout.png", width: 35),
            tooltip: "LogOut",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          openmodalsheet(context);
        },
        child: Icon(Icons.add_box),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "USERID: ${Authhelper.uid}",
              style: TextStyle(color: const Color.fromARGB(214, 226, 7, 7)),
            ),
            SizedBox(height: 10),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseHelper.getuserdata(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No data avialable"));
                  }
                  final docs = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final data = docs[index].data();
                      final id = docs[index].id;
                      return Card(
                        elevation: 4,

                        color: const Color.fromARGB(255, 180, 205, 67),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 25,
                            child: ClipOval(
                              child:
                                  (data['image'] != null &&
                                      data['image'].toString().isNotEmpty)
                                  ? Image.network(
                                      data['image'],
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Icon(
                                              Icons.person,
                                              size: 30,
                                            );
                                          },
                                    )
                                  : const Icon(Icons.person, size: 20),
                            ),
                          ),
                          title: Text(
                            data['username'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['phonenumber'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                data['email'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  openmodalsheet(
                                    context,
                                    id: id,
                                    username: data['username'],
                                    phonenumber: data['phonenumber'],
                                    email: data['email'],
                                    imageurl: data['image'],
                                  );
                                },
                                icon: Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () async {
                                  await FirebaseHelper.deletedata(id);
                                },
                                icon: Icon(Icons.delete),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
