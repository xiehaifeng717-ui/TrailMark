import { router } from '@kit.ArkUI';
import { diaryDB } from '../utils/DiaryDB';

@Entry
@Component
struct EditPage {
  @State postId: number = 0;
  @State title: string = '';
  @State content: string = '';
  @State location: string = '';
  @State publishNickname: string = '';

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, Object>;
    this.postId = params['id'] as number || 0;
    this.title = params['title'] as string || '';
    this.content = params['content'] as string || '';
    this.location = params['location'] as string || '';
    this.publishNickname = params['publishNickname'] as string || '';
  }

  async saveChanges(): Promise<void> {
    await diaryDB.updateDiary(this.postId, {
      title: this.title,
      content: this.content,
      imageUri: 'mock',
      location: this.location,
      date: new Date().toLocaleDateString(),
      publishNickname: this.publishNickname,
      publishTime: Date.now()
    });
    router.back();
  }

  build() {
    Column() {
      Row() {
        Text('取消').fontSize(16).fontColor('#007DFF')
          .onClick(() => { router.back(); })
        Blank()
        Text('编辑帖子').fontSize(18).fontWeight(FontWeight.Bold)
        Blank()
        Text('保存').fontSize(16).fontColor('#007DFF').fontWeight(FontWeight.Bold)
          .onClick(() => { this.saveChanges(); })
      }.width('100%').padding(16)

      Scroll() {
        Column() {
          TextInput({ placeholder: '标题', text: this.title })
            .fontSize(18).backgroundColor(Color.Transparent)
            .margin({ top: 20 }).onChange((v) => { this.title = v; })

          Divider().color('#EEE').margin({ top: 10, bottom: 10 })

          TextArea({ placeholder: '内容', text: this.content })
            .fontSize(16).backgroundColor(Color.Transparent).height(200)
            .onChange((v) => { this.content = v; })

          Row() {
            Text('📍 ' + this.location).fontSize(14).fontColor('#0095F6')
          }
          .width('100%').padding(15).margin({ top: 20 })
          .backgroundColor('#F9F9F9').borderRadius(8)
        }.padding(20)
      }.layoutWeight(1)
    }.width('100%').height('100%').backgroundColor(Color.White)
  }
}
