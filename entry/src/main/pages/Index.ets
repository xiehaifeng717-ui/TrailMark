import { router } from '@kit.ArkUI';
import { diaryDB, DiaryRecord, getAvatar } from '../utils/DiaryDB';

function formatRelativeTime(timestamp: number): string {
  const now = Date.now();
  const diff = now - timestamp;
  if (diff < 0) return '刚刚';
  if (diff < 60000) return '刚刚';
  if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
  if (diff < 604800000) return `${Math.floor(diff / 86400000)}天前`;
  if (diff < 2592000000) return `${Math.floor(diff / 604800000)}周前`;
  return new Date(timestamp).toLocaleDateString();
}

function getCardHeight(id: number): number {
  const heights: number[] = [200, 240, 260, 280, 220, 250, 270, 230, 290, 210];
  return heights[id % heights.length];
}

function getImageResource(imageUri: string): Resource {
  if (imageUri.indexOf('view') === 0) {
    return $r('app.media.' + imageUri);
  }
  return $r('app.media.view1');
}

@Entry
@Component
struct Index {
  @State message: string = 'TrailMark';
  @State diaryList: DiaryRecord[] = [];
  @State isRefreshing: boolean = false;
  @State isLoadingMore: boolean = false;
  @StorageProp('isDarkMode') isDarkMode: boolean = false;

  @State splashLogoScale: number = 0.4;
  @State splashTextOpacity: number = 0;
  @State contentOpacity: number = 0;

  private seenIds: number[] = [];

  aboutToAppear(): void {
    this.loadInitialData();

    animateTo({ duration: 700, curve: Curve.EaseOut }, () => {
      this.splashLogoScale = 1;
    });

    setTimeout(() => {
      animateTo({ duration: 500 }, () => {
        this.splashTextOpacity = 1;
      });
    }, 500);

    setTimeout(() => {
      animateTo({ duration: 500 }, () => {
        this.contentOpacity = 1;
      });
    }, 2500);
  }

  async loadInitialData(): Promise<void> {
    let records: DiaryRecord[] = await diaryDB.getRandomRecords(8);
    this.diaryList = records;
    for (let i = 0; i < records.length; i++) {
      this.seenIds.push(records[i].id);
    }
  }

  async onRefreshAction(): Promise<void> {
    this.isRefreshing = true;
    let newRecords: DiaryRecord[] = await diaryDB.getNextRecords(this.seenIds, 8);
    if (newRecords.length > 0) {
      let merged: DiaryRecord[] = [];
      for (let i = 0; i < newRecords.length; i++) { merged.push(newRecords[i]); }
      for (let i = 0; i < this.diaryList.length; i++) { merged.push(this.diaryList[i]); }
      this.diaryList = merged;
      for (let i = 0; i < newRecords.length; i++) { this.seenIds.push(newRecords[i].id); }
    }
    this.isRefreshing = false;
  }

  async loadMoreContent(): Promise<void> {
    if (this.isLoadingMore) return;
    this.isLoadingMore = true;
    let moreRecords: DiaryRecord[] = await diaryDB.getNextRecords(this.seenIds, 8);
    if (moreRecords.length > 0) {
      for (let i = 0; i < moreRecords.length; i++) {
        this.diaryList.push(moreRecords[i]);
        this.seenIds.push(moreRecords[i].id);
      }
      this.diaryList = this.diaryList;
    }
    this.isLoadingMore = false;
  }

  build() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      // 底层：开屏动画
      Column() {
        Blank()

        Column() {
          Circle().width(72).height(72).fill(Color.Orange)

          Text('TrailMark')
            .fontSize(28).fontWeight(FontWeight.Bold)
            .fontColor(Color.White).margin({ top: 16 })
            .opacity(this.splashTextOpacity)

          Text('记录你的每一段旅途')
            .fontSize(14).fontColor('#AAA').margin({ top: 6 })
            .opacity(this.splashTextOpacity)
        }
        .scale({ x: this.splashLogoScale, y: this.splashLogoScale })

        Blank()

        Text('v1.0.0').fontSize(12).fontColor('#666').margin({ bottom: 40 })
      }
      .width('100%').height('100%')
      .backgroundColor('#1A1A1A')

