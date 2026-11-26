import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class HomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  var riveFileLoader;
  //RiveWidgetController? riveController;
  //bool? checkStatus;
  
  @override
  void initState() {
    super.initState();
    riveFileLoader = FileLoader.fromAsset("assets/rive/favo.riv", riveFactory: Factory.flutter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home"),),
      body: Center(
        child: SizedBox(
          height: 100,
          width: 100,
          child: RiveWidgetBuilder(
              fileLoader: riveFileLoader,
              stateMachineSelector: StateMachineSelector.byName("State Machine 1"),
              builder: (context, riveState){
                if(riveState is RiveLoaded){
                  return InkWell(
                    onTap: (){

                      var checkStatus = riveState.controller.stateMachine.boolean("check");

                      checkStatus!.value = !checkStatus!.value;

                    },
                      child: RiveWidget(controller: riveState.controller, fit: Fit.contain,));
                }

                if(riveState is RiveFailed){
                  print("error: ${riveState.error}");
                }

                return Container();

              })

        ),
      ),
    );
  }
}