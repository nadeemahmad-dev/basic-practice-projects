import 'package:covid_19_app/Model/WorldStatesModel.dart';
import 'package:covid_19_app/Services/states_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController controller= AnimationController(duration: const Duration(seconds: 5), vsync: this)..repeat();
  @override
  void dispose(){
    super.dispose();
    controller.dispose();
  }
  final colors=<Color>[
    const Color(0xff4285f4),
    const Color(0xff1aa260),
    const Color(0xffde5246)
  ];

  @override
  Widget build(BuildContext context) {
    StateServices stateServices =StateServices();
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height *0.01,),
              FutureBuilder(
                  future: stateServices.fecthWorkStateRecords(),
                  builder: (context ,AsyncSnapshot<WorldStatesModel> snapshot){
                if(!snapshot.hasData){
                  return Expanded(
                      flex: 1,
                      child: SpinKitFadingCircle(
                        color: Colors.white,
                        size: 50.0,
                        controller: controller,
                      ));
                }
                else{
                  return Column(
                    children: [
                      PieChart(dataMap: {
                        "Total":double.parse(snapshot.data!.cases.toString()),
                        "Recoverd":double.parse(snapshot.data!.recovered.toString()),
                        "Death":double.parse(snapshot.data!.deaths.toString())

                      },
                        chartValuesOptions: const ChartValuesOptions(
                          showChartValuesInPercentage: true
                        ),

                        chartRadius: MediaQuery.of(context).size.width/3.2,
                        animationDuration: const Duration(milliseconds: 1200),
                        chartType: ChartType.ring,
                        legendOptions: const LegendOptions(
                            legendPosition: LegendPosition.left
                        ),
                        colorList: colors,),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.02),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade900,
                            borderRadius: BorderRadius.circular(30)
                          ),
                          child: Column(
                            children: [
                              ReuseableRow(title: 'Total', value: snapshot.data!.cases.toString()),
                              ReuseableRow(title: 'Death', value: snapshot.data!.deaths.toString()),
                              ReuseableRow(title: 'Recovered', value:snapshot.data!.recovered.toString()),
                              ReuseableRow(title: 'Active', value: snapshot.data!.active.toString(),),
                              ReuseableRow(title: 'Critical', value: snapshot.data!.critical.toString(),),
                              ReuseableRow(title: 'Today Deaths', value: snapshot.data!.todayDeaths.toString(),),
                              ReuseableRow(title: 'Today Recovered', value: snapshot.data!.todayRecovered.toString(),),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(context, 'countrieslist');
                    },
                        child: Container(
                          height: 50,
                          decoration:  BoxDecoration(
                            color: const Color(0xff1aa260),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(
                            child: Text('Track Countries'),
                          ),
                        ),
                      )
                    ],);}}),],
          ),),),);
  }
}
class ReuseableRow extends StatelessWidget {
  String title ,value;
  ReuseableRow({Key? key, required this.title,required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(top: 15,left: 10,right: 10,bottom: 5),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,style: const TextStyle(fontSize: 18),),
              Text(value ,style:const  TextStyle(fontSize: 18),),
            ],
          ),
          const SizedBox(height: 5,),
          const Divider(thickness: 1,),
        ],
      ),
    );
  }
}
