import 'package:flutter/material.dart';
import 'package:wp_clone1/views/MessageScreen/message_screen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Map> chatlist =[
      {
        'name' : 'Md.Mehedi hasan Rabby',
        'image':'https://png.pngtree.com/png-clipart/20230927/original/pngtree-man-avatar-image-for-profile-png-image_13001877.png',
        'last_msg':'Hello,how are you',
        'time':'07:00 PM',
        'count':0,
      },
      {
        'name' : 'Hasibur rahman',
        'image':'https://png.pngtree.com/png-clipart/20240314/original/pngtree-avatar-with-flat-style-png-image_14587877.png',
        'last_msg':'i need developer',
        'time':'07:20 PM',
        'count':1,
      }
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF075E55),
          title: Text(
            'WhatsApp',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
              color: Colors.white,
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert),
              color: Colors.white,
            ),
          ],
          bottom: TabBar(
            // ignore: deprecated_member_use
            unselectedLabelColor: Colors.white.withOpacity(.5),
            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.camera_alt_rounded)),
              Tab(text: 'CHATS'),
              Tab(text: 'STATUS'),
              Tab(text: 'CALLS'),
            ],
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: TabBarView(
          children: [
            Text('tab1'),
            ListView.builder(
              itemCount: chatlist.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => MessageScreen(
                      name: chatlist[index]['name'],
                      image: chatlist[index]['image'],
                    ),) );
                  },
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(chatlist[index]['image']),
                  ),
                  title: Text(
                    chatlist[index]['name'],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    chatlist[index]['last_msg'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        chatlist[index]['time'],
                        style: TextStyle(color:chatlist[index]['count']==0?Colors.black: Color(0xFF10CE62)),
                      ),
                      chatlist[index]['count']==0?const SizedBox(): Container(
                        height: 25,
                        width: 25,
                        decoration: BoxDecoration(
                          color: Color(0xFF10CE62),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(chatlist[index]['count'].toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Text('tab3'),
            Text('tab4'),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: () {},
          backgroundColor: const Color(0xFF075E55),
          child: const Icon(Icons.message, color: Colors.white),
        ),
      ),
    );
  }
}
