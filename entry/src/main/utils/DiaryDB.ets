import { relationalStore } from '@kit.ArkData';

// ========== 模拟数据 ==========

interface SpotData {
  title: string;
  location: string;
}

const SPOTS: SpotData[] = [
  { title: '大理的云', location: '云南·大理' },
  { title: '纳木错星空', location: '西藏·那曲' },
  { title: '川西小黄花', location: '四川·甘孜' },
  { title: '西子湖畔', location: '浙江·杭州' },
  { title: '漓江烟雨', location: '广西·桂林' },
  { title: '栈桥听涛', location: '山东·青岛' },
  { title: '鼓浪屿慢时光', location: '福建·厦门' },
  { title: '宽窄巷子', location: '四川·成都' },
  { title: '钟楼落日', location: '陕西·西安' },
  { title: '橘子洲头', location: '湖南·长沙' },
  { title: '长江大桥夜景', location: '湖北·武汉' },
  { title: '洪崖洞夜景', location: '重庆·市区' },
  { title: '冰雪大世界', location: '黑龙江·哈尔滨' },
  { title: '三亚海滩', location: '海南·三亚' },
  { title: '丽江古城', location: '云南·丽江' },
  { title: '敦煌莫高窟', location: '甘肃·敦煌' },
  { title: '黄山云海', location: '安徽·黄山' },
  { title: '九寨沟', location: '四川·九寨沟' },
  { title: '张家界', location: '湖南·张家界' },
  { title: '青海湖', location: '青海·青海湖' },
  { title: '稻城亚丁', location: '四川·稻城' },
  { title: '呼伦贝尔', location: '内蒙古·呼伦贝尔' },
  { title: '喀纳斯', location: '新疆·喀纳斯' },
  { title: '西双版纳', location: '云南·西双版纳' },
  { title: '故宫雪景', location: '北京·故宫' },
  { title: '长城日落', location: '北京·八达岭' },
  { title: '黄果树瀑布', location: '贵州·安顺' },
  { title: '武夷山', location: '福建·武夷山' },
  { title: '庐山云雾', location: '江西·庐山' },
  { title: '峨眉山', location: '四川·峨眉山' },
  { title: '普陀山', location: '浙江·舟山' },
  { title: '华山险峰', location: '陕西·华山' },
  { title: '苏州园林', location: '江苏·苏州' },
  { title: '周庄水乡', location: '江苏·苏州' },
  { title: '乌镇夜色', location: '浙江·嘉兴' },
  { title: '凤凰古城', location: '湖南·湘西' },
  { title: '平遥古城', location: '山西·平遥' },
  { title: '腾冲温泉', location: '云南·腾冲' },
  { title: '阳朔西街', location: '广西·阳朔' },
  { title: '赛里木湖', location: '新疆·伊犁' },
  { title: '乌兰布统', location: '内蒙古·赤峰' },
  { title: '扎尕那', location: '甘肃·甘南' },
  { title: '雨崩徒步', location: '云南·德钦' },
  { title: '梅里雪山', location: '云南·德钦' },
  { title: '元阳梯田', location: '云南·元阳' },
  { title: '东极岛日出', location: '浙江·舟山' },
  { title: '涠洲岛', location: '广西·北海' },
  { title: '南麂岛', location: '浙江·温州' },
  { title: '莫干山', location: '浙江·湖州' },
  { title: '武功山', location: '江西·萍乡' },
  { title: '宏村晨雾', location: '安徽·黄山' },
  { title: '西递古巷', location: '安徽·黄山' },
  { title: '九华山', location: '安徽·池州' },
  { title: '天柱山', location: '安徽·安庆' },
  { title: '颐和园', location: '北京·海淀' },
  { title: '天坛祈年殿', location: '北京·东城' },
  { title: '武隆天坑', location: '重庆·武隆' },
  { title: '大足石刻', location: '重庆·大足' },
  { title: '福建土楼', location: '福建·漳州' },
  { title: '太姥山', location: '福建·宁德' },
  { title: '嘉峪关', location: '甘肃·嘉峪关' },
  { title: '张掖丹霞', location: '甘肃·张掖' },
  { title: '鸣沙山月牙泉', location: '甘肃·敦煌' },
  { title: '广州塔', location: '广东·广州' },
  { title: '珠海情侣路', location: '广东·珠海' },
  { title: '丹霞山', location: '广东·韶关' },
  { title: '漓江竹筏', location: '广西·阳朔' },
  { title: '龙脊梯田', location: '广西·龙胜' },
  { title: '德天瀑布', location: '广西·崇左' },
  { title: '千户苗寨', location: '贵州·黔东南' },
  { title: '镇远古城', location: '贵州·黔东南' },
  { title: '荔波小七孔', location: '贵州·黔南' },
  { title: '万宁冲浪', location: '海南·万宁' },
  { title: '蜈支洲岛', location: '海南·三亚' },
  { title: '避暑山庄', location: '河北·承德' },
  { title: '龙门石窟', location: '河南·洛阳' },
  { title: '少林寺', location: '河南·登封' },
  { title: '云台山', location: '河南·焦作' },
  { title: '漠河北极村', location: '黑龙江·漠河' },
  { title: '五大连池', location: '黑龙江·五大连池' },
  { title: '恩施大峡谷', location: '湖北·恩施' },
  { title: '神农架', location: '湖北·神农架' },
  { title: '三峡人家', location: '湖北·宜昌' },
  { title: '衡山日出', location: '湖南·衡阳' },
  { title: '长白山天池', location: '吉林·长白山' },
  { title: '雾凇岛', location: '吉林·吉林' },
  { title: '南京夫子庙', location: '江苏·南京' },
  { title: '扬州瘦西湖', location: '江苏·扬州' },
  { title: '无锡鼋头渚', location: '江苏·无锡' },
  { title: '婺源油菜花', location: '江西·上饶' },
  { title: '三清山', location: '江西·上饶' },
  { title: '景德镇', location: '江西·景德镇' },
  { title: '大连滨海路', location: '辽宁·大连' },
  { title: '阿尔山', location: '内蒙古·兴安' },
  { title: '响沙湾', location: '内蒙古·鄂尔多斯' },
  { title: '沙湖', location: '宁夏·石嘴山' },
  { title: '茶卡盐湖', location: '青海·海西' },
  { title: '祁连山', location: '青海·海北' },
  { title: '泰山日出', location: '山东·泰安' },
  { title: '曲阜三孔', location: '山东·曲阜' },
  { title: '成山头', location: '山东·威海' },
  { title: '蓬莱阁', location: '山东·烟台' },
  { title: '五台山', location: '山西·忻州' },
  { title: '云冈石窟', location: '山西·大同' },
  { title: '壶口瀑布', location: '山西·临汾' },
  { title: '兵马俑', location: '陕西·临潼' },
  { title: '法门寺', location: '陕西·宝鸡' },
  { title: '延安宝塔山', location: '陕西·延安' },
  { title: '上海外滩', location: '上海·黄浦' },
  { title: '乐山大佛', location: '四川·乐山' },
  { title: '青城山', location: '四川·都江堰' },
  { title: '都江堰', location: '四川·都江堰' },
  { title: '色达佛学院', location: '四川·色达' },
  { title: '布达拉宫', location: '西藏·拉萨' },
  { title: '林芝桃花', location: '西藏·林芝' },
  { title: '珠峰大本营', location: '西藏·日喀则' },
  { title: '天山天池', location: '新疆·阜康' },
  { title: '那拉提草原', location: '新疆·新源' },
  { title: '火焰山', location: '新疆·吐鲁番' },
  { title: '葡萄沟', location: '新疆·吐鲁番' },
  { title: '昆明滇池', location: '云南·昆明' },
  { title: '香格里拉', location: '云南·迪庆' },
  { title: '泸沽湖', location: '云南·丽江' },
  { title: '玉龙雪山', location: '云南·丽江' },
  { title: '千岛湖', location: '浙江·淳安' },
  { title: '雁荡山', location: '浙江·温州' },
  { title: '横店影视城', location: '浙江·东阳' },
  { title: '漓江山水', location: '广西·桂林' },
  { title: '鼓浪屿灯塔', location: '福建·厦门' },
  { title: '外滩夜景', location: '上海·黄浦' },
  { title: '西湖断桥', location: '浙江·杭州' },
  { title: '断桥残雪', location: '浙江·杭州' },
  { title: '雷峰夕照', location: '浙江·杭州' },
  { title: '灵隐禅踪', location: '浙江·杭州' },
  { title: '故宫角楼', location: '北京·故宫' },
  { title: '什刹海', location: '北京·西城' },
  { title: '恭王府', location: '北京·西城' },
  { title: '天坛公园', location: '北京·东城' },
  { title: '香山红叶', location: '北京·海淀' },
  { title: '颐和园长廊', location: '北京·海淀' },
  { title: '武侯祠', location: '四川·成都' },
  { title: '锦里古街', location: '四川·成都' },
  { title: '杜甫草堂', location: '四川·成都' },
  { title: '春熙路', location: '四川·成都' },
  { title: '大熊猫基地', location: '四川·成都' },
  { title: '都江堰水利', location: '四川·都江堰' },
  { title: '洱海骑行', location: '云南·大理' },
  { title: '双廊古镇', location: '云南·大理' },
  { title: '喜洲古镇', location: '云南·大理' },
  { title: '崇圣寺三塔', location: '云南·大理' },
  { title: '南诏风情岛', location: '云南·大理' },
  { title: '西安城墙', location: '陕西·西安' },
  { title: '大雁塔', location: '陕西·西安' },
  { title: '回民街', location: '陕西·西安' },
  { title: '大唐不夜城', location: '陕西·西安' },
  { title: '华清宫', location: '陕西·临潼' },
  { title: '中山陵', location: '江苏·南京' },
  { title: '明孝陵', location: '江苏·南京' },
  { title: '玄武湖', location: '江苏·南京' },
  { title: '秦淮河', location: '江苏·南京' },
  { title: '鸡鸣寺', location: '江苏·南京' },
  { title: '寒山寺', location: '江苏·苏州' },
  { title: '拙政园', location: '江苏·苏州' },
  { title: '狮子林', location: '江苏·苏州' },
  { title: '虎丘塔', location: '江苏·苏州' },
];

