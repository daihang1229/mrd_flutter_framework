///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-30 10:23:00
/// FilePath: /mrd_flutter_framworks/lib/widget/base_state.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;

abstract class BaseState<T extends StatefulWidget> extends State<T> {
  @override
  void dispose() {
    super.dispose();
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
setState(() {
      
    });
    
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  @override
  void setState(f) {
    super.setState((){
      if (!mounted) return;
      f();
    });
  }
}

abstract class BaseStateWithLifecycle<T extends StatefulWidget> extends StateWithLifecycle<T> {
  @override
  void dispose() {
    super.dispose();
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

   @override
  void setState(f) {
    super.setState((){
      if (!mounted) return;
      f();
    });
  }
}
