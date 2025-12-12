// 简化版存储工具 - 只使用AppStorage

interface UserProfile {
  userName: string;
  userHeight: string;
  userWeight: string;
  userAge: string;
}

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
  static getUserProfile(): UserProfile {
    const profile: UserProfile = {
      userName: (AppStorage.get('userName') ?? '用户') as string,
      userHeight: (AppStorage.get('userHeight') ?? '170') as string,
      userWeight: (AppStorage.get('userWeight') ?? '65') as string,
      userAge: (AppStorage.get('userAge') ?? '25') as string
    };
    return profile;
  }

  // 设置用户资料
  static setUserProfile(profile: UserProfile): void {
    AppStorage.setOrCreate('userName', profile.userName);
    AppStorage.setOrCreate('userHeight', profile.userHeight);
    AppStorage.setOrCreate('userWeight', profile.userWeight);
    AppStorage.setOrCreate('userAge', profile.userAge);
  }
}