const SPOTS_FOR_300: SpotData[] = [];
// 复制 SPOTS 直到超过 300 条，保证每个景点平均出现 2 次
for (let i = 0; SPOTS_FOR_300.length < 130; i++) {
  SPOTS_FOR_300.push(SPOTS[i % SPOTS.length]);
}

const MOCK_CONTENTS: string[] = [
  '一路上的风景美得让人窒息，强烈推荐大家一定要来一次！',
  '清晨的第一缕阳光洒在湖面上，整个世界都安静了。',
  '徒步穿越了整片山林，虽然累但是值得。',
  '当地的美食也超级棒，尤其是那家开了二十年的老店。',
  '和朋友们一起出发的，路上欢声笑语不断。',
  '这里的日落是我见过最美的，没有之一。',
  '天气刚刚好，不冷不热，微风拂面，太舒服了。',
  '遇到了一只超可爱的小猫，赖在我脚边不走。',
  '爬了三个小时的山，登顶那一刻一切都值了。',
  '星空也太美了吧，手机拍不出来万一。',
  '阴雨天的古镇别有一番风味，坐在窗边发呆一下午。',
  '自驾一路向西，风景全在路上。',
  '清晨六点起来看日出，值了。',
  '偶遇一家超温馨的民宿，老板养了两只金毛。',
  '本地人推荐的小馆子，好吃到流泪。',
  '被这一片蓝色治愈了，坐在湖边发呆了两个小时。',
  '沿着海岸线骑了一天的车，屁股都快裂开了但是风景绝了。',
  '住了一间推开窗就是山的房间，太不真实了。',
  '果然最美的地方都是要爬上去的。',
  '寺庙里的钟声让人内心特别平静。',
  '路边摊的烤串太香了，吃了三十串才停。',
  '随便一拍都是桌面的水平，原图直出不需要滤镜。',
  '在这条街上走了五个来回，每家店都想进去看看。',
  '为了看这个日出我四点半就起来了，但是真的值。',
  '当地阿姨教我包饺子，手艺学到了。',
  '坐了三小时的船才到岛上，晕船但值得。',
  '这是一场说走就走的旅行，出发前什么都没准备。',
  '雨后的山间弥漫着青草的味道，深吸一口太舒服了。',
  '住了三天不想走，已经开始看这里的房价了。',
  '这边的夜市太热闹了，从头吃到尾撑到走不动。',
  '遇到了一个超级好的向导，带我们走了很多小众景点。',
  '和陌生人在青旅天台聊了一整夜，这就是旅行的意义。',
  '秋天的红叶比想象中还要美，像打翻了调色盘。',
  '这是一条通往天空的路。',
  '踩在雪地上嘎吱嘎吱的声音太治愈了。',
  '最好的风景永远在下一个转弯处。',
  '在这里手机信号不好，但是心情很好。',
  '和心爱的人一起看了一场日落，比什么都浪漫。',
  '在这家咖啡馆坐了一个下午，看着窗外人来人往。',
  '这个瀑布站在下面十米都能感受到水雾，太震撼了。',
  '穿了一双新鞋走了两万步，脚已经不是我的了。',
  '老城区的巷子里藏着好多惊喜，逛都逛不完。',
  '山顶的风大到差点把我吹走，但是视野无敌。',
  '淡季来太香了，整个景区感觉被我一个人承包了。',
  '在小巷子里迷路了，却意外发现了一家宝藏小店。',
  '冬日的阳光洒在身上暖洋洋的，太适合发呆了。',
  '当地人真的太热情了，请我们喝了自家酿的酒。',
  '相机内存卡拍满了才回来，两千张照片挑花眼。',
  '在古城的城墙上走了一圈，穿越回了古代的感觉。',
  '早上被鸟叫声叫醒，而不是闹钟，太幸福了。',
  '这里的水清澈到能看到底下的石头和鱼。',
  '待在城市里太久，出来吸一口新鲜空气整个人都活了。',
  '坐火车慢慢晃过来，路上的风景比目的地还精彩。',
  '当地的老奶奶给我编了一个花环，说戴上会好运。',
  '一个人旅行最大的好处就是想走就走想停就停。',
  '山里的夜晚真的太黑了，抬头看星星特别清楚。',
  '漂流真的太刺激了，全身湿透了但是笑了两个小时。',
  '这个地方藏得太深了，导航都找不到，问了好几个村民才到。',
  '在这里我学会了什么叫慢生活。',
  '想在这个地方定居了，空气好物价低人又少。',
  '旁边坐了一桌当地人，听他们聊天虽然听不懂但是很有趣。',
  '这条徒步路线太美了，但是建议没有运动基础的人慎重。',
  '从一个观景台到另一个观景台，每走一步都觉得不可思议。',
  '在湖上划船的时候感觉自己和大自然融为一体了。',
  '这边的樱桃又大又甜，十块钱三斤吃到爽。',
  '博物馆逛了三个小时还是意犹未尽。',
  '清晨的集市最有烟火气，各种没见过的东西。',
  '订了一家网红民宿，结果比照片还好看。',
  '雨季来也有雨季的美，云雾缭绕像仙境。',
  '租了一辆小电驴在岛上乱转，自由的感觉真好。',
  '后悔没多请两天假，完全不想回去上班了。',
  '这里的建筑风格太有特色了，每栋房子都值得拍。',
  '在山顶等了一个小时云海才散开，看到的那一刻差点哭了。',
  '带上爸妈一起来了，他们比我还兴奋。',
  '沿着溪流走了三个小时，水声一直在耳边特别解压。',
  '打卡了当地排名第一的餐厅，果然名不虚传。',
  '这边的鲜花开得正好，整个山谷都是花香味。',
  '在栈道上走着走着突然跑出来一只小松鼠。',
  '湖水绿得像翡翠一样，不敢相信自己的眼睛。',
  '坐了生平第一次热气球，高空看下面的田园太震撼了。',
  '傍晚的风吹着特别舒服，在河边坐到了天黑。',
  '走累了就在路边买了一个椰子，坐在树荫下歇脚。',
  '在这座桥上拍了半个小时的照片，每个角度都好看。',
  '这个季节来刚刚好，避开了人潮又能看到最美的风景。',
  '爬了一个小时的山去看一个瀑布，看到的时候觉得值得了。',
  '这边的人生活节奏好慢，感觉时间都变慢了。',
  '坐了村里的拖拉机上山，比过山车还刺激。',
  '一个被山水包围的小县城，安静得让人不想说话。',
  '看到一群骑行的大爷大妈，希望我到了那个年纪也能这么酷。',
  '山泉水洗了一把脸，冰凉冰凉的整个人都清醒了。',
  '这个角度的照片我拍了一百张，每一张都舍不得删。',
  '在古村里的石板路上走了一上午，时光仿佛倒流了。',
  '这里的日出和日落都很美，但是日出更难爬起来看。',
  '坐索道上山的时候有点恐高，但是上面的风景值得。',
  '到了之后发现和想象中不太一样，但是惊喜更多。',
  '在这条路上开车简直就是视觉享受，两边全是美景。',
  '遇到了一只自来熟的流浪狗，陪我们走了一路。',
  '这个小镇太适合养老了，空气清新物价感人。',
  '看了一场当地的民俗表演，虽然看不太懂但是氛围很好。',
  '这里的海是渐变色的，从浅蓝到深蓝美到窒息。',
  '在桥上看日落的人好多，大家都被同一个画面感动了。',
  '第一次尝试了跳伞，在空中看到的海岸线太美了。',
  '路边的野花开了满满一山坡，紫色的超级好看。',
  '在这个地方我觉得自己说话都变温柔了。',
  '自己一个人背着包走了四天，发现我比想象中厉害。',
  '每天早上迎着阳光吃早餐，这种生活我可以过一辈子。',
  '爬山出了一身汗，到山顶吹风的那一刻太爽了。',
  '当地的一个大叔给我们讲了这个地方的历史，比导游讲的精彩多了。',
  '在江边骑车的傍晚，耳机里放着喜欢的歌，一切都刚刚好。',
  '第一次见到这么大的古树，要好几个人才能合抱。',
  '在这个地方感觉手机变得不重要了，眼睛看到的才是最好的。',
  '雨天里撑着一把伞走在老街上，感觉自己像在拍电影。',
  '这里的云离得好近，感觉伸手就能抓到。',
  '在缆车上看到山下的房子像积木一样，特别可爱。',
  '和小伙伴们一起出来玩，笑到肚子疼。',
  '这边的水果又便宜又新鲜，实现了水果自由。',
  '在这个地方住了三天，每天睡到自然醒然后出去溜达。',
  '在海边等日落的时候，看到了一对新人在拍婚纱照，太浪漫了。',
  '山上的雾气很大，能见度不到十米，但是有一种朦胧美。',
  '从山上流下来的泉水冰凉刺骨，但喝起来特别甜。',
  '为了拍一张没有人的照片，我在那里站了二十分钟。',
  '在这个地方我学会了放慢脚步。',
  '登顶的那一刻觉得前面的路都值了。',
  '在湖边的长椅上坐了一下午，看云卷云舒。',
  '离开的时候回头看了好几眼，下次还要来。',
  '这条山路十八弯，坐车坐得有点晕但风景是真的好。',
  '这里的星空美到让人想哭，用肉眼就能看到银河。',
  '和小伙伴一起在民宿烧烤，自己动手丰衣足食。',
  '在古镇里发现了一家唱片店，淘到了几张喜欢的黑胶。',
  '晨跑的时候看到了雾气还没散开的湖面，像仙境一样。',
  '饿了就在路边买了个烧饼，外酥里嫩太好吃了。',
  '一个人坐在山顶听了两个小时的歌，感觉整个世界都是我的。',
  '到的时候正好赶上了一场当地的节日，太幸运了。',
  '走了很多路，看了很多风景，认识了很多有趣的人。',
  '在阳台上喝着咖啡看着远处的山，这样的早晨我可以天天过。',
  '夕阳把整个湖面染成了金色，美得不真实。',
  '这里的东西太好吃了，我胖了三斤才回家。',
  '在观景台等日落的时候风很大，但是看到晚霞的那一刻值了。',
  '这个地方超出预期太多，本来没抱太大希望的。',
  '下着小雨爬山也别有一番感觉，空气特别清新。',
  '在村里和几个老人家聊了一下午的天，学到了很多。',
  '被朋友强行拉来的，结果发现真香。',
  '在溪边泡了一下午的脚，水凉凉的特别舒服。',
  '这里的石阶长满了青苔，走起来要很小心但是很有味道。',
  '晚上在民宿的院子里喝酒聊天看星星，太惬意了。',
  '我终于亲眼看到了课本上说的那个地方。',
  '虽然来了很多次，但是每次都有新的发现。',
  '在崖边站了一会儿，腿都软了但是风景真的绝了。',
  '走到一半下起了大雨，但是雨后的彩虹让一切都值了。',
  '这个地方的语言虽然听不懂，但是当地人的笑容是通用的。',
  '在栈道上走的时候旁边就是悬崖，每一步都心跳加速。',
  '喜欢这种没有太多商业化的地方，保留了原来的样子。',
  '在路上遇到了几个骑行的哥们，互相竖了个大拇指。',
  '在这里拍的照片被朋友问是不是在国外。',
  '在湖边看了一整天的水波荡漾，什么烦恼都没有了。'
];

