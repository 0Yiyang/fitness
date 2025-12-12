import { CheckIn } from '../model/UserProfile';

// 用于添加打卡记录的接口（不需要id）
interface CheckInWithoutId {
  sportType: string;
  duration: number;
  checkInTime?: string;
}

// 内存缓存工具类（用于预览器环境）
export class MemoryCache {
  private static checkInList: CheckIn[] = []
  private static nextId: number = 1

  // 添加打卡记录到内存缓存
  static addCheckIn(checkIn: CheckInWithoutId): CheckIn {
    const newCheckIn: CheckIn = {
      id: MemoryCache.nextId++,
      sportType: checkIn.sportType,
      duration: checkIn.duration,
      checkInTime: checkIn.checkInTime || new Date().toLocaleString()
    }

    MemoryCache.checkInList.unshift(newCheckIn) // 添加到开头（最新记录在前）
    console.info('MemoryCache: 打卡记录已添加到内存缓存，ID:', newCheckIn.id)
    console.info('MemoryCache: 当前缓存记录数:', MemoryCache.checkInList.length)

    return newCheckIn
  }

  // 获取所有打卡记录
  static getAllCheckIns(): CheckIn[] {
    return [...MemoryCache.checkInList]
  }

  // 获取分页打卡记录
  static getCheckIns(pageSize: number = 20): CheckIn[] {
    return MemoryCache.checkInList.slice(0, pageSize)
  }

  // 清空内存缓存
  static clear(): void {
    MemoryCache.checkInList = []
    MemoryCache.nextId = 1
    console.info('MemoryCache: 内存缓存已清空')
  }

  // 获取缓存记录数
  static getCount(): number {
    return MemoryCache.checkInList.length
  }
}

