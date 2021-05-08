///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 16:45:05
/// FilePath: /mrd_flutter_framworks/lib/base/widget/common_list_smart_list.dart
/// Description: 
///
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/screenutil.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/base/style/dimens.dart';
import 'package:mrd_flutter_framworks/base/style/images.dart';
import 'package:mrd_flutter_framworks/base/style/style.dart';
import 'package:mrd_flutter_framworks/base/uitls/mistack_touch.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../base_state_refresh_list_model.dart';

///list 刷新  加载 封装
class ComSmartList extends StatelessWidget {
  final ViewStateRefreshListModel model;
  final IndexedWidgetBuilder itemBuilder;
  final IndexedWidgetBuilder separatorBuilder;
  ComSmartList({@required this.model, this.itemBuilder,this.separatorBuilder});

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: model.refreshController,
      header: RefresherHeader(),
      footer: RefresherFooter(),
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      enablePullUp: true,
      child: ListView.separated(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.only(top: dimenHOf(ComDimensRes.itemSpace)),
        itemCount: model.mList.length,
        itemBuilder: itemBuilder,
        separatorBuilder: separatorBuilder??(BuildContext context, int index) => Container(
          height: ComDimensRes.itemSpace,
          color: Colors.transparent,
        ),
      ),
    );
  }
}

///携带状态管理的listView
class ComSmartListWithConsumer<T extends ViewStateRefreshListModel>
    extends StatelessWidget {
  final ViewStateRefreshListModel model;
  final IndexedWidgetBuilder itemBuilder;
  final bool showBtnRefresh;///列表是否显示刷新按钮
  final ScrollController controller;///列表滚动监听
  final Color dividerColor;
  final double dividerHeight;
  final IndexedWidgetBuilder separatorBuilder;

  ComSmartListWithConsumer({
    @required this.model,
    this.itemBuilder,
    controller,
    this.showBtnRefresh = true,
    this.separatorBuilder,
    this.dividerColor,
    this.dividerHeight
  }):this.controller = controller ?? model.scrollController;

  @override
  Widget build(BuildContext context) {
    return Consumer<T>(
      builder: (context, model, widget) {
        return showBtnRefresh ? Stack(
          children: [
            _buildSmartList(context),
            Positioned(
                bottom: 10,
                right: 10,
                child: BtnRefreshListWidget(
                    controller:controller,
                    showBtn: showBtnRefresh,
                    onTapRefresh:(){
                       model.scrollController.animateTo(0.0, duration: Duration(milliseconds: 500), curve: Curves.easeOut);
                      // model.refreshController.requestRefresh(needMove: true,duration: const Duration(milliseconds: 65));
                    }
                )
            ),
          ],
        ):_buildSmartList(context);
      },
    );
  }

  _buildSmartList(context){
    return SmartRefresher(
      controller: model.refreshController,
      header: RefresherHeader(),
      footer: RefresherFooter(),
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      enablePullUp: true,
      child: ListView.separated(
        controller:controller,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.only(top: dimenHOf(ComDimensRes.itemSpace)),
        itemCount: model.mList.length,
        itemBuilder: itemBuilder,
        shrinkWrap: true,
        separatorBuilder: separatorBuilder??(BuildContext context, int index) => Container(
          height: dividerHeight ?? ComDimensRes.itemSpace,
          color: dividerColor ?? Colors.transparent,
        ),
      ),
    );
  }
}


