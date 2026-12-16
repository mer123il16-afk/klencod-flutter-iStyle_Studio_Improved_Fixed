import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const IStyleApp());

const ink = Color(0xFF111322);
const violet = Color(0xFF8B70FF);
const cyan = Color(0xFF61DDF2);

class IStyleApp extends StatelessWidget {
  const IStyleApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'iStyle Studio',
    theme: ThemeData(useMaterial3: true, brightness: Brightness.dark,
      scaffoldBackgroundColor: ink, colorScheme: ColorScheme.fromSeed(seedColor: violet, brightness: Brightness.dark),
      fontFamily: 'Roboto'),
    home: const StudioHome(),
  );
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});
  @override State<StudioHome> createState() => _StudioHomeState();
}
class _StudioHomeState extends State<StudioHome> {
  int tab = 0;
  int mood = 0;
  int theme = 0;
  bool animate = true;
  bool powerSave = true;
  double speed = .55;
  final moods = ['لطيف','عصبي','شرس','هادئ','راقص'];
  final themes = ['فضائي','مخترق','ملعب','كرتوني','فاخر'];
  final colors = [violet, const Color(0xFF32D583), const Color(0xFF4EA1FF), const Color(0xFFFF8BB5), const Color(0xFFFFB547)];
  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(), _studio(), _themes(), _settings()
    ];
    return Directionality(textDirection: TextDirection.rtl, child: Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF191B2D), indicatorColor: violet.withOpacity(.22),
        selectedIndex: tab, onDestinationSelected: (v)=>setState(()=>tab=v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label:'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label:'الاستوديو'),
          NavigationDestination(icon: Icon(Icons.palette_rounded), label:'القوالب'),
          NavigationDestination(icon: Icon(Icons.tune_rounded), label:'الإعدادات'),
        ],
      ),
    ));
  }

  Widget _home() => ListView(padding: const EdgeInsets.all(20), children: [
    Row(children:[const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      Text('iStyle Studio',style:TextStyle(fontSize:27,fontWeight:FontWeight.w900)),
      SizedBox(height:4), Text('اصنع شكل هاتفك بطريقتك',style:TextStyle(color:Colors.white60))
    ])), Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:violet.withOpacity(.18),borderRadius:BorderRadius.circular(16)),child:const Icon(Icons.auto_awesome,color:violet))]),
    const SizedBox(height:22),
    Container(height:300, decoration:BoxDecoration(borderRadius:BorderRadius.circular(28),gradient:const LinearGradient(colors:[Color(0xFF30275D),Color(0xFF171D37),Color(0xFF123D50)],begin:Alignment.topLeft,end:Alignment.bottomRight)),
      child:Stack(children:[
        Positioned(top:18,right:18,child:Text('معاينة تفاعلية',style:TextStyle(color:Colors.white.withOpacity(.8)))),
        const Positioned(left:18,top:18,child:Icon(Icons.battery_full,color:Colors.white70)),
        Center(child:Container(width:174,height:230,padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:const Color(0xFF101321),borderRadius:BorderRadius.circular(30),border:Border.all(color:Colors.white24,width:2),boxShadow:[BoxShadow(color:violet.withOpacity(.3),blurRadius:30)]),
          child:Column(children:[
            const Text('9:41',style:TextStyle(fontSize:34,fontWeight:FontWeight.w300)),
            const Text('الثلاثاء • 16 ديسمبر',style:TextStyle(fontSize:9,color:Colors.white60)),
            const SizedBox(height:12),
            SizedBox(height:82,child:SpiderPreview(mood:mood, animate:animate && !powerSave, speed:speed)),
            const Spacer(),
            Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
              _miniIcon(Icons.camera_alt,cyan),_miniIcon(Icons.music_note,Colors.pinkAccent),_miniIcon(Icons.sports_soccer,Colors.greenAccent)
            ])
          ]))),
        Positioned(bottom:14,left:14,right:14,child:Row(children:[
          _pill('العنكبوت: ${moods[mood]}',Icons.pets),
          const Spacer(),_pill('بطارية  ${powerSave?'توفير':'عادي'}',Icons.battery_5_bar)
        ]))
      ])),
    const SizedBox(height:18),
    const Text('ابدأ التخصيص',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
    const SizedBox(height:12),
    GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.7,children:[
      _actionCard('الشخصيات','اصنع شخصية تفاعلية',Icons.pets,()=>setState(()=>tab=1)),
      _actionCard('الأيقونات','ألوان وأشكال متنوعة',Icons.apps,()=>setState(()=>tab=1)),
      _actionCard('البطارية','تصاميم نسبة الشحن',Icons.battery_charging_full,()=>setState(()=>tab=1)),
      _actionCard('الخلفيات','مشاهد وثيمات حية',Icons.wallpaper,()=>setState(()=>tab=2)),
    ])
  ]);

  Widget _studio()=>ListView(padding:const EdgeInsets.all(20),children:[
    const Text('استوديو التخصيص',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),
    const SizedBox(height:6),const Text('تحكم بالشخصية والألوان والحركة.',style:TextStyle(color:Colors.white60)),
    const SizedBox(height:18),
    Container(height:190,decoration:BoxDecoration(borderRadius:BorderRadius.circular(24),gradient:const LinearGradient(colors:[Color(0xFF30275D),Color(0xFF124052)])),child:SpiderPreview(mood:mood,animate:animate && !powerSave,speed:speed)),
    const SizedBox(height:18),const Text('شخصية العنكبوت',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
    const SizedBox(height:10),Wrap(spacing:8,runSpacing:8,children:List.generate(moods.length,(i)=>ChoiceChip(label:Text(moods[i]),selected:mood==i,onSelected:(_)=>setState(()=>mood=i)))),
    const SizedBox(height:18),SwitchListTile(contentPadding:EdgeInsets.zero,title:const Text('تشغيل الحركة في المعاينة'),value:animate,onChanged:(v)=>setState(()=>animate=v)),
    const Text('سرعة الحركة'),Slider(value:speed,onChanged:(v)=>setState(()=>speed=v),activeColor:violet),
    const SizedBox(height:12),const Text('ألوان التصميم',style:TextStyle(fontWeight:FontWeight.bold)),
    const SizedBox(height:10),Wrap(spacing:12,children:List.generate(colors.length,(i)=>GestureDetector(onTap:()=>setState(()=>theme=i),child:Container(width:38,height:38,decoration:BoxDecoration(color:colors[i],shape:BoxShape.circle,border:Border.all(color:theme==i?Colors.white:Colors.transparent,width:3)))))),
    const SizedBox(height:18),
    _actionCard('رفع صورة شخصية','واجهة جاهزة لإضافة اختيار الصور',Icons.add_a_photo,()=>_message('إضافة الصور تحتاج ربط منتقي الصور في مرحلة البناء التالية.')),
    const SizedBox(height:10),_actionCard('إنشاء أيقونة','جهّز أيقوناتك بألوان مختلفة',Icons.apps,()=>_message('محرر الأيقونات قيد التوسعة.'))
  ]);

  Widget _themes()=>ListView(padding:const EdgeInsets.all(20),children:[
    const Text('معرض القوالب',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),
    const Text('اختر مظهراً وابدأ بتعديله.',style:TextStyle(color:Colors.white60)),
    const SizedBox(height:18),
    _themeTile('Cyber Hacker','أسود • أخضر • تأثيرات رقمية',Icons.terminal,[const Color(0xFF071C19),const Color(0xFF1B765C)],0),
    _themeTile('ملعب كرة القدم','عشب أخضر • أضواء • أجواء رياضية',Icons.sports_soccer,[const Color(0xFF0A4D35),const Color(0xFF70B84C)],1),
    _themeTile('Cartoon World','ألوان مرحة وشخصيات كرتونية',Icons.face_retouching_natural,[const Color(0xFF713F8C),const Color(0xFFFF9EBD)],2),
    _themeTile('Luxury Glass','زجاج • بنفسجي • إضاءة ناعمة',Icons.diamond,[const Color(0xFF30275D),const Color(0xFF8B70FF)],3),
    _themeTile('Neon Gaming','نيون وأجواء ألعاب',Icons.sports_esports,[const Color(0xFF15133D),const Color(0xFF1C8FA8)],4),
    const SizedBox(height:12),const Text('يمكن دمج ألوان القوالب وعناصرها داخل الاستوديو.',style:TextStyle(color:Colors.white54))
  ]);

  Widget _settings()=>ListView(padding:const EdgeInsets.all(20),children:[
    const Text('الأداء والإعدادات',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),
    const SizedBox(height:14),
    SwitchListTile(title:const Text('وضع توفير الطاقة'),subtitle:const Text('تقليل الحركة والمؤثرات في المعاينة'),value:powerSave,onChanged:(v)=>setState(()=>powerSave=v)),
    const ListTile(leading:Icon(Icons.memory),title:Text('إدارة الذاكرة'),subtitle:Text('إعدادات الأداء قابلة للتوسعة')),
    const ListTile(leading:Icon(Icons.info_outline),title:Text('حول التطبيق'),subtitle:Text('iStyle Studio • إصدار تجريبي 1.0')),
    const SizedBox(height:20),
    const Text('ملاحظة: المعاينة داخل التطبيق لا تغيّر شاشة Android تلقائياً. تطبيق الأيقونات والخلفيات الحية على النظام يحتاج تكامل Android إضافياً وصلاحيات مناسبة.',style:TextStyle(color:Colors.white54,height:1.5))
  ]);

  Widget _themeTile(String title,String sub,IconData icon,List<Color> cs,int i)=>Card(color:const Color(0xFF1A1D30),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)),child:ListTile(contentPadding:const EdgeInsets.all(12),leading:Container(width:54,height:54,decoration:BoxDecoration(borderRadius:BorderRadius.circular(16),gradient:LinearGradient(colors:cs)),child:Icon(icon,color:Colors.white)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(sub,style:const TextStyle(fontSize:11,color:Colors.white60)),trailing:IconButton(icon:const Icon(Icons.arrow_forward_ios,size:16),onPressed:()=>setState(()=>theme=i))));
  Widget _actionCard(String title,String sub,IconData icon,VoidCallback tap)=>Material(color:const Color(0xFF1B1E31),borderRadius:BorderRadius.circular(18),child:InkWell(borderRadius:BorderRadius.circular(18),onTap:tap,child:Padding(padding:const EdgeInsets.all(14),child:Row(children:[Icon(icon,color:cyan,size:25),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(sub,style:const TextStyle(fontSize:11,color:Colors.white54))])),const Icon(Icons.chevron_left,color:Colors.white38)]))));
  Widget _miniIcon(IconData i,Color c)=>Container(width:32,height:32,decoration:BoxDecoration(color:c.withOpacity(.2),borderRadius:BorderRadius.circular(10)),child:Icon(i,color:c,size:18));
  Widget _pill(String t,IconData i)=>Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:7),decoration:BoxDecoration(color:Colors.black38,borderRadius:BorderRadius.circular(30)),child:Row(children:[Icon(i,size:13),const SizedBox(width:5),Text(t,style:const TextStyle(fontSize:10))]));
  void _message(String s)=>ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(s)));
}

