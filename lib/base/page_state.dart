///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:03:39
/// FilePath: /jpat_flutter_framworks/lib/base/jpat_page_state.dart
/// Description: 
///
/// 页面状态类型
enum PageState {
  IDLE,    //界面空闲状态
  SUCCESS, //界面请求成功
  LOADING, //加载中
  EMPTY,   //无数据
  ERROR,   //加载失败
  ERROR_NO_CONNECT //网络异常错误
}
