import { router } from '@kit.ArkUI';
import { diaryDB, DiaryRecord, getAvatar } from '../utils/DiaryDB';

function formatRelativeTime(timestamp: number): string {
  const now = Date.now();
  const diff = now - timestamp;
  if (diff < 60000) return '刚刚';
  if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
  if (diff < 604800000) return `${Math.floor(diff / 86400000)}天前`;
  return new Date(timestamp).toLocaleDateString();
}

function getImageResource(imageUri: string): Resource {
  return $r('app.media.' + imageUri);
}

function randomHeight(): number {
  const heights: number[] = [180, 210, 240, 200, 230, 190, 220, 250, 210, 260];
  return heights[Math.floor(Math.random() * heights.length)];
}

@Entry
@Component
struct SearchPage {
  @State searchText: string = '';
  @State results: DiaryRecord[] = [];
  @State hasSearched: boolean = false;
  @StorageProp('isDarkMode') isDarkMode: boolean = false;

  private quickTags: string[] = ['A', 'B', '大理', '杭州', '成都', '北京', '云南', '浙江', '四川'];

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, Object>;
    const keyword = params['keyword'] as string || '';
    if (keyword !== '') {
      this.searchText = keyword;
      this.doSearch();
    }
  }

  async doSearch(): Promise<void> {
    if (this.searchText === '') {
      this.results = [];
      this.hasSearched = false;
      return;
    }
    let records = await diaryDB.searchRecords(this.searchText, 50);
    this.results = records;
    this.hasSearched = true;
  }

  build() {
    Column() {
      Row() {
        Text('<')
          .fontSize(26)
          .fontColor('#1A1A1A')
          .fontWeight(FontWeight.Bold)
          .onClick(() => { router.back(); })

        TextInput({ placeholder: '搜索景点、地点或用户...', text: this.searchText })
          .layoutWeight(1)
          .height(40)
          .fontSize(15)
          .placeholderColor('#999')
          .backgroundColor(this.isDarkMode ? '#3A3A3A' : '#EFEFEF')
          .borderRadius(10)
          .padding({ left: 12, right: 12 })
          .margin({ left: 12, right: 12 })
          .onChange((value: string) => {
            this.searchText = value;
            this.doSearch();
          })

        if (this.searchText !== '') {
          Text('✕')
            .fontSize(18)
            .fontColor('#999')
            .onClick(() => {
              this.searchText = '';
              this.results = [];
              this.hasSearched = false;
            })
        }
      }
      .width('100%')
      .padding({ left: 16, top: 10, bottom: 10 })
      .backgroundColor(this.isDarkMode ? '#1A1A1A' : Color.White)

      if (!this.hasSearched) {
        Column() {
          Text('🔍')
            .fontSize(48)

          Text('搜索你的旅行回忆')
            .fontSize(16)
            .fontColor(this.isDarkMode ? '#BBB' : '#8E8E8E')
            .margin({ top: 16 })

          Text('点击标签快速搜索')
            .fontSize(13)
            .fontColor(this.isDarkMode ? '#777' : '#B0B0B0')
            .margin({ top: 8, bottom: 24 })

          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
            ForEach(this.quickTags, (tag: string) => {
              Button(tag)
                .fontSize(13)
                .fontColor('#007DFF')
                .backgroundColor('#E8F0FF')
                .borderRadius(16)
                .height(32)
                .padding({ left: 14, right: 14 })
                .margin({ left: 5, right: 5, bottom: 10 })
                .onClick(() => {
                  this.searchText = tag;
                  this.doSearch();
                })
            }, (tag: string) => tag)
          }
          .width('80%')
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else if (this.results.length === 0) {
        Column() {
          Text('😕')
            .fontSize(48)

          Text('未找到相关结果')
            .fontSize(16)
            .fontColor(this.isDarkMode ? '#BBB' : '#8E8E8E')
            .margin({ top: 16 })

          Text('试试其他关键词吧')
            .fontSize(13)
            .fontColor(this.isDarkMode ? '#777' : '#B0B0B0')
            .margin({ top: 8 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else {
        Scroll() {
          WaterFlow() {
            ForEach(this.results, (item: DiaryRecord) => {
              FlowItem() {
                Column() {
                  Image(getImageResource(item.imageUri))
                    .width('100%')
                    .height(randomHeight())
                    .borderRadius({ topLeft: 12, topRight: 12 })
                    .objectFit(ImageFit.Cover)

                  Column() {
                    Text(item.location)
                      .fontSize(14)
                      .fontWeight(FontWeight.Medium)
                      .fontColor(this.isDarkMode ? '#DDD' : '#222')
                      .maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .width('100%')

                    Row() {
                      Image(getAvatar(item.publishNickname))
                        .width(16).height(16)
                        .borderRadius(8)
                        .objectFit(ImageFit.Cover)

                      Text(item.publishNickname)
                        .fontSize(11)
                        .fontColor(this.isDarkMode ? '#AAA' : '#888')
                        .margin({ left: 5 })

                      Blank()

                      Text(formatRelativeTime(item.publishTime))
                        .fontSize(10)
                        .fontColor('#AAA')
                    }
                    .width('100%')
                    .margin({ top: 4 })
                  }
                  .padding({ left: 10, right: 10, top: 8, bottom: 10 })
                }
                .backgroundColor(this.isDarkMode ? '#2A2A2A' : Color.White)
                .borderRadius(12)
                .shadow({ radius: 3, color: '#10000000', offsetX: 0, offsetY: 2 })
              }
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
            }, (item: DiaryRecord) => item.id.toString())
          }
          .columnsTemplate("1fr 1fr")
          .columnsGap(10)
          .rowsGap(12)
          .padding({ left: 10, right: 10, top: 10, bottom: 20 })
          .layoutWeight(1)
        }
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.isDarkMode ? '#121212' : '#FAFAFA')
  }
}
