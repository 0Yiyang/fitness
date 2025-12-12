import { relationalStore } from '@kit.ArkData'
import { promptAction, router } from '@kit.ArkUI'
import { MemoryCache } from '../utils/MemoryCache'

// 打卡添加页（组件 + 数据写入）
@Entry
@Component
struct CheckInAddPage {
  // 状态管理：绑定输入内容
  @State sportType: string = ''
  @State duration: string = ''
  // 鸿蒙关系型数据库实例（全局复用）
  private static rdbStore: relationalStore.RdbStore | null = null
  private rdbStore: relationalStore.RdbStore | null = null

  // 内存缓存通过MemoryCache类管理

  build() {
    Column({ space: 20 }) {
      Text('添加打卡')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      // 运动类型选择
      Select([
        { value: '跑步' },
        { value: '健身' },
        { value: '游泳' },
        { value: '骑行' },
        { value: '瑜伽' },
        { value: '篮球' },
        { value: '足球' },
        { value: '网球' }
      ])
        .value(this.sportType)
        .onSelect((index:number,val: string) => this.sportType = val)
        .margin({ bottom: 20 })


      // 运动时长输入
      TextInput({
        placeholder: '请输入运动时长（分钟）'
      })
        .type(InputType.Number)
        .onChange((val: string) => this.duration = val)
        .margin({ bottom: 30 })

      // 提交按钮
      Button('提交打卡')
        .onClick(() => this.saveCheckIn())
        .width('100%')
        .height(50)
        .backgroundColor('#007DFF')
        .fontColor(Color.White)
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .borderRadius(25)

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
        .margin({ top: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')
  }

  // 初始化数据库（全局复用）
  async aboutToAppear() {
    console.info('CheckInAddPage: 开始初始化数据库...')
    // 如果全局实例不存在，创建新的实例
    if (!CheckInAddPage.rdbStore) {
      console.info('CheckInAddPage: 创建新的数据库实例')
      const context = getContext();
      console.info('CheckInAddPage: 获取上下文成功')
      CheckInAddPage.rdbStore = await relationalStore.getRdbStore(context, {
        name: 'checkIn.db', // 数据库名
        securityLevel: relationalStore.SecurityLevel.S1 // 安全级别
      })
      console.info('CheckInAddPage: 数据库实例创建成功')
      // 创建打卡表
      await CheckInAddPage.rdbStore!.executeSql(`
        CREATE TABLE IF NOT EXISTS check_in (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          sportType TEXT,
          duration INTEGER,
          checkInTime TEXT
        )
      `)
      console.info('CheckInAddPage: 数据库表创建成功')
    } else {
      console.info('CheckInAddPage: 使用现有的数据库实例')
    }
    // 使用全局实例
    this.rdbStore = CheckInAddPage.rdbStore
    console.info('CheckInAddPage: 数据库初始化完成')
  }

  // 保存打卡数据到数据库
  async saveCheckIn() {
    console.info('CheckInAddPage: 开始保存打卡数据...')
    console.info('CheckInAddPage: 运动类型:', this.sportType)
    console.info('CheckInAddPage: 运动时长:', this.duration)

    if (!this.sportType || !this.duration) {
      console.warn('CheckInAddPage: 请填写完整信息')
      promptAction.showToast({ message: '请填写完整信息' })
      return
    }
    
    const durationNum = Number(this.duration)
    if (isNaN(durationNum) || durationNum <= 0) {
      console.warn('CheckInAddPage: 请输入有效的运动时长')
      promptAction.showToast({ message: '请输入有效的运动时长' })
      return
    }

    // 构造数据
    const checkInData: relationalStore.ValuesBucket = {
      sportType: this.sportType,
      duration: durationNum,
      checkInTime: new Date().toLocaleString()
    }

    console.info('CheckInAddPage: 打卡数据:', checkInData)
    console.info('CheckInAddPage: 数据库实例:', this.rdbStore ? '已初始化' : '未初始化')

    try {
      // 插入数据
      console.info('CheckInAddPage: 开始插入数据到数据库...')

      // 首先尝试使用真实数据库
      if (this.rdbStore) {
        const insertResult = await this.rdbStore.insert('check_in', checkInData)
        console.info('CheckInAddPage: 数据插入到数据库成功，ID:', insertResult)
      } else {
        console.warn('CheckInAddPage: 数据库未初始化，使用内存缓存')
      }

      // 同时保存到内存缓存（用于预览器环境）
      const memoryCheckIn = MemoryCache.addCheckIn({
        sportType: this.sportType,
        duration: durationNum,
        checkInTime: new Date().toLocaleString()
      })

      promptAction.showToast({ message: '打卡成功' })
      // 跳转至列表页
      router.pushUrl({ url: 'pages/CheckInListPage' })
    } catch (error) {
      console.error('CheckInAddPage: 保存打卡数据失败:', error)
      promptAction.showToast({ message: '打卡失败，请重试' })
    }
  }
}
