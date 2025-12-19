import 'dart:async';

import 'package:flutter/material.dart';
import 'package:project_1/screens/sign_in_screen.dart';
import 'package:project_1/screens/sign_up_screen.dart';
import 'package:project_1/utils/button.dart';
import 'package:project_1/utils/colors.dart';
import 'package:project_1/utils/style.dart';

class TrendingScreen extends StatefulWidget {
  const TrendingScreen({super.key});

  @override
  State<TrendingScreen> createState() => _TrendingScreenState();
}

class _TrendingScreenState extends State<TrendingScreen> {
 final List<Map<String, String>> trendingItems = [
      {'title': 'A protester carries the Confederate flag after breaching US Capitol security', 'image': 'assets/images/trending image 1.webp', 'time': '5 hours ago', 'source': 'News18'},
      {'title': 'Another Trending Item', 'image': 'assets/images/trending image 2.jpeg', 'time': '5 hours ago', 'source': 'News18',},
      {'title': 'Another Trending Item 2', 'image': 'assets/images/trending image 3.png', 'time': '5 hours ago', 'source': 'News18',},
    ];
     List<bool> isLiked = [false, false, false];
     List<bool> isBooked = [false, false, false];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trending', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: trendingItems.length,
        itemBuilder: (context, index) {
          final item = trendingItems[index];
          return GestureDetector(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Padding(
                  padding: const EdgeInsets.only(left:20.0,right: 20),
                  child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.asset(
                    item['image']!, // replace with your image path
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                                ),
                ), // Placeholder for image
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Center(child: Text('News 18',style: AppTextStyles.body,textAlign: TextAlign.center,)),
                    ),
                    title: Text(item['title']!,style: AppTextStyles.body,),
                    subtitle: Row(
                      children: [
                        Text(item['time']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
                        const SizedBox(width: 10,),
                        const SizedBox(width: 15,child: Text('|',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10))),
                        Text(item['source']!,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),)
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15.0, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Change icon color based on liked state
                        IconButton(
                          onPressed: () {
                            if(isLiked[index]) {
                              setState(() {
                                isLiked[index] =false;
                              });
                              

                            }
                            else
                              showReactionBottomSheet(context, index, 'Like');
                          },
                          icon: Icon(
                            Icons.thumb_up_alt_outlined,
                            color: isLiked[index] ? Colors.blue : Colors.black, // Change color
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isBooked[index]=true;
                            });
                            showReactionBottomSheet(context, index, 'Book');
                          },
                          icon:  Icon(Icons.bookmark_border_outlined, color: isBooked[index]? Colors.blue :Colors.black ,),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.copy),
                        ),
                        IconButton(
                          onPressed: () {
                            showReactionBottomSheet(context, index, 'Share');
                          },
                          icon: const Icon(Icons.share_outlined),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 20,thickness: 0.3,)
                ],
              ),
            ),
          );
        },
      ),
    );
  }

 void showReactionBottomSheet(BuildContext context, int index, String type) {
   bool whatsappLoading= false;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return 
        type =='Like'?
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'React',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ReactionButton(
                    emoji: '👍',
                    label: 'Like',
                    onTap: () {
                    
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },
                  ),
                  ReactionButton(emoji: '❤️', label: 'Love', onTap: () {
                      
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },),
                  ReactionButton(emoji: '😂', label: 'Haha',onTap: () {
                      
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },),
                  ReactionButton(emoji: '😮', label: 'Wow',onTap: () {
                      
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },),
                  ReactionButton(emoji: '😢', label: 'Sad',onTap: () {
                    
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },),
                  ReactionButton(emoji: '😡', label: 'Angry',onTap: () {
                      
                      setState(() {
                        isLiked[index] = true;
                      });
                      Navigator.pop(context); 
                    },),
                ],
              ),
             const  SizedBox(height: 16),
            ],
          ),
        )
        : type=='Book'?
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Whoops',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text('Create an account or log in to Newzler to \ncontinue.',style: AppTextStyles.body,textAlign: TextAlign.center,),
              SizedBox(height: 16),
              Row(
                children: [
                Expanded(child:
                CustomButton(name: 'Login', txtColor: Colors.white,bgcolor: MYColors.buttonColor,callback: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context) => SignInScreen(),) );
                },)
                ),
                Expanded(child:
                CustomButton(name: 'Sign up', callback: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
                },)
                ),
                ],
              )
            ],
          ),
        ):const Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Share',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ShareButton( icon: Icon(Icons.abc, color: Colors.white,),label: 'WhatsApp',color: Colors.green,),
                    SizedBox(width: 20,),
                    ShareButton(icon: Icon(Icons.facebook, color: Colors.white,), label: 'Facebook',color:  Color.fromARGB(255, 11, 132, 232),),
                    SizedBox(width: 20,),
                    ShareButton(icon: Icon(Icons.chat, color: Colors.white,), label: 'Twitter',color: Color.fromARGB(255, 31, 62, 115),),
                    SizedBox(width: 20,),
                    ShareButton(icon: Icon(Icons.play_circle_fill_outlined, color: Colors.white,), label: 'Youtube',color: Color.fromARGB(255, 146, 16, 6),),
                    SizedBox(width: 20,),
                    ShareButton(icon: Icon(Icons.link, color: Colors.black,), label: 'Copy Link',color: Colors.grey,),
                    SizedBox(width: 20,),
                    ShareButton(icon: Icon(Icons.more_horiz_outlined, color: Colors.black,), label: 'More',color: Colors.grey,),
                  ],
                ),
              ),
             SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

}



class ReactionButton extends StatelessWidget {
  final String emoji;
  final String label;
  final VoidCallback? onTap;
  const ReactionButton({required this.emoji, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: 30),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class ShareButton extends StatefulWidget {
  final Icon icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  const ShareButton({required this.icon, required this.label, this.onTap, required this.color});

  @override
  State<ShareButton> createState() => _ShareButtonState();
}

class _ShareButtonState extends State<ShareButton> {
   bool _isLoading = false;

  void loading() {
    setState(() {
      _isLoading = true;
    });

    // Wait for 5 seconds before navigating
    Timer(const Duration(seconds: 5), () {
      setState(() {
        _isLoading = false;
        Navigator.pop(context);
      });
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading,
      child: Column(
        children: [
          _isLoading? CircularProgressIndicator(color: widget.color,):
          CircleAvatar(
            backgroundColor: widget.color,
            child: widget.icon,
          ),
          SizedBox(height: 8),
          Text(
            widget.label,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
