
import { UserProfile, WorkoutPlan } from '../model/UserProfile'

interface UserProfileData {
  userName: string
  userHeight: number
  userWeight: number
  userAge: number
}

export class StorageUtil {
  static initPreferences(context: object): void {
    console.info('Storage preferences initialized')
  }

  static setUserProfile(profile: UserProfile): void {
    AppStorage.setOrCreate('userProfile', profile)
  }

  static setWorkoutPlan(plan: WorkoutPlan): void {
    AppStorage.setOrCreate('workoutPlan', plan)
  }

  static getUserProfile(): UserProfile {
    return AppStorage.get('userProfile') || new UserProfile()
  }

  static getWorkoutPlan(): WorkoutPlan {
    return AppStorage.get('workoutPlan') || new WorkoutPlan()
  }
  static saveUserProfile(profile: UserProfileData): void {
    const userProfile = new UserProfile()
    userProfile.userName = profile.userName
    userProfile.userHeight = profile.userHeight
    userProfile.userWeight = profile.userWeight
    userProfile.userAge = profile.userAge
    
    StorageUtil.setUserProfile(userProfile)
    console.info('User profile saved successfully')
  }

  static initDefaultData(): void {
    console.info('Initializing default data')
    // 这里可以添加初始化默认数据的逻辑
    // 例如：初始化默认的用户配置或训练计划
  }
}