interface UserData {
  nickname: string;
  avatarImage: string;
  fc: number;
  fg: number;
}

const USERS: UserData[] = [
  { nickname: 'alex', avatarImage: 'avatar2', fc: 128, fg: 86 },
  { nickname: 'bella', avatarImage: 'avatar3', fc: 342, fg: 156 },
  { nickname: 'chris', avatarImage: 'avatar4', fc: 89, fg: 42 },
  { nickname: 'diana', avatarImage: 'avatar5', fc: 567, fg: 234 },
  { nickname: 'emma', avatarImage: 'avatar6', fc: 234, fg: 112 },
  { nickname: 'frank', avatarImage: 'avatar7', fc: 76, fg: 34 },
  { nickname: 'grace', avatarImage: 'avatar8', fc: 891, fg: 345 },
  { nickname: 'henry', avatarImage: 'avatar9', fc: 45, fg: 23 },
  { nickname: 'iris', avatarImage: 'avatar10', fc: 678, fg: 267 },
  { nickname: 'jack', avatarImage: 'avatar11', fc: 156, fg: 78 },
  { nickname: 'kate', avatarImage: 'avatar12', fc: 423, fg: 189 },
  { nickname: 'leo', avatarImage: 'avatar13', fc: 67, fg: 31 },
  { nickname: 'mia', avatarImage: 'avatar14', fc: 534, fg: 212 },
  { nickname: 'noah', avatarImage: 'avatar15', fc: 234, fg: 98 },
  { nickname: 'olivia', avatarImage: 'avatar16', fc: 345, fg: 156 },
  { nickname: 'peter', avatarImage: 'avatar17', fc: 89, fg: 45 },
  { nickname: 'quin', avatarImage: 'avatar18', fc: 456, fg: 201 },
  { nickname: 'rose', avatarImage: 'avatar19', fc: 234, fg: 123 },
  { nickname: 'sam', avatarImage: 'avatar20', fc: 678, fg: 289 },
  { nickname: 'tina', avatarImage: 'avatar21', fc: 123, fg: 56 },
  { nickname: 'ulla', avatarImage: 'avatar22', fc: 345, fg: 167 },
  { nickname: 'vince', avatarImage: 'avatar23', fc: 89, fg: 34 },
  { nickname: 'wade', avatarImage: 'avatar24', fc: 567, fg: 234 },
  { nickname: 'xena', avatarImage: 'avatar25', fc: 234, fg: 112 },
  { nickname: 'yuki', avatarImage: 'avatar26', fc: 456, fg: 198 },
  { nickname: 'zoe', avatarImage: 'avatar27', fc: 123, fg: 67 },
  { nickname: 'amir', avatarImage: 'avatar28', fc: 345, fg: 156 },
  { nickname: 'blake', avatarImage: 'avatar29', fc: 78, fg: 34 },
  { nickname: 'clara', avatarImage: 'avatar30', fc: 567, fg: 234 },
  { nickname: 'dante', avatarImage: 'avatar31', fc: 234, fg: 123 },
  { nickname: 'elise', avatarImage: 'avatar32', fc: 890, fg: 345 },
  { nickname: 'felix', avatarImage: 'avatar33', fc: 67, fg: 23 },
  { nickname: 'gina', avatarImage: 'avatar34', fc: 456, fg: 198 },
  { nickname: 'hank', avatarImage: 'avatar35', fc: 123, fg: 56 },
  { nickname: 'ivy', avatarImage: 'avatar36', fc: 789, fg: 312 },
  { nickname: 'jade', avatarImage: 'avatar37', fc: 234, fg: 98 },
  { nickname: 'kurt', avatarImage: 'avatar38', fc: 56, fg: 23 },
  { nickname: 'luna', avatarImage: 'avatar39', fc: 345, fg: 156 },
  { nickname: 'max', avatarImage: 'avatar40', fc: 678, fg: 267 },
  { nickname: 'nina', avatarImage: 'avatar41', fc: 123, fg: 67 },
  { nickname: 'otto', avatarImage: 'avatar42', fc: 234, fg: 112 },
  { nickname: 'paige', avatarImage: 'avatar43', fc: 456, fg: 189 },
  { nickname: 'rex', avatarImage: 'avatar44', fc: 89, fg: 34 },
  { nickname: 'sasha', avatarImage: 'avatar45', fc: 345, fg: 156 },
  { nickname: 'troy', avatarImage: 'avatar46', fc: 567, fg: 234 },
  { nickname: 'una', avatarImage: 'avatar47', fc: 123, fg: 56 },
  { nickname: 'veda', avatarImage: 'avatar48', fc: 234, fg: 98 },
  { nickname: 'wren', avatarImage: 'avatar49', fc: 456, fg: 189 },
  { nickname: 'yara', avatarImage: 'avatar50', fc: 678, fg: 267 },
  { nickname: 'zack', avatarImage: 'avatar51', fc: 89, fg: 34 },
  { nickname: 'asha', avatarImage: 'avatar52', fc: 345, fg: 156 },
  { nickname: 'brody', avatarImage: 'avatar53', fc: 123, fg: 56 },
  { nickname: 'cora', avatarImage: 'avatar54', fc: 234, fg: 112 },
  { nickname: 'dean', avatarImage: 'avatar55', fc: 345, fg: 167 },
  { nickname: 'dean', avatarImage: 'avatar55', fc: 345, fg: 167 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 },
  { nickname: '23207317', avatarImage: 'avatar1', fc: 186, fg: 93 }
];