class SpiderPreview extends StatefulWidget {
  final int mood;
  final bool animate;
  final double speed;
  const SpiderPreview({super.key, required this.mood, required this.animate, required this.speed});
  @override State<SpiderPreview> createState() => _SpiderPreviewState();
}
class _SpiderPreviewState extends State<SpiderPreview> with SingleTickerProviderStateMixin {
  late final AnimationController c;

  Duration get _duration => Duration(milliseconds: (5200 - widget.speed * 4200).round());

  @override
  void initState() {
    super.initState();
    c = AnimationController(vsync: this, duration: _duration);
    if (widget.animate) c.repeat();
  }

  @override
  void didUpdateWidget(covariant SpiderPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.speed != widget.speed) c.duration = _duration;
    if (widget.animate && (!oldWidget.animate || oldWidget.speed != widget.speed)) {
      c.repeat();
    } else if (!widget.animate && oldWidget.animate) {
      c.stop();
      c.value = 0;
    }
  }

  @override
  void dispose() { c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: c,
    builder: (context, _) => CustomPaint(
      painter: SpiderPainter(phase: widget.animate ? c.value : 0, mood: widget.mood),
      child: const SizedBox.expand(),
    ),
  );
}
class SpiderPainter extends CustomPainter {
  final double phase; final int mood;
  SpiderPainter({required this.phase,required this.mood});
  @override void paint(Canvas canvas,Size s){
    final p=Paint()..style=PaintingStyle.stroke..strokeWidth=3..strokeCap=StrokeCap.round..color=const Color(0xFF15131C);
    final fill=Paint()..color=const Color(0xFF252331);
    final cx=s.width/2+math.sin(phase*math.pi*2)*22, cy=s.height/2+math.sin(phase*math.pi*4)*5;
    for(int side in [-1,1]) for(int i=0;i<4;i++){
      final y=cy-18+i*12;
      final bend=math.sin(phase*math.pi*2+i+side)*5;
      final path=Path()..moveTo(cx+side*8,y)..quadraticBezierTo(cx+side*(23+bend),y-12,cx+side*(34+bend),y+((i%2==0)?-13:13));
      canvas.drawPath(path,p);
    }
    canvas.drawOval(Rect.fromCenter(center:Offset(cx,cy+10),width:29,height:38),fill);
    canvas.drawCircle(Offset(cx,cy-13),17,fill);
    final eye=Paint()..color=mood==1||mood==2?Colors.redAccent:Colors.white;
    canvas.drawCircle(Offset(cx-6,cy-16),3.5,eye);canvas.drawCircle(Offset(cx+6,cy-16),3.5,eye);
    final shine=Paint()..color=Colors.white.withOpacity(.35);
    canvas.drawCircle(Offset(cx-9,cy-22),2,shine);
    if(mood==4){final arc=Paint()..color=const Color(0xFFFFD166)..style=PaintingStyle.stroke..strokeWidth=2;canvas.drawArc(Rect.fromCenter(center:Offset(cx,cy+34),width:35,height:12),0,math.pi,false,arc);}
    if(mood==1||mood==2){final brow=Paint()..color=Colors.redAccent..strokeWidth=2;canvas.drawLine(Offset(cx-12,cy-25),Offset(cx-3,cy-22),brow);canvas.drawLine(Offset(cx+12,cy-25),Offset(cx+3,cy-22),brow);}
  }
  @override bool shouldRepaint(covariant SpiderPainter old)=>old.phase!=phase||old.mood!=mood;
}