      // 中层：首页内容（淡入覆盖开屏）
      Column() {
        Row() {
          Text(this.message)
            .fontSize(24).fontWeight(FontWeight.Bold)
            .fontColor('#333').layoutWeight(1)

          Text('👤').fontSize(24).margin({ right: 16 })
            .onClick(() => {
              router.pushUrl({ url: 'pages/ProfilePage', params: { 'from': 'home' } });
            })
        }
        .width('100%').padding({ left: 20, top: 20, bottom: 10 })

        Stack({ alignContent: Alignment.Center }) {
          Search({ placeholder: '搜索你的旅行回忆...' })
            .width('90%').margin({ bottom: 15 }).enabled(false)

          Row().width('90%').height(40).margin({ bottom: 15 })
            .onClick(() => {
              router.pushUrl({ url: 'pages/SearchPage', params: { 'keyword': '' } });
            })
        }

        Refresh({ refreshing: this.isRefreshing }) {
          WaterFlow() {
            ForEach(this.diaryList, (item: DiaryRecord) => {
              FlowItem() {
                Column() {
                  Image(getImageResource(item.imageUri))
                    .width('100%').height(getCardHeight(item.id))
                    .borderRadius({ topLeft: 12, topRight: 12 })
                    .objectFit(ImageFit.Cover)

                  Column() {
                    Text(item.location)
                      .fontSize(15).fontWeight(FontWeight.Medium)
                      .fontColor(this.isDarkMode ? '#DDD' : '#222')
                      .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%')

                    Text(item.title)
                      .fontSize(12).fontColor(this.isDarkMode ? '#999' : '#888')
                      .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%').margin({ top: 2 })

                    Row() {
                      Image(getAvatar(item.publishNickname))
                        .width(18).height(18)
                        .borderRadius(9)
                        .objectFit(ImageFit.Cover)
                        .onClick(() => {
                          router.pushUrl({ url: 'pages/ProfilePage', params: { 'nickname': item.publishNickname } });
                        })
                      Text(item.publishNickname).fontSize(12)
                        .fontColor(this.isDarkMode ? '#BBB' : '#888').margin({ left: 6 })
                        .onClick(() => {
                          router.pushUrl({ url: 'pages/ProfilePage', params: { 'nickname': item.publishNickname } });
                        })
                      Blank()
                      Text(formatRelativeTime(item.publishTime)).fontSize(11).fontColor('#AAA')
                    }.width('100%').margin({ top: 6 })
                  }.padding(12)
                }
                .backgroundColor(this.isDarkMode ? '#2A2A2A' : Color.White)
                .borderRadius(12)
                .shadow({ radius: 4, color: this.isDarkMode ? '#00000000' : '#15000000', offsetX: 0, offsetY: 2 })
                .onClick(() => {
                  router.pushUrl({
                    url: 'pages/DetailPage',
                    params: {
                      'location': item.location, 'content': item.content,
                      'title': item.title, 'publishNickname': item.publishNickname,
                      'publishTime': item.publishTime, 'date': item.date,
                      'imageUri': item.imageUri,
                      'id': item.id
                    }
                  });
                })
              }
            }, (item: DiaryRecord) => item.id.toString())
          }
          .columnsTemplate("1fr 1fr").columnsGap(10).rowsGap(14)
          .padding({ left: 10, right: 10 }).layoutWeight(1)
          .onScrollIndex((first: number, last: number) => {
            if (last >= this.diaryList.length - 3 && !this.isLoadingMore && this.diaryList.length > 0) {
              this.loadMoreContent();
            }
          })
        }
        .onRefreshing(() => { this.onRefreshAction(); })
      }
      .width('100%').height('100%')
      .backgroundColor(this.isDarkMode ? '#121212' : '#F0F0F0')
      .opacity(this.contentOpacity)

      // 顶层：FAB 发布按钮
      Button() {
        Text('+').fontSize(30).fontColor(Color.White)
      }
      .width(60).height(60).backgroundColor('#007DFF')
      .margin({ right: 20, bottom: 40 })
      .shadow({ radius: 10, color: '#40007DFF', offsetX: 0, offsetY: 5 })
      .opacity(this.contentOpacity)
      .onClick(() => {
        router.pushUrl({ url: 'pages/PublishPage' });
      })
    }
    .width('100%').height('100%')
  }
}
