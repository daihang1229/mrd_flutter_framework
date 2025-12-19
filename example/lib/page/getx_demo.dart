import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

class GetXDemoViewModel extends GetxController {
  testfun1() {
    print("print function text ");
  }
}

/// GetX Demo 页面 - 演示延迟释放和二次进入问题
class GetXDemoPage extends StatefulWidget {
  const GetXDemoPage({super.key});

  @override
  State<GetXDemoPage> createState() => _GetXDemoPageState();
}

class _GetXDemoPageState extends BaseStateGetX<GetXDemoPage, GetXDemoViewModel> {
  @override
  void initState() {
    super.initState();

    registerViewModelWithTag(
      () => GetXDemoViewModel(),
    );

    debugPrint('GetXDemoPage initState -' + viewModel.hashCode.toString());
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BaseStateGetX - 测试'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => getOnBack(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              JDLButton(
                style: JDLButtonStyles.primary(text: "delete  GetXDemoViewModel"),
                onPressed: () {
                  Get.delete<GetXDemoViewModel>();
                  debugPrint('GetXDemoPage Clear -');
                },
              ),
              SizedBox(
                height: JDLSizes.spacingMini,
              ),
              JDLButton(
                style: JDLButtonStyles.solid(text: "get GetXDemoViewModel", color: JDLColors.success),
                onPressed: () {
                  debugPrint('GetXDemoPage getVM -' + viewModel.hashCode.toString());
                  viewModel.testfun1();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
