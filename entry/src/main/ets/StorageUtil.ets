// 简化版存储工具 - 只使用AppStorage
export class StorageUtil {
  // 移除静态属性，因为我们现在只使用AppStorage
  // 不需要preferences相关的属性了

  // 初始化默认数据
  static initDefaultData(): void {
    if (!AppStorage.has('userName')) {
      AppStorage.setOrCreate('userName', '用户');
    }
    if (!AppStorage.has('userHeight')) {
      AppStorage.setOrCreate('userHeight', '170');
    }
    if (!AppStorage.has('userWeight')) {
      AppStorage.setOrCreate('userWeight', '65');
    }
    if (!AppStorage.has('userAge')) {
      AppStorage.setOrCreate('userAge', '25');
    }
  }

  // 获取用户资料
  static getUserProfile(): {
    userName: string,
    userHeight: string,
    userWeight: string,
    userAge: string
  } {
    return {
      userName: AppStorage.get('userName') as string || '用户',
      userHeight: AppStorage.get('userHeight') as string || '170',
      userWeight: AppStorage.get('userWeight') as string || '65',
      userAge: AppStorage.get('userAge') as string || '25'
    };
  }

  // 设置用户资料
  static setUserProfile(profile: {
    userName: string,
    userHeight: string,
    userWeight: string,
    userAge: string
  }): void {
    AppStorage.setOrCreate('userName', profile.userName);
    AppStorage.setOrCreate('userHeight', profile.userHeight);
    AppStorage.setOrCreate('userWeight', profile.userWeight);
    AppStorage.setOrCreate('userAge', profile.userAge);
  }
}