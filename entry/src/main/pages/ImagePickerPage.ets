import { router } from '@kit.ArkUI';
import { diaryDB } from '../utils/DiaryDB';

@Entry
@Component
struct ImagePickerPage {
  @State availableImages: string[] = [];

  aboutToAppear(): void {
    this.loadAvailable();
  }

  async loadAvailable(): Promise<void> {
    // 收集已发布的图片URI
    let used: string[] = [];
    let records = await diaryDB.getNextRecords([], 999);
    for (let i = 0; i < records.length; i++) {
      let uri: string = records[i].imageUri;
      used.push(uri);
    }
    // 只展示未发布的
    let imgs: string[] = [];
    for (let i = 1; i <= 130; i++) {
      let name = 'view' + i;
      if (used.indexOf(name) < 0) { imgs.push(name); }
    }
    if (used.indexOf('background') < 0) { imgs.push('background'); }
    if (used.indexOf('foreground') < 0) { imgs.push('foreground'); }
    if (used.indexOf('startIcon') < 0) { imgs.push('startIcon'); }
    this.availableImages = imgs;
  }

  selectImage(img: string): void {
    AppStorage.setOrCreate('pickedImage', img);
    router.back();
  }

  build() {
    Column() {
      Row() {
        Text('< 返回').fontSize(18).fontColor('#007DFF').onClick(() => { router.back(); })
        Blank()
        Text('选择图片').fontSize(18).fontWeight(FontWeight.Bold)
        Blank()
      }.width('100%').padding(16)

      WaterFlow() {
        ForEach(this.availableImages, (img: string) => {
          FlowItem() {
            Image($r('app.media.' + img)).width('100%').aspectRatio(1).objectFit(ImageFit.Cover).borderRadius(8)
          }.width('100%').aspectRatio(1)
          .onClick(() => { this.selectImage(img); })
        }, (img: string) => img)
      }
      .columnsTemplate('1fr 1fr 1fr 1fr').rowsGap(6).columnsGap(6)
      .width('100%').layoutWeight(1).padding({ left: 12, right: 12 })
    }.width('100%').height('100%')
  }
}