let currentIndex: number = 0;

function getNextSpot(): SpotData {
  const spot = SPOTS_FOR_300[currentIndex];
  currentIndex++;
  return spot;
}

function randInt(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}

function randomPick<T>(arr: T[]): T {
  return arr[Math.floor(Math.random() * arr.length)];
}

function formatDate(date: Date): string {
  const y = date.getFullYear();
  const m = String(date.getMonth() + 1).padStart(2, '0');
  const d = String(date.getDate()).padStart(2, '0');
  const h = String(date.getHours()).padStart(2, '0');
  const min = String(date.getMinutes()).padStart(2, '0');
  return `${y}-${m}-${d} ${h}:${min}`;
}

// ========== 数据库定义 ==========

export interface DiaryRecord {
  id: number;
  title: string;
  content: string;
  imageUri: string;
  location: string;
  date: string;
  publishNickname: string;
  publishTime: number;
}

// ArkTS 不支持 Omit<> 工具类型，手动定义插入参数类型
export interface InsertDiaryParams {
  title: string;
  content: string;
  imageUri: string;
  location: string;
  date: string;
  publishNickname: string;
  publishTime: number;
}

export class DiaryDB {
  private store: relationalStore.RdbStore | null = null;
  private tableName = 'DIARY_TABLE';