///携带状态管理的listView
class ComSmartFutureListWithConsumer<T extends BaseStateFutureRefreshListModel>
    extends StatelessWidget {
  final BaseStateFutureRefreshListModel model;
  final IndexedWidgetBuilder itemBuilder;
  final bool showBtnRefresh;///列表是否显示刷新按钮 默认不刷新
  final ScrollController controller;///列表滚动监听
  final Color dividerColor;
  final double dividerHeight;
  final IndexedWidgetBuilder separatorBuilder;

  ComSmartFutureListWithConsumer({
    @required this.model,
    this.itemBuilder,
    controller,
    this.showBtnRefresh = true,
    this.separatorBuilder,
    this.dividerColor,
    this.dividerHeight
  }):this.controller = controller ?? model.scrollController;


  @override
  Widget build(BuildContext context) {
    return Consumer<T>(
      builder: (context, model, widget) {
        return showBtnRefresh ? Stack(
          children: [
            _buildSmartList(context),
            Positioned(
                bottom: 10,
                right: 10,
                child: BtnRefreshListWidget(
                    controller:controller,
                    showBtn: showBtnRefresh,
                    onTapRefresh:(){
                      model.scrollController.animateTo(0.0, duration: Duration(milliseconds: 500), curve: Curves.easeOut);
                      // model.refreshController.requestRefresh(needMove: true,duration: const Duration(milliseconds: 65));
                    }
                )
            ),
          ],
        ):_buildSmartList(context);
      },
    );
  }
  _buildSmartList(context){
    return SmartRefresher(
      controller: model.refreshController,
      header: RefresherHeader(),
      footer: RefresherFooter(),
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      enablePullUp: true,
      child: ListView.separated(
        controller:controller,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.only(top: dimenHOf(ComDimensRes.itemSpace)),
        itemCount: model.mList.length,
        itemBuilder: itemBuilder,
        dragStartBehavior:DragStartBehavior.down,
        // shrinkWrap: true,
        separatorBuilder: separatorBuilder??(BuildContext context, int index) => Container(
          height: dividerHeight ?? ComDimensRes.itemSpace,
          color: dividerColor ?? Colors.transparent,
        ),
      ),
    );
  }
}

///携带状态管理的listView
class ComListWithConsumer<T extends ViewStateRefreshListModel>
    extends StatelessWidget {
  final ViewStateRefreshListModel model;
  final IndexedWidgetBuilder itemBuilder;
  final IndexedWidgetBuilder separatorBuilder;
  ComListWithConsumer({@required this.model, this.itemBuilder,this.separatorBuilder});

  @override
  Widget build(BuildContext context) {
    return Consumer<T>(
      builder: (context, model, widget) {
        return ListView.separated(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.only(top: dimenHOf(ComDimensRes.itemSpace),bottom: dimenHOf(ComDimensRes.itemSpace)),
          itemCount: model.mList.length,
          itemBuilder: itemBuilder,
          shrinkWrap: true,
          separatorBuilder: separatorBuilder??(BuildContext context, int index) => Container(
            height: ComDimensRes.itemSpace,
            color: Colors.transparent,
          ),
        );
      },
    );
  }
}

///pc分页列表控件
class ComPCListWithConsumer<T extends BaseStatePCFutureRefreshListModel>
    extends StatelessWidget {
  final BaseStatePCFutureRefreshListModel model;
  final IndexedWidgetBuilder itemBuilder;
  final IndexedWidgetBuilder separatorBuilder;
  final ShouldRebuild<T> shouldRebuild;
  ComPCListWithConsumer({@required this.model, @required this.itemBuilder,this.shouldRebuild,this.separatorBuilder});

  @override
  Widget build(BuildContext context) {
    return Selector<T,T>(
      shouldRebuild: shouldRebuild??(model, other) {
        var shouldRebuild = model.needUpdateList; // model?.refreshController?.footerStatus != other?.refreshController?.footerStatus ||
        model.needUpdateList = false;
        return shouldRebuild;
      },
      selector:(context,model){
        return model;
        // return  model.refreshController.footerMode.value;
      },
      builder: (context,state,child){
        return _buildListBody(model);
      },
    );
  }
  _buildListBody(model){
    return Stack(
      children: [
        RefreshConfiguration(
          enableBallisticLoad:false,
          autoLoad: true,
          child: SmartRefresher(
            controller: model.refreshController,
            header: RefresherHeader(),
            footer:  ClassicFooter(
                loadStyle:LoadStyle.ShowWhenLoading,
                loadingIcon: AppThemeCircleProgress()),
            onRefresh: model.refresh,
            onLoading: model.loadMore,
            enablePullUp: true,
            enablePullDown: true,
            child: ListView.separated(
              controller:model.scrollController,
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.only(top: 35,bottom: 35),
              itemCount: model.mList.length,
              itemBuilder:itemBuilder,
              separatorBuilder: (context,index){
                return Container(height: ComDimensRes.itemSpace,);
              },
            ),
          ),
        ),
        Positioned(
            top: 0,
            left: 0,
            right: 0,
            child:Consumer<T>(builder: (context,model,child){
              return model.isTop ? Container(
                  padding: EdgeInsets.only(left: 10,right: 10),
                  height: 35,
                  child: Row(
                    children: [
                      Expanded(child: ComTxt.getTextContentCommon(model.curPageNum)),
                      ComTxt.getTextContentCommon(model.downLoadPageNum),
                    ],
                  )):SizedBox.shrink();
            })
        ),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child:Consumer<T>(builder: (context,model,child){
              return model.isBottom && !model.isTop? Container(
                  padding: EdgeInsets.only(left: 10,right: 10),
                  height: 35,
                  child: Row(
                    children: [
                      Expanded(child:ComTxt.getTextContentCommon(model.curPageNum)),
                      ComTxt.getTextContentCommon(model.upLoadPageNum),
                    ],
                  )):SizedBox.shrink();
            })
        ),
      ],
    );
  }
}


