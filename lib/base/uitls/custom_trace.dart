import '../../mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 10:24:29
/// FilePath: /mrd_flutter_framworks/lib/base/uitls/custom_trace.dart
/// Description:
///

enum CustomTraceType {
  callerFunction, //调用者，适合普通类使用
  supercaller, //调用者的上一层，适合基类使用
}

class CustomTrace {
  final StackTrace trace;
  final CustomTraceType type;

  // String fileName;
  // String functionName;
  String callerFunctionName;
  String lineNumber;
  // int columnNumber;

  CustomTrace(this.trace, {this.type = CustomTraceType.callerFunction}) {
   try {
     _parseTrace();
   } catch (e) {
      JPatLogUtils.e("CustomTrace初始化出错：${e.toString()}");
   }
  }

  String _getFunctionNameFromFrame(String frame) {
    /* Just giving another nickname to the frame */
    var currentTrace = frame;

    /* To get rid off the #number thing, get the index of the first whitespace */
    var indexOfWhiteSpace = currentTrace.indexOf(' ');

    /* Create a substring from the first whitespace index till the end of the string */
    var subStr = currentTrace.substring(indexOfWhiteSpace);

    /* Grab the function name using reg expr */
    var indexOfFunction = subStr.indexOf(RegExp(r'[A-Za-z0-9]'));

    /* Create a new substring from the function name index till the end of string */
    subStr = subStr.substring(indexOfFunction);

    indexOfWhiteSpace = subStr.indexOf(' ');

    /* Create a new substring from start to the first index of a whitespace. This substring gives us the function name */
    subStr = subStr.substring(0, indexOfWhiteSpace);

    return subStr;
  }

  void _parseTrace() {
    /* The trace comes with multiple lines of strings, (each line is also known as a frame), so split the trace's string by lines to get all the frames */
    var frames = this.trace.toString().split("\n");

    /* The first frame is the current function */
    // this.functionName = _getFunctionNameFromFrame(frames[0]);

    if (this.type == CustomTraceType.callerFunction) {
      /* The second frame is the caller function */
        var traceString = frames.length>2?frames[2]:':';
      this.callerFunctionName = _getFunctionNameFromFrame(traceString);
      /* The first frame has all the information we need */
    
      /* Search through the string and find the index of the file name by looking for the '.dart' regex */
      var indexOfFileName = traceString.indexOf(RegExp(r'[A-Za-z]+.dart'));
      var fileInfo = traceString.substring(indexOfFileName).replaceAll(')', '');
      var listOfInfos = fileInfo.split(":");
      // this.fileName = listOfInfos[0];
      this.lineNumber =  listOfInfos[1];
      // var columnStr = listOfInfos[2];
      // columnStr = columnStr.replaceFirst(")", "");
      // this.columnNumber = int.parse(columnStr);
    } else {
      var traceString =  frames.length>3?frames[3]:':';
      this.callerFunctionName = _getFunctionNameFromFrame(traceString);
      var indexOfFileName = traceString.indexOf(RegExp(r'[A-Za-z]+.dart'));
      var fileInfo = traceString.substring(indexOfFileName).replaceAll(')', '');
      var listOfInfos = fileInfo.split(":");
      this.lineNumber = listOfInfos[1];
    // }
  }
}
}