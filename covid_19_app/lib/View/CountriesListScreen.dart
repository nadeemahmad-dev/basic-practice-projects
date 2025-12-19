import 'package:covid_19_app/Services/states_services.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'DetailScreen.dart';

class CountriesList extends StatefulWidget {
  const CountriesList({Key? key}) : super(key: key);

  @override
  State<CountriesList> createState() => _CountriesListState();
}

class _CountriesListState extends State<CountriesList> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    StateServices stateServices = StateServices();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controller,
                cursorColor: Colors.white,
                onChanged: (value) {
                  setState(() {});
                },
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                    hintText: 'Search with Country Name',
                    hintStyle: TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: BorderSide(color: Colors.white)),
                    enabled: true,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50.0),
                        borderSide: BorderSide(color: Colors.white))),
              ),
            ),
            Expanded(
                child: FutureBuilder(
                    future: stateServices.countriesListApi(),
                    builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                      if (!snapshot.hasData) {
                        return ListView.builder(
                            itemCount: 10,
                            itemBuilder: (context, index) {
                              return Shimmer.fromColors(
                                  child: Column(
                                    children: [
                                      ListTile(
                                        leading: Container(
                                          height: 50,
                                          width: 50,
                                          color: Colors.white,
                                        ),
                                        title: Container(
                                          height: 10,
                                          width: 80,
                                          color: Colors.white,
                                        ),
                                        subtitle: Container(
                                          height: 10,
                                          width: 80,
                                          color: Colors.white,
                                        ),
                                      )
                                    ],
                                  ),
                                  baseColor: Colors.grey.shade700,
                                  highlightColor: Colors.grey.shade100);
                            });
                      } else {
                        return ListView.builder(
                            itemCount: snapshot.data!.length,
                            itemBuilder: (context, index) {
                              String name = snapshot.data![index]['country'];
                              if (controller.text.isEmpty) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) =>
                                            DetailScreen(
                                              image: snapshot.data![index]['countryInfo']['flag'],
                                              name: snapshot.data![index]['country'],
                                              active:snapshot.data![index]['active'],
                                              critical: snapshot.data![index]['critical'],
                                              test: snapshot.data![index]['tests'],
                                              totalDeaths: snapshot.data![index]['deaths'],
                                              totalCases: snapshot.data![index]['cases'],
                                              totalRecovered: snapshot.data![index]['recovered'],

                                            )));
                                  },
                                  child: Column(
                                    children: [
                                      ListTile(
                                        leading: Image(
                                          height: 50,
                                          width: 50,
                                          image: NetworkImage(
                                              snapshot.data![index]
                                              ['countryInfo']['flag']),
                                        ),
                                        title: Text(
                                          snapshot.data![index]['country'],
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        subtitle: Text(
                                          snapshot.data![index]['cases']
                                              .toString(),
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              } else if (name.toLowerCase().contains(controller.text.toLowerCase())) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) =>
                                            DetailScreen(
                                              image: snapshot.data![index]['countryInfo']['flag'],
                                              name: snapshot.data![index]['country'],
                                              active:snapshot.data![index]['active'],
                                              critical: snapshot.data![index]['critical'],
                                              test: snapshot.data![index]['tests'],
                                              totalDeaths: snapshot.data![index]['deaths'],
                                              totalCases: snapshot.data![index]['cases'],
                                              totalRecovered: snapshot.data![index]['recovered'],

                                            )));
                                  },
                                  child: Column(
                                    children: [
                                      ListTile(
                                        leading: Image(
                                          height: 50,
                                          width: 50,
                                          image: NetworkImage(
                                              snapshot.data![index]
                                              ['countryInfo']['flag']),
                                        ),
                                        title: Text(
                                          snapshot.data![index]['country'],
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        subtitle: Text(
                                          snapshot.data![index]['cases']
                                              .toString(),
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              }
                              else {
                                Container();
                              }
                            });
                      }
                    }))
          ],
        ),
      ),
    );
  }
}