  // 初始化数据库
  async initDB(context: Context) {
    const STORE_CONFIG: relationalStore.StoreConfig = {
      name: 'VistaDiary.db',
      securityLevel: relationalStore.SecurityLevel.S1
    };

    // 先删除旧表（开发阶段方便重建）
    const SQL_DROP_TABLE = `DROP TABLE IF EXISTS ${this.tableName}`;

    // 创建新表（含 publishNickname 和 publishTime）
    const SQL_CREATE_TABLE = `CREATE TABLE IF NOT EXISTS ${this.tableName} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL DEFAULT '',
        content TEXT DEFAULT '',
        imageUri TEXT DEFAULT '',
        location TEXT DEFAULT '',
        date TEXT DEFAULT '',
        publishNickname TEXT NOT NULL DEFAULT '',
        publishTime INTEGER NOT NULL DEFAULT 0
      )`;

    try {
      this.store = await relationalStore.getRdbStore(context, STORE_CONFIG);
      await this.store.executeSql(SQL_DROP_TABLE);
      await this.store.executeSql(SQL_CREATE_TABLE);
      console.info('数据库初始化成功（表已重建）');
      // 初始化完成后自动插入模拟数据
      await this.ensureMockData();
    } catch (err) {
      console.error('数据库初始化失败', JSON.stringify(err));
    }
  }

