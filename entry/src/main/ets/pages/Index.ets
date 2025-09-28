import router from '@ohos.router';

// 定义学习方向接口
interface StudyDirection {
  id: string;
  title: string;
  icon: string;  // 使用字符串类型的Unicode字符
  description: string;
  color: string;
}

// 定义页面参数接口
interface PageParams {
  directionId: string;
  directionTitle: string;
  directionDescription: string;
  directionColor: string;
}

@Entry
@Component
struct Index {
  @State studyDirections: StudyDirection[] = [
    {
      id: 'programming',
      title: '第一课',
      icon: '\u2699', // ⚙
      description: 'HarmonyOS学习与DevEco Studio环境学习安装',
      color: '#2196F3'
    },
    {
      id: 'design',
      title: '第二课',
      icon: '\u270E', // ✎
      description: '装饰器与组件',
      color: '#FF9800'
    },
    {
      id: 'data',
      title: '第三课',
      icon: '\u03A3', // Σ
      description: 'UI与布局',
      color: '#4CAF50'
    },
    {
      id: 'language',
      title: '第四课',
      icon: '\u0041', // A
      description: '动画和转场',
      color: '#9C27B0'
    },
    {
      id: 'business',
      title: '第五课',
      icon: '\u0024', // $
      description: '远程真机测试',
      color: '#F44336'
    },

  ]

  build() {
    Column() {
      // 标题区域
      Text('HarmonyNext学习方向')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .margin({ top: 20, bottom: 10 })

      Text('选择您感兴趣的学习领域')
        .fontSize(16)
        .fontColor('#666666')
        .margin({ bottom: 30 })

      // 学习方向列表
      List({ space: 12 }) {
        ForEach(this.studyDirections, (item: StudyDirection) => {
          ListItem() {
            this.buildStudyItem(item)
          }
        }, (item: StudyDirection) => item.id)
      }
      .width('100%')
      .flexGrow(1)
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder buildStudyItem(item: StudyDirection) {
    Row() {
      // 图标区域 - 使用Text显示Unicode字符
      Text(item.icon)
        .fontSize(24)
        .fontColor(item.color)
        .width(48)
        .height(48)
        .textAlign(TextAlign.Center)
        .backgroundColor('#FFFFFF')
        .borderRadius(24)

      // 文字内容区域
      Column() {
        Text(item.title)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor('#333333')
          .textAlign(TextAlign.Start)

        Text(item.description)
          .fontSize(14)
          .fontColor('#666666')
          .textAlign(TextAlign.Start)
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 16 })
      .flexGrow(1)

      // 右侧箭头 - 使用Unicode字符
      Text('\u25B6') // 黑色向右箭头
        .fontSize(16)
        .fontColor('#999999')
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .shadow({ radius: 2, color: '#1A000000', offsetX: 0, offsetY: 1 })
    .onClick(() => {
      this.navigateToDetail(item);
    })
  }

  // 跳转到详情页面
  private navigateToDetail(item: StudyDirection): void {
    const params: PageParams = {
      directionId: item.id,
      directionTitle: item.title,
      directionDescription: item.description,
      directionColor: item.color
    };

    console.info(`跳转到学习方向: ${item.title}`);

    // 使用router跳转到详情页面
    router.pushUrl({
      url: 'pages/DetailPage',
      params: params
    }).then(() => {
      console.info('页面跳转成功');
    }).catch((error: Error) => {
      console.error(`页面跳转失败: ${error.message}`);
    });
  }
}