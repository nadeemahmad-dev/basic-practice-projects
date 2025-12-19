import 'package:api_project_1/model/task_list.dart';
import 'package:api_project_1/services/task.dart';
import 'package:flutter/material.dart';

class FilterTaskView extends StatefulWidget {
  String token;
   FilterTaskView({super.key, required this.token});

  @override
  State<FilterTaskView> createState() => _FilterTaskViewState();
}

class _FilterTaskViewState extends State<FilterTaskView> {
  DateTime? _startDate;
  DateTime? _endDate;
  TaskListingModel? model;
  Future<void> _pickStartDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
     
    
    if (pickedDate != null) {
      setState(() {
        _startDate = pickedDate;
        print(_startDate);
      });
      
    }
  }

  Future<void> _pickEndDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _endDate ?? (_startDate ?? DateTime.now()),
      firstDate: _startDate ?? DateTime(2000), // End date must be after start date
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _endDate = pickedDate;
      });
    }
  }

 bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(appBar: AppBar(title: Text('FIlter Task'),),
    body: Column(
      children: [
        Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _startDate == null
                      ? 'Start Date: Not selected'
                      : '${_startDate!.toLocal()}'.split(' ')[0],
                  style: TextStyle(fontSize: 16),
                  
                ),
                ElevatedButton(
                  onPressed: () => _pickStartDate(context),
                  child: Text('Pick Start Date'),
                ),
              ],
            ),
            SizedBox(height: 20),
            // End Date Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _endDate == null
                      ? 'End Date: Not selected'
                      : '${_endDate!.toLocal()}'.split(' ')[0],
                  style: TextStyle(fontSize: 16),
                ),
                ElevatedButton(
                  onPressed: () => _pickEndDate(context),
                  child: Text('Pick End Date'),
                ),
              ],
            ),
            const SizedBox(height: 40,),
           isLoading? Center(child: CircularProgressIndicator(),): 
           ElevatedButton(onPressed: (){
            isLoading=true;
            setState(() {
              
            });
            TaskServices().filterTask(token:widget.token.toString(), startDate: _startDate.toString(), endDate: _endDate.toString()).then((val){
              isLoading=false;
              setState(() {
                
              });
              model=val;
            });
            }, child: const Text('Filter Tasks')),
            if(model!=null)
            Expanded(child: ListView.builder(
              itemCount: model!.tasks!.length,
              itemBuilder: (context, i){
              return ListTile(
                title: Text(model!.tasks![i].description.toString()),
              );
            }))
      ],
    ),
    );
  }
}