  // ---------- 模拟数据 ----------

  async ensureMockData() {
    if (!this.store) return;
    // 检查是否已有数据
    let countPred = new relationalStore.RdbPredicates(this.tableName);
    let countRs = await this.store.query(countPred);
    let count = countRs.rowCount;
    countRs.close();
    if (count > 0) return;

    // 重置取数器（每次重启重新打乱顺序）
    // Fisher-Yates 洗牌 SPOTS_FOR_300
    for (let i = SPOTS_FOR_300.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      const temp = SPOTS_FOR_300[i];
      SPOTS_FOR_300[i] = SPOTS_FOR_300[j];
      SPOTS_FOR_300[j] = temp;
    }
    currentIndex = 0;

    // 生成 300 条模拟数据
    const recordCount = 130;
    const now = Date.now();
    const THIRTY_DAYS_MS = 30 * 24 * 60 * 60 * 1000;

    for (let i = 0; i < recordCount; i++) {
      const user = USERS[i % USERS.length];
      const spot = getNextSpot();
      const randomTime = now - randInt(0, THIRTY_DAYS_MS);
      const dateObj = new Date(randomTime);

      const valueBucket: relationalStore.ValuesBucket = {
        'title': spot.title,
        'content': randomPick(MOCK_CONTENTS),
        'imageUri': 'view' + (i + 1),
        'location': spot.location,
        'date': formatDate(dateObj),
        'publishNickname': user.nickname,
        'publishTime': randomTime
      };
      await this.store.insert(this.tableName, valueBucket);
    }
    console.info(`模拟数据插入完成：${recordCount} 条`);
  }

