part of jd.mrd_flutter_frameworks;
class EventSinkBean {
   String moduleName;
   int code;
   dynamic data;

   EventSinkBean.fromJson(Map<String, dynamic> json)
       : moduleName = json['moduleName'],
         code = json['code'],
         data = json['data'];
}