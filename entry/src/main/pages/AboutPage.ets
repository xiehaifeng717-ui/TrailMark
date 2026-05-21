import { router } from '@kit.ArkUI';

@Entry
@Component
struct AboutPage {
  @StorageProp('isDarkMode') isDarkMode: boolean = false;

  build() {
    Column() {
      // 顶栏
      Row() {
        Text('< 返回').fontSize(18).fontColor('#007DFF').onClick(() => { router.back(); })
        Blank()
      }.width('100%').padding({ left: 16, right: 16, top: 10 })
      .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      Row() {
        Blank()
        Text('关于').fontSize(20).fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
        Blank()
      }.width('100%').padding({ bottom: 12 })
      .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      // 内容
      Column() {
        Blank().layoutWeight(1)

        Circle().width(64).height(64).fill(Color.Orange)

        Text('TrailMark').fontSize(26).fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A').margin({ top: 16 })

        Text('v1.0.0').fontSize(14).fontColor('#888').margin({ top: 4 })

        Text('记录你的每一段旅途').fontSize(15)
          .fontColor(this.isDarkMode ? '#BBB' : '#555').margin({ top: 16 })

        Divider().color(this.isDarkMode ? '#333' : '#EEE').width('80%').margin({ top: 24 })

        Column() {
          Row() {
            Text('开发者').fontSize(14).fontColor(this.isDarkMode ? '#AAA' : '#888')
            Blank()
            Text('23207317-谢海峰').fontSize(14)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
          }.width('80%').margin({ top: 16 })

          Row() {
            Text('图片来源').fontSize(14).fontColor(this.isDarkMode ? '#AAA' : '#888')
            Blank()
            Text('Unsplash / LoremFlickr').fontSize(14)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
          }.width('80%').margin({ top: 10 })
        }.width('100%').alignItems(HorizontalAlign.Center)

        Blank().layoutWeight(2)
      }.width('100%').layoutWeight(1)
      .backgroundColor(this.isDarkMode ? '#121212' : '#FAFAFA')
    }.width('100%').height('100%').backgroundColor(this.isDarkMode ? '#121212' : Color.White)
  }
}
