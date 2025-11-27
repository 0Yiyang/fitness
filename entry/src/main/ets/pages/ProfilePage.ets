import { StorageUtil } from '../utils/StorageUtil'

@Component
export struct ProfilePage {
  @StorageLink('userName') userName: string = '用户'
  @StorageLink('userHeight') userHeight: string = '170'
  @StorageLink('userWeight') userWeight: string = '65'
  @StorageLink('userAge') userAge: string = '25'

  @State editMode: boolean = false
  @State tempName: string = ''
  @State tempHeight: string = ''
  @State tempWeight: string = ''
  @State tempAge: string = ''

  aboutToAppear() {
    this.tempName = this.userName
    this.tempHeight = this.userHeight
    this.tempWeight = this.userWeight
    this.tempAge = this.userAge
  }

  build() {
    Column() {
      Row() {
        Text('个人资料')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')

        Blank()

        if (this.editMode) {
          Button('保存')
            .fontSize(16)
            .backgroundColor('#007DFF')
            .fontColor(Color.White)
            .onClick(() => {
              this.saveData()
            })
        } else {
          Button('编辑')
            .fontSize(16)
            .backgroundColor('#F0F0F0')
            .fontColor('#333333')
            .onClick(() => {
              this.editMode = true
            })
        }
      }
      .width('90%')
      .margin({ top: 30, bottom: 30 })

      // 姓名
      Column() {
        Text('姓名')
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .textAlign(TextAlign.Start)
          .margin({ bottom: 5 })

        if (this.editMode) {
          TextInput({ text: this.tempName })
            .width('100%')
            .height(45)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
            .fontColor('#333333')
            .onChange((value: string) => {
              this.tempName = value
            })
        } else {
          Text(this.userName)
            .fontSize(16)
            .fontColor('#333333')
            .width('100%')
            .height(45)
            .textAlign(TextAlign.Start)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
        }
      }
      .width('90%')
      .margin({ bottom: 15 })

      // 身高
      Column() {
        Text('身高 (cm)')
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .textAlign(TextAlign.Start)
          .margin({ bottom: 5 })

        if (this.editMode) {
          TextInput({ text: this.tempHeight })
            .width('100%')
            .height(45)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
            .fontColor('#333333')
            .onChange((value: string) => {
              this.tempHeight = value
            })
        } else {
          Text(this.userHeight)
            .fontSize(16)
            .fontColor('#333333')
            .width('100%')
            .height(45)
            .textAlign(TextAlign.Start)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
        }
      }
      .width('90%')
      .margin({ bottom: 15 })

      // 体重
      Column() {
        Text('体重 (kg)')
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .textAlign(TextAlign.Start)
          .margin({ bottom: 5 })

        if (this.editMode) {
          TextInput({ text: this.tempWeight })
            .width('100%')
            .height(45)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
            .fontColor('#333333')
            .onChange((value: string) => {
              this.tempWeight = value
            })
        } else {
          Text(this.userWeight)
            .fontSize(16)
            .fontColor('#333333')
            .width('100%')
            .height(45)
            .textAlign(TextAlign.Start)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
        }
      }
      .width('90%')
      .margin({ bottom: 15 })

      // 年龄
      Column() {
        Text('年龄')
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .textAlign(TextAlign.Start)
          .margin({ bottom: 5 })

        if (this.editMode) {
          TextInput({ text: this.tempAge })
            .width('100%')
            .height(45)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
            .fontColor('#333333')
            .onChange((value: string) => {
              this.tempAge = value
            })
        } else {
          Text(this.userAge)
            .fontSize(16)
            .fontColor('#333333')
            .width('100%')
            .height(45)
            .textAlign(TextAlign.Start)
            .backgroundColor('#F5F5F5')
            .borderRadius(8)
            .padding(10)
        }
      }
      .width('90%')
      .margin({ bottom: 20 })

      if (this.editMode) {
        Button('取消')
          .width('90%')
          .height(45)
          .fontSize(16)
          .backgroundColor('#F0F0F0')
          .fontColor('#333333')
          .onClick(() => {
            this.cancelEdit()
          })
      }

      Blank()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')
    .justifyContent(FlexAlign.Start) // 确保内容从顶部开始
  }

  saveData() {
    // 直接更新AppStorage，数据会在应用本次运行期间保持
    this.userName = this.tempName
    this.userHeight = this.tempHeight
    this.userWeight = this.tempWeight
    this.userAge = this.tempAge
    this.editMode = false

    console.info('用户数据已更新');
  }

  cancelEdit() {
    this.tempName = this.userName
    this.tempHeight = this.userHeight
    this.tempWeight = this.userWeight
    this.tempAge = this.userAge
    this.editMode = false
  }
}