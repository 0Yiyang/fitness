import { HomePage } from './HomePage'
import { ProfilePage } from './ProfilePage'

@Entry
@Component
struct MainPage {
  @State currentTab: number = 0

  build() {
    Column() {
      // 内容区域
      Column() {
        if (this.currentTab === 0) {
          HomePage()
        } else if (this.currentTab === 1) {
          Column() {
            Text('训练计划')
              .fontSize(24)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
            Text('详细训练计划开发中...')
              .fontSize(16)
              .fontColor('#666666')
              .margin({ top: 10 })
          }
          .width('100%')
          .height('100%')
          .backgroundColor('#F8F9FA')
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        } else if (this.currentTab === 2) {
          Column() {
            Text('计划分享')
              .fontSize(24)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
            Text('分享功能开发中...')
              .fontSize(16)
              .fontColor('#666666')
              .margin({ top: 10 })
          }
          .width('100%')
          .height('100%')
          .backgroundColor('#F8F9FA')
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        } else {
          ProfilePage()
        }
      }
      .layoutWeight(1) // 关键：让内容区域占据剩余空间

      // 底部导航栏
      Column() {
        Row() {
          Button('首页')
            .onClick(() => { this.currentTab = 0 })
            .backgroundColor(this.currentTab === 0 ? '#007DFF' : '#F0F0F0')
            .fontColor(this.currentTab === 0 ? Color.White : '#666666')
            .borderRadius(20)
            .width('22%')
            .height(45)
          Button('计划')
            .onClick(() => { this.currentTab = 1 })
            .backgroundColor(this.currentTab === 1 ? '#007DFF' : '#F0F0F0')
            .fontColor(this.currentTab === 1 ? Color.White : '#666666')
            .borderRadius(20)
            .width('22%')
            .height(45)
          Button('分享')
            .onClick(() => { this.currentTab = 2 })
            .backgroundColor(this.currentTab === 2 ? '#007DFF' : '#F0F0F0')
            .fontColor(this.currentTab === 2 ? Color.White : '#666666')
            .borderRadius(20)
            .width('22%')
            .height(45)
          Button('我的')
            .onClick(() => { this.currentTab = 3 })
            .backgroundColor(this.currentTab === 3 ? '#007DFF' : '#F0F0F0')
            .fontColor(this.currentTab === 3 ? Color.White : '#666666')
            .borderRadius(20)
            .width('22%')
            .height(45)
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceAround)
        .padding(10)
      }
      .width('100%')
      .backgroundColor('#FFFFFF')
      .border({ width: { top: 1 }, color: '#E0E0E0' })
      // 为全面屏设备底部手势区域预留空间
      .padding({ bottom: '10vp' })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.White)
  }
}