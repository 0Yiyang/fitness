@Component
export struct HomePage {
  @StorageLink('userName') userName: string = '用户'
  @StorageLink('userHeight') userHeight: string = '170'
  @StorageLink('userWeight') userWeight: string = '65'

  // 添加一个状态来跟踪BMI
  @State currentBMI: string = '0'

  // 计算BMI的方法
  calculateBMI() {
    const height = parseFloat(this.userHeight)
    const weight = parseFloat(this.userWeight)

    if (height > 0 && weight > 0) {
      const heightInMeters = height / 100
      const bmiValue = weight / (heightInMeters * heightInMeters)
      this.currentBMI = bmiValue.toFixed(1)
    } else {
      this.currentBMI = '0'
    }
  }

  // 当组件即将出现时计算BMI
  aboutToAppear() {
    this.calculateBMI()
  }

  // 监听数据变化
  aboutToUpdate() {
    this.calculateBMI()
  }

  build() {
    Column() {
      // 顶部欢迎区域
      Row() {
        Column() {
          Text('欢迎回来!')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')  // 硬编码 text_primary
          Text(this.userName)
            .fontSize(16)
            .fontColor('#666666')  // 硬编码 text_secondary
        }
        .alignItems(HorizontalAlign.Start)

        Blank()

        // 用户头像占位
        Column() {
          Text('👤')
            .fontSize(24)
        }
        .width(50)
        .height(50)
        .backgroundColor('#E3F2FD')
        .borderRadius(25)
        .justifyContent(FlexAlign.Center)
      }
      .padding({ left: 20, right: 20, top: 10, bottom: 20 })
      .width('100%')

      // 身体数据卡片
      Column() {
        Text('身体数据')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')  // 硬编码 text_primary
          .margin({ bottom: 20 })

        Row() {
          Column() {
            Text(this.userHeight + ' cm')
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .fontColor('#007DFF')  // 硬编码 primary_color
            Text('身高')
              .fontSize(12)
              .fontColor('#666666')  // 硬编码 text_secondary
              .margin({ top: 5 })
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)

          Column() {
            Text(this.userWeight + ' kg')
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .fontColor('#007DFF')  // 硬编码 primary_color
            Text('体重')
              .fontSize(12)
              .fontColor('#666666')  // 硬编码 text_secondary
              .margin({ top: 5 })
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)

          Column() {
            Text(this.currentBMI)  // 使用currentBMI
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .fontColor('#007DFF')  // 硬编码 primary_color
            Text('BMI')
              .fontSize(12)
              .fontColor('#666666')  // 硬编码 text_secondary
              .margin({ top: 5 })
          }
          .alignItems(HorizontalAlign.Center)
          .layoutWeight(1)
        }
        .width('100%')
      }
      .padding(20)
      .backgroundColor('#FFFFFF')  // 硬编码 card_background
      .borderRadius(16)
      .margin({ left: 20, right: 20, bottom: 20 })
      .shadow({ radius: 8, color: '#1A000000', offsetX: 0, offsetY: 2 })

      // 今日训练计划
      Column() {
        Row() {
          Text('今日训练计划')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')  // 硬编码 text_primary

          Blank()

          Text('调整 >')
            .fontSize(14)
            .fontColor('#007DFF')  // 硬编码 primary_color
        }
        .width('100%')
        .margin({ bottom: 15 })

        Column() {
          Row() {
            Text('🏋️')
              .fontSize(16)
            Text('胸部训练')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .fontColor('#333333')  // 硬编码 text_primary
              .margin({ left: 10 })
            Blank()
            Text('3个动作')
              .fontSize(14)
              .fontColor('#666666')  // 硬编码 text_secondary
          }
          .width('100%')
          .padding({ top: 10, bottom: 10 })

          Row() {
            Text('🕒')
              .fontSize(16)
            Text('预计45分钟')
              .fontSize(14)
              .fontColor('#666666')  // 硬编码 text_secondary
              .margin({ left: 10 })
          }
          .width('100%')
          .padding({ bottom: 10 })
        }
        .width('100%')
      }
      .padding(20)
      .backgroundColor('#FFFFFF')  // 硬编码 card_background
      .borderRadius(16)
      .margin({ left: 20, right: 20, bottom: 20 })
      .shadow({ radius: 8, color: '#1A000000', offsetX: 0, offsetY: 2 })

      // 快速开始按钮
      Button('开始今日训练', { type: ButtonType.Capsule })
        .width('80%')
        .height(50)
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .backgroundColor('#007DFF')  // 硬编码 primary_color
        .fontColor(Color.White)
        .margin({ top: 10 })

      Blank()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')  // 硬编码 background_color
    .onAppear(() => {
      // 当页面显示时重新计算BMI
      this.calculateBMI()
    })
  }
}