
enum DriverRole {
  /// 游客角色
  ///
  /// 未登录或未认证的用户，功能受限
  /// - value: -1 (角色标识)
  /// - desc: '游客' (角色描述)
  /// - accountType: 22 (账号类型)
  noLicense(-1, '游客', 22),

  /// 京东自营司机
  ///
  /// 京东内部员工司机，拥有完整的系统权限
  /// - value: 1 (角色标识)
  /// - desc: '京东自营司机' (角色描述)
  /// - accountType: 1 (账号类型)
  jdDriver(1, '京东自营司机', 1),

  /// 三方司机
  ///
  /// 第三方合作伙伴司机，权限根据合作协议确定
  /// - value: 2 (角色标识)
  /// - desc: '承运商司机(三方)' (角色描述)
  /// - accountType: 2 (账号类型)
  thirdPartyDriver(2, '承运商司机', 2),

  /// 个体司机
  ///
  /// 个体经营的司机，拥有特定的业务权限
  /// - value: 3 (角色标识)
  /// - desc: '个体司机' (角色描述)
  /// - accountType: 22 (账号类型)
  individualDriver(3, '个体司机', 22),

  /// 三方和个体司机，同时拥有两个角色
  ///
  /// - value: 4 (角色标识)
  /// - desc: '三方和个体司机' (角色描述)
  /// - accountType: -1 (账号类型，无效类型，双角色无法判断具体类型)
  thirdPartyAndIndividualDriver(4, '承运商和个体司机', -1);


  /// 角色对应的整数值标识
  ///
  /// 用于与后端API交互和本地存储时的角色标识
  final int value;

  /// 角色的中文描述
  ///
  /// 用于UI显示的角色名称
  final String desc;

  /// 账号类型标识
  ///
  /// 用于区分不同类型账号的业务逻辑处理
  final int accountType;

  /// 枚举构造函数
  ///
  /// 创建司机角色枚举实例
  ///
  /// 参数：
  /// - [value] 角色的整数标识
  /// - [desc] 角色的中文描述
  /// - [accountType] 账号类型标识
  const DriverRole(this.value, this.desc, this.accountType);
}