  // ---------- 插入数据 ----------

  async insertDiary(diary: InsertDiaryParams) {
    if (!this.store) return;
    const valueBucket: relationalStore.ValuesBucket = {
      'title': diary.title,
      'content': diary.content,
      'imageUri': diary.imageUri,
      'location': diary.location,
      'date': diary.date,
      'publishNickname': diary.publishNickname,
      'publishTime': diary.publishTime
    };
    return await this.store.insert(this.tableName, valueBucket);
  }

  // ---------- 随机取 N 条（首页初始加载） ----------

  async getRandomRecords(count: number): Promise<DiaryRecord[]> {
    if (!this.store) return [];
    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.notEqualTo('publishNickname', '23207317');
    predicates.orderByAsc('id');
    let resultSet = await this.store.query(predicates);
    let all: DiaryRecord[] = [];
    while (resultSet.goToNextRow()) {
      all.push(this.rowToRecord(resultSet));
    }
    resultSet.close();
    // Fisher-Yates 洗牌（用临时变量避免解构赋值）
    for (let i = all.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      const temp = all[i];
      all[i] = all[j];
      all[j] = temp;
    }
    return all.slice(0, Math.min(count, all.length));
  }

  // ---------- 按 ID 顺序取未看过的 N 条（下拉刷新） ----------

