library jd.mrd_flutter_frameworks;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:math';
import 'dart:ui' show ImageFilter;

import 'package:bot_toast/bot_toast.dart';
import 'package:flustars/flustars.dart';
import 'package:flutter/cupertino.dart' as cupertino;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import 'package:common_utils/common_utils.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart' as material;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:jaguar_retrofit/jaguar_retrofit.dart';
import 'package:jd_flutter_lifecycle_state/flutter_lifecycle_state.dart';
import 'package:jpat_flutter_appbar/jpat_appbar_widgets.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:jpat_flutter_log_pkg/jpat_flutter_log_pkg.dart';
import 'package:jpat_triangle_pop_view/index.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/extention/asperct_raio_image.dart';
import 'package:mrd_flutter_framworks/util/event_bus_event.dart';
import 'package:mrd_flutter_framworks/util/event_bus_util.dart';
import 'package:package_info/package_info.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

import 'package:mrd_flutter_framworks/common/native_channels.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:url_launcher/url_launcher.dart';
import 'base/config.dart';

export 'package:mrd_flutter_framworks/extention/any_extention.dart';
export 'package:mrd_flutter_framworks/extention/number_extention.dart';
export 'package:scan/scan.dart';
export 'package:toast/toast.dart';

/**bloc*/
part 'package:mrd_flutter_framworks/bloc/bloc_provider.dart';

part 'package:mrd_flutter_framworks/common/base_frame_dto.dart';
/**common*/
part 'package:mrd_flutter_framworks/common/channels.dart';

part 'package:mrd_flutter_framworks/common/event_sink_bean.dart';

part 'package:mrd_flutter_framworks/common/extension_compat.dart';

part 'package:mrd_flutter_framworks/common/text_scale_provider.dart';

part 'package:mrd_flutter_framworks/constant/base_config.dart';

part 'package:mrd_flutter_framworks/extention/jpat_image.dart';

part 'package:mrd_flutter_framworks/log/logger.dart';

part 'package:mrd_flutter_framworks/net/driverapp_builder.dart';

part 'package:mrd_flutter_framworks/net/net_work_string.dart';

part 'package:mrd_flutter_framworks/res/colors.dart';

part 'package:mrd_flutter_framworks/res/dimens.dart';

part 'package:mrd_flutter_framworks/common/funcs.dart';

/**util*/
part 'package:mrd_flutter_framworks/util/cache_util.dart';

part 'package:mrd_flutter_framworks/util/double_utils.dart';

part 'package:mrd_flutter_framworks/util/duration_util.dart';

part 'package:mrd_flutter_framworks/util/int_utils.dart';

part 'package:mrd_flutter_framworks/util/jd_base64_util.dart';

part 'package:mrd_flutter_framworks/util/jd_constants.dart';

part 'package:mrd_flutter_framworks/util/jd_dialog_common_utils.dart';

part 'package:mrd_flutter_framworks/util/jpat_log_utils.dart';

part 'package:mrd_flutter_framworks/util/map_utils.dart';

part 'package:mrd_flutter_framworks/extention/JPatImage.dart';

part 'package:mrd_flutter_framworks/net/driverapp_base_callback.dart';

part 'package:mrd_flutter_framworks/util/ToastUtils.dart';

part 'package:mrd_flutter_framworks/util/event_bus_util.dart';

part 'package:mrd_flutter_framworks/util/event_bus_utils.dart';

part 'package:mrd_flutter_framworks/util/native_utils.dart';

part 'package:mrd_flutter_framworks/util/navigator_util.dart';

part 'package:mrd_flutter_framworks/util/string_utils.dart';

part 'package:mrd_flutter_framworks/util/toast_utils.dart';

part 'package:mrd_flutter_framworks/widget/base_state.dart';

part 'package:mrd_flutter_framworks/widget/base_state_with_textScale.dart';

part 'package:mrd_flutter_framworks/widget/base_stateful_widget.dart';

/**widget*/
part 'package:mrd_flutter_framworks/widget/common_divider.dart';

part 'package:mrd_flutter_framworks/widget/common_widgets.dart';

part 'package:mrd_flutter_framworks/widget/fixed_size_text.dart';

part 'package:mrd_flutter_framworks/widget/jd_base_frame.dart';

part 'package:mrd_flutter_framworks/widget/jd_common_three_btn_dialog.dart';

part 'package:mrd_flutter_framworks/widget/jd_dialog_widget.dart';

part 'package:mrd_flutter_framworks/widget/jd_frame_abnormal_widget.dart';

part 'package:mrd_flutter_framworks/widget/jd_stateful_builder_base_frame.dart';

part 'package:mrd_flutter_framworks/widget/loading_translucence_widget.dart';

part 'package:mrd_flutter_framworks/widget/loading_widget.dart';

part 'package:mrd_flutter_framworks/widget/nested_scroll_view_refresh_indicator.dart';

part 'package:mrd_flutter_framworks/widget/progress_view.dart';

part 'package:mrd_flutter_framworks/widget/text_button.dart';

part 'package:mrd_flutter_framworks/widget/widget_expansion_tile.dart';
