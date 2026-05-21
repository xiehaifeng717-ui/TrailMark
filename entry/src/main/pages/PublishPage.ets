import { router, promptAction } from '@kit.ArkUI';
import { geoLocationManager } from '@kit.LocationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { diaryDB } from '../utils/DiaryDB';

@Entry
@Component
struct PublishPage {
  @State title: string = '';
  @State content: string = '';
  @State selectedImage: string = '';
  @State locationText: string = '点击获取当前位置';
  @State isLocating: boolean = false;
  @StorageProp('isDarkMode') isDarkMode: boolean = false;
  @State isPublishing: boolean = false;

  aboutToAppear(): void {
  }

  onPageShow(): void {
    let picked = AppStorage.get<string>('pickedImage');
    if (picked) {
      this.selectedImage = picked;
      AppStorage.setOrCreate('pickedImage', '');
    }
  }

  selectImage(): void {
    router.pushUrl({ url: 'pages/ImagePickerPage' });
  }

  async getLocation() {
    this.isLocating = true;
    this.locationText = '正在定位...';
    let requestInfo: geoLocationManager.CurrentLocationRequest = {
      'priority': geoLocationManager.LocationRequestPriority.FIRST_FIX,
      'scenario': geoLocationManager.LocationRequestScenario.UNSET,
      'maxAccuracy': 0
    };
    try {
      let location = await geoLocationManager.getCurrentLocation(requestInfo);
      this.locationText = `经度:${location.longitude.toFixed(2)}, 纬度:${location.latitude.toFixed(2)}`;
    } catch (err) {
      let error = err as BusinessError;
      this.locationText = '定位失败，请检查权限';
      console.error('获取定位失败: ' + JSON.stringify(error));
    } finally {
      this.isLocating = false;
    }
  }

  build() {
    Column() {
      // 第一行：返回 + 发布
      Row() {
        Text('< 返回').fontSize(18).fontColor('#007DFF').onClick(() => { router.back(); })
        Blank()
        Button() {
          Text(this.isPublishing ? '发布中...' : '发布').fontSize(14).fontColor(Color.White)
        }
          .fontSize(15).fontColor(Color.White)
          .backgroundColor('#007DFF').borderRadius(20).height(38)
          .padding({ left: 20, right: 20 })
          .onClick(async () => {
            if (this.title === '') {
              promptAction.showToast({ message: '请填写标题', duration: 1500 });
              return;
            }
            this.isPublishing = true;
            await new Promise<void>(r => setTimeout(r, 1000));
            await diaryDB.insertDiary({
              title: this.title, content: this.content,
              imageUri: this.selectedImage || 'view' + (Math.floor(Math.random() * 130) + 1),
              location: this.locationText,
              date: new Date().toLocaleDateString(),
              publishNickname: '23207317', publishTime: Date.now()
            });
            AppStorage.setOrCreate('newPostPublished', true);
            promptAction.showToast({ message: '发布成功', duration: 1500 });
            this.isPublishing = false;
            setTimeout(() => { router.back(); }, 500);
          })
          .enabled(!this.isPublishing)
      }.width('100%').padding({ left: 16, right: 16, top: 10 })

      // 第二行：用户名居中
      Row() {
        Blank()
        Text('23207317').fontSize(20).fontWeight(FontWeight.Bold)
        Blank()
      }.width('100%').padding({ bottom: 8 })

      Scroll() {
        Column() {
          Stack() {
            if (this.selectedImage) {
              if (this.selectedImage.indexOf('view') === 0 || this.selectedImage === 'background' || this.selectedImage === 'foreground' || this.selectedImage === 'startIcon') {
                Image($r('app.media.' + this.selectedImage)).width('100%').height(250).objectFit(ImageFit.Cover).borderRadius(12)
              } else {
                Image(this.selectedImage).width('100%').height(250).objectFit(ImageFit.Cover).borderRadius(12)
              }
            } else {
              Column() {
                Text('+').fontSize(40).fontColor('#999')
                Text('点击选择图片').margin({ top: 10 }).fontColor('#999')
              }
              .justifyContent(FlexAlign.Center).width('100%').height(250)
              .backgroundColor(this.isDarkMode ? '#3A3A3A' : '#F0F0F0').borderRadius(12)
            }
          }
          .width('100%').onClick(() => this.selectImage())

          TextInput({ placeholder: '给这处风景起个名字...' })
            .fontSize(18).placeholderColor('#999').backgroundColor(Color.Transparent)
            .margin({ top: 20 }).onChange((v) => { this.title = v; })

          Divider().color('#D0D0D0').margin({ top: 8, bottom: 8 })

          TextArea({ placeholder: '这一刻的心情是...' })
            .fontSize(16).placeholderColor('#999').backgroundColor(Color.Transparent)
            .height(150).onChange((v) => { this.content = v; })

          Divider().color('#D0D0D0').margin({ top: 8, bottom: 8 })

          Row() {
            Text('📍 ' + this.locationText).fontSize(14)
              .fontColor(this.isLocating ? '#007DFF' : '#666')
          }
          .width('100%').padding(15).margin({ top: 20 })
          .backgroundColor(this.isDarkMode ? '#2A2A2A' : '#F9F9F9').borderRadius(8)
          .onClick(() => this.getLocation())

          Blank().height(200)
        }.padding(20)
      }.layoutWeight(1)
    }.width('100%').height('100%')
  }
}
