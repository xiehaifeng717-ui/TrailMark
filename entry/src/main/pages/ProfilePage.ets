import { router } from '@kit.ArkUI';
import { diaryDB, DiaryRecord, getAvatar } from '../utils/DiaryDB';

interface ProfilePost {
  id: number; title: string; content: string; location: string;
  likeCount: number; publishNickname: string; publishTime: number; date: string;
  imageUri: string;
}

@CustomDialog
struct EditDeleteDialog {
  controller?: CustomDialogController; post?: ProfilePost;
  onEdit?: () => void; onDelete?: () => void;
  build() {
    Column() {
      Text('编辑帖子').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); this.onEdit?.(); })
      Divider().color('#EEE').width('100%')
      Text('删除帖子').fontSize(16).fontColor('#FF3B30')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); this.onDelete?.(); })
      Divider().color('#EEE').width('100%')
      Text('取消').fontSize(16).fontColor('#888')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); })
    }.width('70%').backgroundColor(Color.White).borderRadius(14)
  }
}

@CustomDialog
struct SettingsDialog {
  controller?: CustomDialogController;
  build() {
    Column() {
      Text('切换账号').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); })
      Text('使用数据').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); })
      Text('夜间模式').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => {
          let c = AppStorage.get<boolean>('isDarkMode') || false;
          AppStorage.setOrCreate('isDarkMode', !c);
          this.controller?.close();
        })
      Text('关于').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.controller?.close(); router.pushUrl({ url: 'pages/AboutPage' }); })
      Divider().color('#EEE').width('100%').margin({ top: 8, bottom: 4 })
      Text('关闭').fontSize(16).fontColor('#FF3B30')
        .width('100%').textAlign(TextAlign.Center).padding(14)
        .onClick(() => { this.controller?.close(); })
    }.width('80%').backgroundColor(Color.White).borderRadius(14).padding({ top: 4, bottom: 4 })
  }
}

@Entry
@Component
struct ProfilePage {
  @State nickname: string = '23207317';
  @State postCount: number = 15;
  @State followerCount: number = 186;
  @State followingCount: number = 93;
  @State myPosts: ProfilePost[] = [];
  @StorageProp('isDarkMode') isDarkMode: boolean = false;

