
export class UserProfile {
  userName: string = ''
  userHeight: number = 0
  userWeight: number = 0
  userAge: number = 0
  gender: string = ''
  get bmi(): number {
    if (this.userHeight > 0 && this.userWeight > 0) {
      return this.userWeight / ((this.userHeight / 100) * (this.userHeight / 100))
    }
    return 0
  }
}

export class WorkoutPlan {
  planName: string = '基础健身计划'
  exercises: Exercise[] = [
    new Exercise('俯卧撑', '3组 × 10次', '胸部训练'),
    new Exercise('深蹲', '3组 × 15次', '腿部训练'),
    new Exercise('仰卧起坐', '3组 × 20次', '腹部训练'),
    new Exercise('平板支撑', '3组 × 30秒', '核心训练')
  ]
  todayWorkout: string = '今日训练：胸部+核心训练'
}

export class Exercise {
  name: string
  sets: string
  category: string

  constructor(name: string, sets: string, category: string) {
    this.name = name
    this.sets = sets
    this.category = category
  }
}

export class SharedPlan {
  userName: string = ''
  planName: string = ''
  description: string = ''
  exercises: Exercise[] = []
  likes: number = 0
  timestamp: number = Date.now()
}
// 定义打卡数据结构
export interface CheckIn {
  id: number; // 主键
  sportType: string; // 运动类型（如跑步、健身）
  duration: number; // 运动时长（分钟）
  checkInTime: string; // 打卡时间（格式：YYYY-MM-DD HH:mm:ss）
}