  async getNextRecords(excludeIds: number[], count: number): Promise<DiaryRecord[]> {
    if (!this.store) return [];
    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.notEqualTo('publishNickname', '23207317');
    predicates.orderByAsc('id');
    let resultSet = await this.store.query(predicates);
    let results: DiaryRecord[] = [];
    while (resultSet.goToNextRow() && results.length < count) {
      let id = resultSet.getLong(resultSet.getColumnIndex('id'));
      if (!excludeIds.includes(id)) {
        results.push(this.rowToRecord(resultSet));
      }
    }
    resultSet.close();
    return results;
  }

  // ---------- 删除数据 ----------

  async deleteDiary(id: number): Promise<void> {
    if (!this.store) return;
    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.equalTo('id', id);
    await this.store.delete(predicates);
  }

  // ---------- 更新数据 ----------

  async updateDiary(id: number, diary: InsertDiaryParams): Promise<void> {
    if (!this.store) return;
    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.equalTo('id', id);
    const valueBucket: relationalStore.ValuesBucket = {
      'title': diary.title,
      'content': diary.content,
      'imageUri': diary.imageUri,
      'location': diary.location,
      'date': diary.date,
      'publishNickname': diary.publishNickname,
      'publishTime': diary.publishTime
    };
    await this.store.update(valueBucket, predicates);
  }

  // ---------- 按昵称查询所有帖子 ----------

  async getRecordsByNickname(nickname: string, limit: number): Promise<DiaryRecord[]> {
    if (!this.store) return [];
    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.equalTo('publishNickname', nickname);
    predicates.orderByDesc('publishTime');
    predicates.limitAs(limit);
    let resultSet = await this.store.query(predicates);
    let results: DiaryRecord[] = [];
    while (resultSet.goToNextRow()) {
      results.push(this.rowToRecord(resultSet));
    }
    resultSet.close();
    return results;
  }

  // ---------- 搜索（按标题、地点、昵称前缀匹配） ----------

  async searchRecords(keyword: string, limit: number): Promise<DiaryRecord[]> {
    if (!this.store || keyword === '') return [];

    let predicates = new relationalStore.RdbPredicates(this.tableName);
    predicates.like('title', keyword + '%');
    predicates.or();
    predicates.like('location', keyword + '%');
    predicates.or();
    predicates.like('publishNickname', keyword + '%');
    predicates.orderByDesc('publishTime');
    predicates.limitAs(limit);
    let resultSet = await this.store.query(predicates);
    let results: DiaryRecord[] = [];
    while (resultSet.goToNextRow()) {
      results.push(this.rowToRecord(resultSet));
    }
    resultSet.close();
    return results;
  }

  // ---------- 工具方法 ----------

  private rowToRecord(rs: relationalStore.ResultSet): DiaryRecord {
    return {
      id: rs.getLong(rs.getColumnIndex('id')),
      title: rs.getString(rs.getColumnIndex('title')),
      content: rs.getString(rs.getColumnIndex('content')),
      imageUri: rs.getString(rs.getColumnIndex('imageUri')),
      location: rs.getString(rs.getColumnIndex('location')),
      date: rs.getString(rs.getColumnIndex('date')),
      publishNickname: rs.getString(rs.getColumnIndex('publishNickname')),
      publishTime: rs.getLong(rs.getColumnIndex('publishTime'))
    };
  }
}

// 导出全局唯一的数据库实例
export const diaryDB = new DiaryDB();

// 用户头像查找表
export const USER_MAP: Record<string, string> = {};
for (let u of USERS) {
  USER_MAP[u.nickname] = u.avatarImage;
}
USER_MAP['23207317'] = 'avatar1';

export function getAvatar(nickname: string): Resource {
  let av = USER_MAP[nickname];
  if (!av) { av = 'avatar1'; }
  return $r('app.media.' + av);
}