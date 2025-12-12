import { CheckIn } from '../model/UserProfile';
import { relationalStore } from '@kit.ArkData';
import { router } from '@kit.ArkUI';
import { MemoryCache } from '../utils/MemoryCache';

interface SportTypeStat {
  sportType: string;
  count: number;
  percentage: number;
}

@Entry
@Component
struct StatisticsPage {
  @State checkInList: CheckIn[] = []
  @State selectedPeriod: string = 'week' // 'week' or 'month'
  @State weeklyStats: Map<string, number> = new Map<string, number>()
  @State monthlyStats: Map<string, number> = new Map<string, number>()
  @State isLoading: boolean = false
  private static rdbStore: relationalStore.RdbStore | null = null // 全局复用
  private rdbStore: relationalStore.RdbStore | null = null
  // 内存缓存通过MemoryCache类管理

  build() {
    Column() {
      // 页面标题
      Row() {
        Text('运动统计')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
        
        Blank()
        
        Button('返回')
          .onClick(() => {
            router.back()
          })
          .backgroundColor('#F0F0F0')
          .fontColor('#666666')
          .borderRadius(20)
          .padding({ left: 15, right: 15 })
      }
      .width('100%')
      .margin({ bottom: 20 })

      // 时间段选择
      Row() {
        Button('本周')
          .onClick(() => {
            this.selectedPeriod = 'week'
            this.calculateWeeklyStats()
          })
          .backgroundColor(this.selectedPeriod === 'week' ? '#007DFF' : '#F0F0F0')
          .fontColor(this.selectedPeriod === 'week' ? Color.White : '#666666')
          .borderRadius(20)
          .width('45%')
          .height(40)
        
        Blank()
        
        Button('本月')
          .onClick(() => {
            this.selectedPeriod = 'month'
            this.calculateMonthlyStats()
          })
          .backgroundColor(this.selectedPeriod === 'month' ? '#007DFF' : '#F0F0F0')
          .fontColor(this.selectedPeriod === 'month' ? Color.White : '#666666')
          .borderRadius(20)
          .width('45%')
          .height(40)
      }
      .width('100%')
      .margin({ bottom: 20 })

      // 总体统计卡片
      Column() {
        Text('总体统计')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .margin({ bottom: 15 })

        Row() {
          Column() {
            Text(`${this.checkInList.length}`)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#007DFF')
            Text('总次数')
              .fontSize(12)
              .fontColor('#666666')
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)
          
          Column() {
            Text(`${this.getTotalDuration()}`)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#007DFF')
            Text('总时长(分钟)')
              .fontSize(12)
              .fontColor('#666666')
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)
          
          Column() {
            Text(`${this.getAverageDuration()}`)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#007DFF')
            Text('平均时长')
              .fontSize(12)
              .fontColor('#666666')
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)
        }
      }
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ bottom: 20 })
      .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: 2 })

      // 运动类型分布
      Column() {
        Text('运动类型分布')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .margin({ bottom: 15 })

        if (this.checkInList.length === 0) {
          Text('暂无数据')
            .fontSize(14)
            .fontColor('#999999')
            .margin({ top: 20, bottom: 20 })
        } else {
          ForEach(this.getSportTypeStats(), (item: SportTypeStat) => {
            Row() {
              Text(this.getSportIcon(item.sportType))
                .fontSize(20)
              
              Column() {
                Text(item.sportType)
                  .fontSize(14)
                  .fontWeight(FontWeight.Medium)
                  .fontColor('#333333')
                
                Row() {
                  // 进度条背景
                  Column()
                    .width(`${item.percentage}%`)
                    .height(8)
                    .backgroundColor('#007DFF')
                    .borderRadius(4)
                  
                  Blank()
                  
                  Text(`${item.count}次`)
                    .fontSize(12)
                    .fontColor('#666666')
                }
                .width('100%')
                .margin({ top: 5 })
              }
              .margin({ left: 10 })
              .layoutWeight(1)
              
              // Text(`${item.percentage}%`)
              //   .fontSize(14)
              //   .fontWeight(FontWeight.Medium)
              //   .fontColor('#007DFF')
            }
            .width('100%')
            .padding({ bottom: 15 })
          })
        }
      }
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ bottom: 20 })
      .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: 2 })

      // 时间段统计图表
      Column() {
        Text(this.selectedPeriod === 'week' ? '本周统计' : '本月统计')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .margin({ bottom: 15 })

        if (this.selectedPeriod === 'week') {
          this.buildWeeklyChart()
        } else {
          this.buildMonthlyChart()
        }
      }
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: 2 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')
    .padding(20)
  }

  // 构建周统计图表
  @Builder
  buildWeeklyChart() {
    Column({ space: 10 }) {
      ForEach(Array.from(this.weeklyStats.entries()), (entry: [string, number]) => {
        Row() {
          Text(entry[0])
            .fontSize(12)
            .fontColor('#666666')
            .width(40)

          // 柱状图
          Column()
            .width(`${( entry[1] / Math.max(...Array.from(this.weeklyStats.values()), 1)) * 100}%`)
            .height(20)
            .backgroundColor('#007DFF')
            .borderRadius(10)

          Blank()

          Text(`${ entry[1]}分钟`)
            .fontSize(12)
            .fontColor('#666666')
            .width(60)
        }
        .width('100%')
        .alignItems(VerticalAlign.Center)
      })
    }
  }

  // 构建月统计图表
  @Builder
  buildMonthlyChart() {

    Column({ space: 10 }) {
      ForEach(Array.from(this.monthlyStats.entries()), (entry: [string, number]) => {
        Row() {
          Text(entry[0])
            .fontSize(12)
            .fontColor('#666666')
            .width(50)

          // 柱状图
          Column()
            .width(`${(entry[1] / Math.max(...Array.from(this.monthlyStats.values()), 1)) * 100}%`)
            .height(20)
            .backgroundColor('#007DFF')
            .borderRadius(10)

          Blank()

          Text(`${entry[1]}分钟`)
            .fontSize(12)
            .fontColor('#666666')
            .width(60)
        }
        .width('100%')
        .alignItems(VerticalAlign.Center)
      })
    }
  }

  // 页面加载时读取数据（使用全局实例）
  async aboutToAppear() {
    // 如果全局实例不存在，创建新的实例
    if (!StatisticsPage.rdbStore) {
      const context = getContext();
      StatisticsPage.rdbStore = await relationalStore.getRdbStore(context, {
        name: 'checkIn.db',
        securityLevel: relationalStore.SecurityLevel.S1
      })
    }
    // 使用全局实例
    this.rdbStore = StatisticsPage.rdbStore
    this.loadCheckInList()
  }

  // 从数据库读取打卡记录（异步处理）
  async loadCheckInList() {
    if (this.isLoading) return
    
    this.isLoading = true
    try {
      let list: CheckIn[] = []

      // 首先尝试从真实数据库读取
      if (this.rdbStore) {
        console.info('StatisticsPage: 从数据库读取数据...')
        const sql = 'SELECT * FROM check_in ORDER BY checkInTime DESC'
        const resultSet = await this.rdbStore.querySql(sql)
        if (resultSet) {
          while (resultSet.goToNextRow()) {
            list.push({
              id: resultSet.getLong(resultSet.getColumnIndex('id')),
              sportType: resultSet.getString(resultSet.getColumnIndex('sportType')),
              duration: resultSet.getLong(resultSet.getColumnIndex('duration')),
              checkInTime: resultSet.getString(resultSet.getColumnIndex('checkInTime'))
            })
          }
          resultSet.close()
          console.info('StatisticsPage: 从数据库读取到', list.length, '条记录')
        }
      } else {
        console.warn('StatisticsPage: 数据库未初始化，从内存缓存读取')
      }

      // 如果数据库没有数据或未初始化，从内存缓存读取
      if (list.length === 0) {
        console.info('StatisticsPage: 从内存缓存读取数据...')
        list = MemoryCache.getAllCheckIns()
        console.info('StatisticsPage: 从内存缓存读取到', list.length, '条记录')
      }

      this.checkInList = list

      // 异步计算统计数据
      this.calculateWeeklyStats()
      this.calculateMonthlyStats()

    } catch (error) {
      console.error('StatisticsPage: 加载打卡记录失败:', error)
      // 出错时从内存缓存读取
      console.info('StatisticsPage: 出错，从内存缓存读取数据...')
      this.checkInList = MemoryCache.getAllCheckIns()
      this.calculateWeeklyStats()
      this.calculateMonthlyStats()
    } finally {
      this.isLoading = false
    }
  }

  // 计算本周统计
  calculateWeeklyStats() {
    const now = new Date()
    const startOfWeek = new Date(now.setDate(now.getDate() - now.getDay()))
    startOfWeek.setHours(0, 0, 0, 0)

    const weeklyData = new Map<string, number>()
    const days = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
    
    // 初始化一周的数据
    for (let i = 0; i < 7; i++) {
      weeklyData.set(days[i], 0)
    }

    this.checkInList.forEach(item => {
      const checkInDate = new Date(item.checkInTime)
      if (checkInDate >= startOfWeek) {
        const dayName = days[checkInDate.getDay()]
        weeklyData.set(dayName, (weeklyData.get(dayName) || 0) + item.duration)
      }
    })

    this.weeklyStats = weeklyData
  }

  // 计算本月统计
  calculateMonthlyStats() {
    const now = new Date()
    const startOfMonth = new Date(now.getFullYear(), now.getMonth(), 1)

    const monthlyData = new Map<string, number>()

    // 按周分组
    for (let i = 1; i <= 4; i++) {
      monthlyData.set(`第${i}周`, 0)
    }

    this.checkInList.forEach(item => {
      const checkInDate = new Date(item.checkInTime)
      if (checkInDate >= startOfMonth) {
        const weekOfMonth = Math.ceil(checkInDate.getDate() / 7)
        const weekKey = `第${Math.min(weekOfMonth, 4)}周`
        monthlyData.set(weekKey, (monthlyData.get(weekKey) || 0) + item.duration)
      }
    })

    this.monthlyStats = monthlyData
  }

  // 获取运动类型统计
  getSportTypeStats() {
    const stats = new Map<string, number>()

    this.checkInList.forEach(item => {
      stats.set(item.sportType, (stats.get(item.sportType) || 0) + 1)
    })

    const total = this.checkInList.length
    return Array.from(stats.entries()).map((entry) => {
      const sportType = entry[0]
      const count = entry[1]
      return {
        sportType: sportType,
        count: count,
        percentage: total > 0 ? Math.round((count / total) * 100) : 0
      } as SportTypeStat
    }).sort((a, b) => b.count - a.count)
  }

  // 获取运动类型对应的图标
  getSportIcon(sportType: string): string {
    const iconMap = new Map<string, string>([
      ['跑步', '🏃'],
      ['健身', '🏋️'],
      ['游泳', '🏊'],
      ['骑行', '🚴'],
      ['瑜伽', '🧘'],
      ['篮球', '🏀'],
      ['足球', '⚽'],
      ['网球', '🎾']
    ])
    return iconMap.get(sportType) || '🏃'
  }

  // 计算总时长
  getTotalDuration(): number {
    return this.checkInList.reduce((total, item) => total + item.duration, 0)
  }

  // 计算平均时长
  getAverageDuration(): string {
    if (this.checkInList.length === 0) return '0'
    const average = this.getTotalDuration() / this.checkInList.length
    return average.toFixed(1)
  }
}