  private settingsController: CustomDialogController = new CustomDialogController({
    builder: SettingsDialog(), autoCancel: true, customStyle: true
  });

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, Object>;
    this.nickname = params['nickname'] as string || '23207317';
    this.loadMyPosts();
  }

  onPageShow(): void {
    this.loadMyPosts();
  }

  async loadMyPosts(): Promise<void> {
    let records = await diaryDB.getRecordsByNickname(this.nickname, 50);
    this.myPosts = [];
    for (let i = 0; i < records.length; i++) {
      let r = records[i];
      this.myPosts.push({
        id: r.id, title: r.title, content: r.content, location: r.location,
        likeCount: r.id > 130 ? 0 : ((r.id * 31 + 7) % 888) + 12,
        publishNickname: r.publishNickname, publishTime: r.publishTime, date: r.date,
        imageUri: r.imageUri
      });
    }
    this.postCount = this.myPosts.length;
  }

  showPostMenu(post: ProfilePost): void {
    let d = new CustomDialogController({
      builder: EditDeleteDialog({
        post: post,
        onEdit: () => { this.editPost(post); },
        onDelete: () => { this.deletePost(post); }
      }), autoCancel: true, customStyle: true
    });
    d.open();
  }

  editPost(post: ProfilePost): void {
    router.pushUrl({ url: 'pages/EditPage', params: {
      'id': post.id, 'title': post.title, 'content': post.content,
      'location': post.location, 'publishNickname': post.publishNickname
    }});
  }

  async deletePost(post: ProfilePost): Promise<void> {
    await diaryDB.deleteDiary(post.id);
    let updated: ProfilePost[] = [];
    for (let i = 0; i < this.myPosts.length; i++) {
      if (this.myPosts[i].id !== post.id) { updated.push(this.myPosts[i]); }
    }
    this.myPosts = updated;
    this.postCount = this.myPosts.length;
  }

  build() {
    Column() {
      // 第一行：返回 + （仅自己的主页显示设置按钮）
      Row() {
        Text('< 返回').fontSize(18).fontColor('#007DFF').onClick(() => { router.back(); })
        Blank()
        if (this.nickname === '23207317') {
          Text('···').fontSize(22).fontWeight(FontWeight.Bold)
            .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
            .onClick(() => { this.settingsController.open(); })
        }
      }.width('100%').padding({ left: 16, right: 16, top: 10 })
      .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      // 第二行：用户名居中
      Row() {
        Blank()
        Text(this.nickname + ' 的个人空间').fontSize(20).fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
        Blank()
      }.width('100%').padding({ bottom: 12 })
      .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      Row() {
        Image(getAvatar(this.nickname)).width(78).height(78)
          .borderRadius(39).objectFit(ImageFit.Cover)

        Row() {
          Column() {
            Text(this.postCount.toString()).fontSize(18).fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
            Text('帖子').fontSize(12).fontColor(this.isDarkMode ? '#999' : '#888')
          }.layoutWeight(1).alignItems(HorizontalAlign.Center)
          Column() {
            Text(this.followerCount.toString()).fontSize(18).fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
            Text('粉丝').fontSize(12).fontColor(this.isDarkMode ? '#999' : '#888')
          }.layoutWeight(1).alignItems(HorizontalAlign.Center)
          Column() {
            Text(this.followingCount.toString()).fontSize(18).fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
            Text('关注').fontSize(12).fontColor(this.isDarkMode ? '#999' : '#888')
          }.layoutWeight(1).alignItems(HorizontalAlign.Center)
        }.layoutWeight(1).margin({ left: 16 })
      }.width('100%').padding(16)

      Text('用脚步丈量世界').fontSize(14)
        .fontColor(this.isDarkMode ? '#CCC' : '#1A1A1A').width('100%').padding({ left: 16 })

      Row() {
        Button('编辑资料').height(34).fontSize(14).borderRadius(8).layoutWeight(1)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
          .backgroundColor(this.isDarkMode ? '#3A3A3A' : '#EFEFEF')
        Button('分享资料').height(34).fontSize(14).borderRadius(8).layoutWeight(1).margin({ left: 8 })
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
          .backgroundColor(this.isDarkMode ? '#3A3A3A' : '#EFEFEF')
      }.width('90%').margin({ top: 14, bottom: 4 })

      Row() {
        Text('帖子').fontSize(14).fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A').margin({ left: 16 })
        Text('▼').fontSize(8)
          .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A').margin({ left: 4 })
        Blank()
      }.width('100%').margin({ top: 8 })

      WaterFlow() {
        ForEach(this.myPosts, (post: ProfilePost) => {
          FlowItem() {
            Stack({ alignContent: Alignment.BottomStart }) {
              if (post.imageUri.indexOf('view') === 0 || post.imageUri === 'background' || post.imageUri === 'foreground' || post.imageUri === 'startIcon') {
                Image($r('app.media.' + post.imageUri)).width('100%').height('100%').objectFit(ImageFit.Cover)
              } else {
                Image(post.imageUri).width('100%').height('100%').objectFit(ImageFit.Cover)
              }
              Row() {
                Text('❤️').fontSize(10).fontColor(Color.White)
                Text(post.likeCount.toString()).fontSize(10).fontColor(Color.White).margin({ left: 2 })
              }.padding({ left: 6, bottom: 6 })
            }.width('100%').aspectRatio(0.72).borderRadius(4)
              .backgroundColor(this.isDarkMode ? '#2A2A2A' : '#E8E8E8')
          }
          .onClick(() => {
            router.pushUrl({ url: 'pages/DetailPage', params: {
              'location': post.location, 'content': post.content, 'title': post.title,
              'publishNickname': post.publishNickname, 'publishTime': post.publishTime,
              'date': post.date, 'likeCount': post.likeCount, 'imageUri': post.imageUri, 'id': post.id
            }});
          })
          .gesture(LongPressGesture({ duration: 500 }).onAction(() => { this.showPostMenu(post); }))
        }, (post: ProfilePost) => post.id.toString())

        // 填充最后一行空位
        if (this.myPosts.length % 3 === 1) {
          FlowItem() { Column().width('100%').aspectRatio(0.72).opacity(0) }
          FlowItem() { Column().width('100%').aspectRatio(0.72).opacity(0) }
        }
        if (this.myPosts.length % 3 === 2) {
          FlowItem() { Column().width('100%').aspectRatio(0.72).opacity(0) }
        }

        FlowItem() {
          Column() {
            Text('暂时没有更多了').fontSize(12)
              .fontColor(this.isDarkMode ? '#666' : '#BBB')
          }.width('100%').height(44)
          .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
        }
      }
      .columnsTemplate('1fr 1fr 1fr').rowsGap(2).columnsGap(2)
      .width('100%').layoutWeight(1).margin({ top: 10 })
    }.width('100%').height('100%')
    .backgroundColor(this.isDarkMode ? '#121212' : Color.White)
  }
}
