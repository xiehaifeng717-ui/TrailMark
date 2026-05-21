import { router } from '@kit.ArkUI';
import { diaryDB, getAvatar } from '../utils/DiaryDB';

function formatRelativeTime(timestamp: number): string {
  const now = Date.now();
  const diff = now - timestamp;
  if (diff < 60000) return '刚刚';
  if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
  if (diff < 604800000) return `${Math.floor(diff / 86400000)}天前`;
  if (diff < 2592000000) return `${Math.floor(diff / 604800000)}周前`;
  return new Date(timestamp).toLocaleDateString();
}

function formatDetailDate(timestamp: number): string {
  const d = new Date(timestamp);
  const months = ['January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'];
  return `${months[d.getMonth()]} ${d.getDate()}, ${d.getFullYear()}`;
}

function getDetailImage(imageUri: string): Resource {
  return $r('app.media.' + imageUri);
}

@CustomDialog
struct PostMenuDialog {
  controller?: CustomDialogController;
  onEdit?: () => void;
  onDelete?: () => void;
  onCancel?: () => void;

  build() {
    Column() {
      Text('编辑帖子').fontSize(16).fontColor('#1A1A1A')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.onEdit?.(); })
      Divider().color('#EEE').width('100%')
      Text('删除帖子').fontSize(16).fontColor('#FF3B30')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.onDelete?.(); })
      Divider().color('#EEE').width('100%')
      Text('取消').fontSize(16).fontColor('#888')
        .width('100%').padding(16).textAlign(TextAlign.Center)
        .onClick(() => { this.onCancel?.(); })
    }.width('100%').padding({ top: 4, bottom: 4 }).backgroundColor(Color.White).borderRadius(14)
  }
}

@Entry
@Component
struct DetailPage {
  @State title: string = '';
  @State content: string = '';
  @State location: string = '';
  @State publishNickname: string = '';
  @State publishTime: number = 0;
  @State date: string = '';
  @State isLiked: boolean = false;
  @State likeCount: number = 0;
  @State isSaved: boolean = false;
  @State imageUri: string = '';
  @State postId: number = 0;
  @StorageProp('isDarkMode') isDarkMode: boolean = false;

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, Object>;
    this.title = params['location'] as string || '';
    this.content = params['content'] as string || '';
    this.location = params['title'] as string || '';
    this.publishNickname = params['publishNickname'] as string || '';
    this.publishTime = params['publishTime'] as number || 0;
    this.date = params['date'] as string || '';
    this.imageUri = params['imageUri'] as string || 'view1';
    this.postId = params['id'] as number || 0;
    let likeFromParams = params['likeCount'] as number;
    if (likeFromParams !== undefined) {
      this.likeCount = likeFromParams;
    } else {
      this.likeCount = Math.floor(Math.random() * 888) + 12;
    }
  }

  build() {
    Column() {
      // 顶栏区域
      Column() {
        // 第一行：返回 + ···
        Row() {
          Text('<').fontSize(26).fontColor('#1A1A1A').fontWeight(FontWeight.Bold)
            .onClick(() => { router.back(); })
          Blank()
          if (this.publishNickname === '23207317') {
            Text('···').fontSize(22).fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A')
              .onClick(() => {
                let d = new CustomDialogController({
                  builder: PostMenuDialog({
                    onCancel: () => { d.close(); },
                    onEdit: () => { d.close(); router.pushUrl({ url: 'pages/EditPage', params: {
                      'id': this.postId, 'title': this.location, 'content': this.content,
                      'location': this.title, 'publishNickname': this.publishNickname
                    }}); },
                    onDelete: async () => { d.close();
                      if (this.postId > 0) { await diaryDB.deleteDiary(this.postId); }
                      AppStorage.setOrCreate('justDeletedPostId', this.postId); router.back();
                    }
                  }), autoCancel: true
                }); d.open();
              })
          }
        }.width('100%').padding({ left: 16, right: 16, top: 10, bottom: 4 })

        // 第二行：头像 + 用户名
        Row() {
          Image(getAvatar(this.publishNickname))
            .width(36).height(36).borderRadius(18).objectFit(ImageFit.Cover)
            .onClick(() => { router.pushUrl({ url: 'pages/ProfilePage', params: { 'nickname': this.publishNickname } }); })

          Text(this.publishNickname).fontSize(15).fontWeight(FontWeight.Medium)
            .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A').margin({ left: 10 })
            .onClick(() => { router.pushUrl({ url: 'pages/ProfilePage', params: { 'nickname': this.publishNickname } }); })

          Blank()
        }.width('100%').padding({ left: 16, right: 16, bottom: 10 })
      }.width('100%').backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      Scroll() {
        Column() {
          Image(getDetailImage(this.imageUri))
            .width('100%').aspectRatio(0.8).objectFit(ImageFit.Cover)

          Column() {
            Row() {
              Text(this.isLiked ? '💜' : '🤍').fontSize(26)
                .onClick(() => { this.isLiked = !this.isLiked; if (this.isLiked) { this.likeCount++; } else { this.likeCount--; } })
              Text('💬').fontSize(24).margin({ left: 16 })
              Text('↗').fontSize(26).fontWeight(FontWeight.Bold).margin({ left: 16 })
              Blank()
              Text('🔖').fontSize(24).opacity(this.isSaved ? 1.0 : 0.4)
                .onClick(() => { this.isSaved = !this.isSaved; })
            }.width('100%').padding({ top: 12, bottom: 8 })

            Text(`${this.likeCount} likes`).fontSize(14).fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#E0E0E0' : '#1A1A1A').width('100%')

            Row() {
              Text(this.content).fontSize(14).fontColor(this.isDarkMode ? '#CCC' : '#262626')
            }.width('100%').margin({ top: 6 })

            if (this.title !== '') {
              Text(this.title).fontSize(13).fontColor(this.isDarkMode ? '#999' : '#8E8E8E')
                .width('100%').margin({ top: 2 })
            }

            if (this.location !== '' && this.location !== '点击获取当前位置') {
              Text('📍 ' + this.location).fontSize(13).fontColor('#0095F6')
                .fontWeight(FontWeight.Medium).width('100%').margin({ top: 10 })
            }

            Text(formatDetailDate(this.publishTime)).fontSize(10)
              .fontColor(this.isDarkMode ? '#777' : '#8E8E8E')
              .letterSpacing(0.3).width('100%').margin({ top: 10, bottom: 4 })
          }
          .width('100%').padding({ left: 16, right: 16, top: 0, bottom: 24 })
          .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)
        }
      }.layoutWeight(1)
    }.width('100%').height('100%').backgroundColor(this.isDarkMode ? '#121212' : '#FAFAFA')
  }
}
