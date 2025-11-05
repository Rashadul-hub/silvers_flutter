import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});


  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:  Colors.deepPurple[100],
      body:  SafeArea(
        child: CustomScrollView(
          slivers: [
        
            /// SLIVER APP BAR
             SliverAppBar(
               toolbarHeight: 100,
               // expandedHeight: 300,
               // centerTitle: true,
               // pinned: true,
               // floating: true,
               // leading: Icon(Icons.menu),
               // title: Text("S L I V E R A P P B A R",style: TextStyle(color: Colors.white)),
               backgroundColor: Colors.white,
               // flexibleSpace:  FlexibleSpaceBar(
               //   background: Image.network("https://marketplace.canva.com/EAFBAmRozFQ/1/0/1600w/canva-cyan-purple-pink-gradient-color-and-style-video-background-eUOIOtsRh6A.jpg", fit: BoxFit.cover,),
               //   title: Text("S L I V E R A P P B A R",style: TextStyle(color: Colors.white)),
               //   centerTitle: true,
               // ),
               flexibleSpace:  FlexibleSpaceBar(
                 background:Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.end,
                     children: [
                       Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Column(
                             mainAxisAlignment: MainAxisAlignment.start,
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Text(
                                   "Welcome Back!",
                                   style: TextStyle(
                                       fontSize: 18,
                                       color: Colors.grey[600]
                                   )),
                               SizedBox(height: 4),
                               Text("Arefin", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87))
                             ],
                           ),
                           IconButton(onPressed: (){}, icon: Icon(Icons.notifications_outlined,color: Colors.deepPurple,size: 28,)),
                         ],
                       ),
                     ],
                   ),
                 )
               ),
        
             ),
             SliverAppBar(
               expandedHeight: 200,
               floating: true,
               backgroundColor: Colors.deepPurple,
               flexibleSpace:  FlexibleSpaceBar(
                 titlePadding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                 background:Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text("\$5,270.00", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
                     Text("Current Balance", style: TextStyle(fontSize: 16, color: Colors.white70)),
                   ],
                 ),
        
                 title:Text("Wallet", style: TextStyle(color: Colors.white)),
               ),
        
             ),
             SliverAppBar(
               expandedHeight: 140,
               toolbarHeight: 140,
               pinned: true,
               backgroundColor: Colors.white,
               flexibleSpace:  FlexibleSpaceBar(
                  background:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text("Quick actions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                       SizedBox(height: 10),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.spaceAround,
                         children: [
                           _buildQuickAction(icon: Icons.send,label: 'Send'),
                           _buildQuickAction(icon: Icons.receipt,label: 'Receipt'),
                           _buildQuickAction(icon: Icons.add,label: 'Top up'),
                         ],
                       )
                     ],
                    ),
                  ),
        
                ),
        
             ),
        
            /// SLIVER TITLE
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Recent Transactions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),

                )
              ),
            ),

            /// SLIVER LIST VIEW DATA
            SliverList(
               delegate: SliverChildBuilderDelegate((context, index){
              return _buildTransactionTile(
                  title: 'Transaction $index',
                  subtitle: 'Details of transaction $index',
                  amount: (index.isEven? '+' : '-') + '\$${(index + 1) * 20}',
                  isPositive: index.isEven);
              },childCount: 11),
            ),

            /// SLIVER CONTAINER
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    color:  Colors.deepPurple[200],
                    height: 300,
                    child: Center(
                      child: Text(
                        "THIS IS A CONTAINER",
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 24,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),



            SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lightbulb_outline, size: 64, color: Colors.deepPurple,),
                  SizedBox(height: 16),
                  Text(
                    'Explore New Features',style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),),

                  SizedBox(height: 8),

                  Text(
                    textAlign: TextAlign.center,
                    'Stay tunned for exciting updates and  improvements',style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),),

                  SizedBox(height: 24),
                  
                  ElevatedButton(
                    onPressed: (){},
                    child: Text(
                        'Learn More',
                        style: TextStyle(
                      color: Colors.white
                    ),
                      ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,vertical: 12
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20)
                      )
                    ),
                  )

                ],
              ),
            )
        
        
          ],
        ),
      ),
    );
  }


  Widget _buildQuickAction({required IconData icon, required String label}){
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.deepPurple.withOpacity(0.1),
          child: Icon(icon,color: Colors.deepPurple, size: 30),
        ),
        SizedBox(height: 8),
        Text(label,style: TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _buildTransactionTile({required String title, required String subtitle,required String amount,required isPositive}){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        child:  ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: Icon(
              isPositive ? Icons.arrow_upward : Icons.arrow_downward,
              color: isPositive ? Colors.green : Colors.red,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold
            ),
          ),
          subtitle: Text(subtitle),
          trailing: Text(
            amount, style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isPositive ? Colors.green : Colors.red
          ),
          ),
        ),
      ),
    );
  }


}
