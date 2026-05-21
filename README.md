# TrailMark 景秀手账

> 基于 HarmonyOS 的旅行风景日记 App，Instagram 风格 UI

## 功能

- 🏠 **首页瀑布流** — 双列瀑布流展示旅行日记，下拉刷新 + 上拉加载更多
- 🔍 **实时搜索** — 按标题/地点/昵称前缀匹配，快捷标签快速筛选
- 📄 **详情页** — 大图展示 + 点赞/收藏 + 编辑/删除菜单
- 👤 **个人主页** — 头像/统计数据/Bio + 3列帖子网格 + 长按编辑/删除
- ✏️ **发布** — 图片选择 + GPS 定位 + 标题正文 + 发布动画
- 🌙 **全局暗色模式** — 所有页面一键切换
- 🖼️ **130+ 风景素材** — 内置图片库，已发布图片自动灰显

## 技术栈

- **语言**: ArkTS
- **框架**: ArkUI
- **数据库**: HarmonyOS RDB（relationalStore）
- **状态管理**: AppStorage
- **定位**: geoLocationManager
- **导航**: router 页面路由
- **开发工具**: DevEco Studio

## 项目结构

```
entry/src/main/ets/
├── pages/
│   ├── Index.ets              # 首页瀑布流
│   ├── SearchPage.ets         # 搜索页
│   ├── DetailPage.ets         # 详情页
│   ├── ProfilePage.ets        # 个人主页
│   ├── PublishPage.ets        # 发布页
│   ├── EditPage.ets           # 编辑页
│   ├── ImagePickerPage.ets    # 图片选择器
│   └── AboutPage.ets          # 关于页
└── utils/
    └── DiaryDB.ets             # 数据库 + 用户系统
```

## 快速开始

1. 用 DevEco Studio 打开项目根目录
2. 连接鸿蒙设备或启动模拟器
3. 点击运行

> 当前用户固定为 `23207317`，可在代码中修改

## 开发

- 23207317-谢海峰
- 课程：移动终端编程技术B
