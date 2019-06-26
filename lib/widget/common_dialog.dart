part of jd.mrd_flutter_frameworks;

//展示list选择的dialog
Future<T> showSelectedDialogWithList<T>(BuildContext context,
    List<T> list,
    DialogListItemBuilder<T> build,) async {
  return await showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 260,
              maxWidth: 260,
            ),
            child: ListView(
              shrinkWrap: true,
              children: list.map((data) {
                return GestureDetector(
                  onTap: () => Navigator.of(context).pop(data),
                  child: ListTile(
                    title: build(data),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      });
}



//展示list选择的dialog
Future<T> showSelectedDialog<T>(
    BuildContext context,
    Stream<List<T>> stream,
    DialogListItemBuilder<T> build,
    ) async {
  return await showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 260,
              maxWidth: 260,
            ),
            child: StreamBuilder(
              stream: stream,
              builder: (c, snapshot) {
                List<T> list = snapshot.data;

                if (list == null) {
                  return Container(
                    alignment: Alignment.center,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                  );
                } else if (list.isEmpty) {
                  return Container(
                    alignment: Alignment.center,
                    child: Text("未查询到数据！"),
                  );
                } else {
                  return ListView(
                    shrinkWrap: true,
                    children: list.map((data) {
                      return GestureDetector(
                        onTap: () => Navigator.of(context).pop(data),
                        child: ListTile(
                          title: build(data),
                        ),
                      );
                    }).toList(),
                  );
                }
              },
            ),
          ),
        );
      });
}

//展示多选list选择的dialog
Future<List<T>> showMultipleSelectedDialog<T>(BuildContext context,
    Stream<List<T>> stream,
    DialogListItemBuilder<T> build,
    DialogListSelectItemCallback<T> selectCallback) async {
  return await showDialog(
      context: context,
      builder: (ctx) {
        return new Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxHeight: 260,
              maxWidth: 260,
            ),
            child: StatefulBuilder(
                builder: (context, state) {
                  return new StreamBuilder(
                    stream: stream,
                    builder: (c, snapshot) {
                      List<T> list = snapshot.data;

                      if (list == null) {
                        return Container(
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.green),
                          ),
                        );
                      } else if (list.isEmpty) {
                        return Container(
                          alignment: Alignment.center,
                          child: Text("未查询到数据！"),
                        );
                      } else {
                        return
                          new Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              new Expanded(
                                  child: new ListView(
                                    shrinkWrap: true,
                                    children: list.map((data) {
                                      return GestureDetector(
                                        onTap: () { //点击做成回调的方式，由调用方处理选中
                                          state(() {
                                            selectCallback(data);
                                          });
                                        },
                                        child: ListTile(
                                          title: build(data),
                                        ),
                                      );
                                    }).toList(),
                                  )),
                              new Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  new GestureDetector(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: new Container(
                                        margin: EdgeInsets.only(right: 10.0),
                                        color: Colors.blue,
                                        width: 80.0,
                                        height: 50.0,
                                        child: new Center(
                                          child: new Text(
                                            '关闭',
                                            style: new TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      )
                                  ),
                                  new GestureDetector(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: new Container(
                                        color: Colors.blue,
                                        width: 80.0,
                                        height: 50.0,
                                        child: new Center(
                                          child: new Text(
                                            '确定',
                                            style: new TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      )
                                  ),
                                ],
                              ),
                            ],
                          );
                      }
                    },
                  );
                }
            ),
          ),
        );
      });
}

///选择日期和具体时间
void goTimeSelect(
    BuildContext context,
    TimeSelectedCallback callback,
    { DateTime initialDate,
      DateTime firstDate,
      DateTime lastDate,
    }) async {
  DateTime date = await showDatePicker(
    context: context,
    initialDate: initialDate == null ? DateTime.now() : initialDate,
    firstDate: firstDate == null ? DateTime(2019) : firstDate,
    lastDate: lastDate == null ? DateTime(2100) : lastDate,
    locale: Locale('zh'),
    builder: (BuildContext context, Widget child) {
      return Theme(
        data: ThemeData.dark(),
        child: child,
      );
    },
  );

  if (date != null) {
    TimeOfDay time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: DateTime.now().hour,
        minute: DateTime.now().minute,
      ),
      builder: (BuildContext context, Widget child) {
        return Theme(
          data: ThemeData.dark(),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
            child: child,
          ),
        );
      },
    );

    if (time != null) {
      String selectTime =
          "${fourDigits(date.year)}-${twoDigits(date.month)}-${twoDigits(date.day)}"
          " ${twoDigits(time.hour)}:${twoDigits(time.minute)}:00";
      callback(selectTime);
    }
  }
}