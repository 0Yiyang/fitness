import { CheckIn } from '../model/UserProfile'
import { relationalStore } from '@kit.ArkData'
import { router } from '@kit.ArkUI'
import { MemoryCache } from '../utils/MemoryCache'

// CheckInListPage.ets
@Entry
@Component
struct CheckInListPage {
  @State checkInList: CheckIn[] = []
  @State isLoading: boolean = false
  private static rdbStore: relationalStore.RdbStore | null = null // 全局复用
  private rdbStore: relationalStore.RdbStore | null = null
  // 内存缓存通过MemoryCache类管理
  private pageSize: number = 20 // 分页大小

  build() {
    Column() {
      // 页面标题和添加按钮
      Row() {
        Text('我的打卡记录')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
        
        Blank()
        
        Button('添加')
          .onClick(() => {
            router.pushUrl({ url: 'pages/CheckInAddPage' })
          })
          .backgroundColor('#007DFF')
          .fontColor(Color.White)
          .borderRadius(20)
          .padding({ left: 15, right: 15 })
      }
      .width('100%')
      .margin({ bottom: 20 })

      // 统计信息
      if (this.checkInList.length > 0) {
        Row() {
          Column() {
            Text(`${this.checkInList.length}`)
              .fontSize(20)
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
              .fontSize(20)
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
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#007DFF')
            Text('平均时长')
              .fontSize(12)
              .fontColor('#666666')
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .margin({ bottom: 20 })
        .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: 2 })
      }

      // List组件展示打卡记录
      if (this.checkInList.length === 0) {
        Column() {
          Text('📝')
            .fontSize(48)
            .margin({ bottom: 10 })
          Text('暂无打卡记录')
            .fontSize(16)
            .fontColor('#666666')
          Text('点击右上角添加按钮开始打卡')
            .fontSize(14)
            .fontColor('#999999')
            .margin({ top: 5 })
        }
        .width('100%')
        .height('60%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else {
        List({ space: 15 }) {
          ForEach(this.checkInList, (item: CheckIn) => {
            ListItem() {
              Row() {
                // 运动类型图标
                Column() {
                  Text(this.getSportIcon(item.sportType))
                    .fontSize(24)
                }
                .width(40)
                .height(40)
                .backgroundColor('#E3F2FD')
                .borderRadius(20)
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
                
                // 运动信息
                Column({ space: 5 }) {
                  Text(item.sportType)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .fontColor('#333333')
                  
                  Text(`时长：${item.duration}分钟`)
                    .fontSize(14)
                    .fontColor('#666666')
                  
                  Text(item.checkInTime)
                    .fontSize(12)
                    .fontColor('#999999')
                }
                .margin({ left: 15 })
                .layoutWeight(1)
                
                // 时长显示
                Column() {
                  Text(`${item.duration}`)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#007DFF')
                  Text('分钟')
                    .fontSize(12)
                    .fontColor('#666666')
                }
                .alignItems(HorizontalAlign.Center)
              }
              .padding(15)
              .backgroundColor('#FFFFFF')
              .borderRadius(12)
              .shadow({ radius: 2, color: '#0D000000', offsetX: 0, offsetY: 1 })
            }
          })
        }
      }

      // 返回按钮
      Button('返回')
        .onClick(() => {
          router.back()
        })
        .width('100%')
        .height(50)
        .backgroundColor('#F0F0F0')
        .fontColor('#666666')
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .borderRadius(25)
        .margin({ top: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')
  }

  // 页面加载时读取数据库数据（使用全局实例）
  async aboutToAppear() {
    // 如果全局实例不存在，创建新的实例
    if (!CheckInListPage.rdbStore) {
      const context = getContext();
      CheckInListPage.rdbStore = await relationalStore.getRdbStore(context, {
        name: 'checkIn.db',
        securityLevel: relationalStore.SecurityLevel.S1
      })
    }
    // 使用全局实例
    this.rdbStore = CheckInListPage.rdbStore
    this.loadCheckInList()
  }

  // 从数据库读取打卡记录（分页查询）
  async loadCheckInList() {
    if (this.isLoading) return
    
    this.isLoading = true
    try {
      let list: CheckIn[] = []

      // 首先尝试从真实数据库读取
      if (this.rdbStore) {
        console.info('CheckInListPage: 从数据库读取数据...')
        const sql = `SELECT * FROM check_in ORDER BY checkInTime DESC LIMIT ${this.pageSize}`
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
          console.info('CheckInListPage: 从数据库读取到', list.length, '条记录')
        }
      } else {
        console.warn('CheckInListPage: 数据库未初始化，从内存缓存读取')
      }

      // 如果数据库没有数据或未初始化，从内存缓存读取
      if (list.length === 0) {
        console.info('CheckInListPage: 从内存缓存读取数据...')
        list = MemoryCache.getCheckIns(this.pageSize)
        console.info('CheckInListPage: 从内存缓存读取到', list.length, '条记录')
      }

      this.checkInList = list

    } catch (error) {
      console.error('CheckInListPage: 加载打卡记录失败:', error)
      // 出错时从内存缓存读取
      console.info('CheckInListPage: 出错，从内存缓存读取数据...')
      this.checkInList = MemoryCache.getCheckIns(this.pageSize)
    } finally {
      this.isLoading = false
    }
  }

  // 刷新数据（优先显示内存缓存）
  async refreshData() {
    // 首先从内存缓存显示数据（快速响应）
    const cachedData = MemoryCache.getCheckIns(this.pageSize)
    if (cachedData.length > 0) {
      this.checkInList = cachedData
      console.info('CheckInListPage: 显示内存缓存数据，记录数:', cachedData.length)
    }
    
    // 异步加载最新数据（从数据库）
    this.loadCheckInList()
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