///携带状态管理的listView
class ComList extends StatelessWidget {
  final IndexedWidgetBuilder itemBuilder;
  final int itemCount;
  final IndexedWidgetBuilder separatorBuilder;
  ComList({@required this.itemCount, @required this.itemBuilder,this.separatorBuilder});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.only(top: dimenHOf(ComDimensRes.itemSpace),bottom: dimenHOf(ComDimensRes.itemSpace)),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      shrinkWrap: true,
      separatorBuilder: separatorBuilder??(BuildContext context, int index) => Container(
        height: ComDimensRes.itemSpace,
        color: Colors.transparent,
      ),
    );
  }
}

/// 通用的footer
///
/// 由于国际化需要context的原因,所以无法在[RefreshConfiguration]配置
class RefresherFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClassicFooter(
        loadingIcon: AppThemeCircleProgress());
  }
}

class RefresherHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WaterDropHeader(
      refresh: AppThemeCircleProgress(),
    );
  }
}

class AppThemeCircleProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      child: CircularProgressIndicator(
        backgroundColor: Colors.transparent,
        strokeWidth: 3,
        valueColor: AlwaysStoppedAnimation<Color>(Colors.redAccent),
      ),
    );
  }
}

///悬浮刷新界面按钮
class BtnRefreshListWidget extends StatefulWidget {
  ///当前列表滚动监听
  final ScrollController controller;
  ///刷新回调
  final GestureTapCallback onTapRefresh;
  ///当前列表是否可以显示btn
  final bool showBtn;
  BtnRefreshListWidget({key,
    this.controller,
    this.onTapRefresh,
    this.showBtn
  }):super(key:key);
  @override
  _BtnRefreshListWidgetState createState() => _BtnRefreshListWidgetState();
}

class _BtnRefreshListWidgetState extends State<BtnRefreshListWidget> {
  final MistakeTouch mistakeTouch = MistakeTouch();
  bool curShowBtn = false;//当前按钮的显示状态
  _BtnRefreshListWidgetState();
  @override
  void initState() {
    super.initState();
    if(widget.showBtn) widget.controller?.addListener(_updateBtnListener);
  }

  @override
  void dispose() {
    super.dispose();
    if(widget.showBtn) widget.controller?.removeListener(_updateBtnListener);
  }

  ///更新按钮显示
  _updateBtnListener(){
    if(widget.controller.position.pixels > ScreenUtil.defaultSize.height * 1){
      if(!curShowBtn){
        setState(() {
          curShowBtn = true;
        });
      }
    }else{
      if(curShowBtn){
        setState(() {
          curShowBtn = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if(widget.showBtn)
      return curShowBtn ?GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: (){
          if(!mistakeTouch.canPass("refreshController.requestRefresh")) return;
          widget.onTapRefresh?.call();
        },
        child: Padding(
          padding: EdgeInsets.only(left: 20,top: 20,bottom: 20),
          child:  JPatImage.loadImageFromFileOrResource(ComImageRes.button_to_top,package:Config.PACKAGE_MRD ),
        ),
      ):SizedBox.shrink();
    return SizedBox.shrink();
  }
}
