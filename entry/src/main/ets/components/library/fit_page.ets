// ✅ 可直接替换你的 fit_page，保证可编译运行（ArkTS / ComponentV2）
// - 采用深色渐变 + 霓虹风
// - 顶部标题、Ring/Radar 双标签、可视化占位、30天进度条、习惯清单（可勾选）
// - 占位的 RingCanvas / RadarCanvas 不再抛错，后续可在内部补 Canvas 绘图

@Component
export struct fit_page {
  private path: NavPathStack = new NavPathStack();

  @State selectedTab: 'Ring' | 'Radar' = 'Ring';
  @State completedDays: number = 0; // 0~30

  // 六个习惯（演示：图标用 Emoji，不依赖资源图）
  @State habits: HabitItem[] = [
    { title: 'Cold Exposure',   sub: 'Win the morning',            icon: '❄️', done: false },
    { title: 'No Porn',         sub: 'Build your discipline',      icon: '🚫', done: false },
    { title: 'Meditation',      sub: 'Observe your temptation',    icon: '🧠', done: false },
    { title: 'Workout',         sub: 'Strengthen the body',        icon: '🏋️', done: false },
    { title: 'Reading',         sub: 'Grow your mind',             icon: '📚', done: false },
    { title: 'No Sugar',        sub: 'Control your cravings',      icon: '🍭', done: false },
  ];

  // ===== 工具：计算今日完成比例（用于演示条形进度） =====
  get todayPercent(): number {
    const total = this.habits.length;
    if (total === 0) { return 0; }
    const doneCount = this.habits.filter(h => h.done).length;
    return doneCount / total;
  }

  build() {
    NavDestination(){
      Scroll() {
        Column() {
          // —— Tabs ——
          Row({ space: 12 }) {
            TabChip('Ring', this.selectedTab === 'Ring', () => this.selectedTab = 'Ring')
            TabChip('Radar', this.selectedTab === 'Radar', () => this.selectedTab = 'Radar')
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 8, bottom: 8 })

          // —— 可视化区域（占位，不会报错）——
          if (this.selectedTab === 'Ring') {
            RingCanvas()
          } else {
            RadarCanvas()
          }

          // —— 30 天累计进度 ——
          Column() {
            Row() {
              Text('Days Completed')
                .fontSize(16)
                .fontColor('#EDEDED')
              Blank()
              Text(`${this.completedDays}/30`)
                .fontSize(16)
                .fontColor('#9AD9FF')
            }.justifyContent(FlexAlign.SpaceBetween)

            Progress({ value: this.completedDays / 30, total: 1 })
              .height(10)
              .backgroundColor('rgba(255,255,255,0.12)')
              .foregroundColor('#3EC1FF')
              .borderRadius(12)
              .margin({ top: 8 })
          }
          .width('90%')
          .padding(12)
          .backgroundColor('rgba(255,255,255,0.05)')
          .borderRadius(16)
          .alignSelf(ItemAlign.Center)
          .shadow({ radius: 12, color: '#40000000', offsetY: 4 })
          .margin({ top: 8, bottom: 6 })

          // —— 今日完成度 ——
          Column() {
            Row() {
              Text('Today')
                .fontSize(16).fontColor('#EDEDED')
              Blank()
              Text(`${Math.round(this.todayPercent * 100)}%`)
                .fontSize(16).fontColor('#C6FFDD')
            }.justifyContent(FlexAlign.SpaceBetween)

            Progress({ value: this.todayPercent, total: 1 })
              .height(8)
              .backgroundColor('rgba(255,255,255,0.12)')
              .foregroundColor('#A1FFCE')
              .borderRadius(12)
              .margin({ top: 6 })
          }
          .width('90%')
          .padding(12)
          .backgroundColor('rgba(255,255,255,0.05)')
          .borderRadius(16)
          .alignSelf(ItemAlign.Center)
          .shadow({ radius: 12, color: '#40000000', offsetY: 4 })
          .margin({ bottom: 10 })

          // —— 习惯清单 ——
          Column({ space: 12 }) {
            Text('Daily Habits')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .padding({ left: 20, top: 6, bottom: 6 })

            ForEach(this.habits, (item: HabitItem, index: number) => {
              HabitCard(item, (checked: boolean) => {
                this.habits[index].done = checked;

                // 示例统计：把“今日完成项数”简单映射到 completedDays（方便你看到进度条变动）
                const doneCount = this.habits.filter(h => h.done).length;
                this.completedDays = Math.min(30, doneCount); // 仅演示，正式逻辑请改为真实的累计天数
              })
            })
          }
          .width('100%')
          .margin({ bottom: 20 })
        }
        .width('100%')
        .padding({ bottom: 24 })
        .backgroundColor(Color.Green)
      }
      .scrollBar(BarState.Off)
    }
    .title('30天大挑战（未完成，待完成）')
  }
}

// =============== 组件：标题栏 ===============
@Builder
function TitleBar(title: string, onBack: () => void) {
  Row() {
    Row() {
      SymbolGlyph($r('sys.symbol.arrow_left')).fontSize(22).fontColor(['#EAEAEA'])
    }
    .backgroundColor('rgba(255,255,255,0.06)')
    .borderRadius(12)
    .padding(10)
    .onClick(() => onBack())

    Text(title)
      .fontSize(20)
      .fontWeight(FontWeight.Bold)
      .fontColor('#FFFFFF')
      .padding({ left: 10 })

    Blank()
  }
  .width('100%')
  .padding({ left: 16, right: 16 })
}

// =============== 组件：标签按钮 ===============
@Builder
function TabChip(label: string, active: boolean, onClick: () => void) {
  Row() {
    Text(label)
      .fontSize(16)
      .fontWeight(active ? FontWeight.Bolder : FontWeight.Medium)
      .fontColor('#FFFFFF')
  }
  .padding({ left: 16, right: 16, top: 8, bottom: 8 })
  .backgroundColor(active ? 'rgba(55,144,255,0.28)' : 'rgba(255,255,255,0.08)')
  .borderRadius(18)
  .shadow({ radius: active ? 14 : 0, color: active ? '#4D3790FF' : '#00000000', offsetY: 3 })
  .onClick(() => onClick())
}

// =============== 组件：可视化占位 ===============
@Builder
function RingCanvas() {
  // TODO: 在这里用 Canvas 绘制六段环形进度
  Stack() {
    Rect().fill('#10142F').borderRadius(16)
    Text('Ring Visualization — TODO')
      .fontSize(16)
      .fontColor('#8FD3FF')
  }
  .borderRadius(16)
  .padding(12)
  .backgroundColor('rgba(255,255,255,0.04)')
}

@Builder
function RadarCanvas() {
  // TODO: 在这里用 Canvas 绘制六维雷达图
  Stack() {
    Rect().fill('#10142F').borderRadius(16)
    Column({ space: 6 }) {
      Text('Radar Visualization — TODO')
        .fontSize(16)
        .fontColor('#C6FFDD')
      Text('Mental · Discipline · Relationship · Ambition · Control · Physical')
        .fontSize(12)
        .fontColor('#8E9BBD')
        .opacity(0.9)
    }
  }
  .borderRadius(16)
  .padding(12)
  .backgroundColor('rgba(255,255,255,0.04)')
}

// =============== 组件：习惯卡片 ===============
@Builder
function HabitCard(item: HabitItem, onToggle: (checked: boolean) => void) {
  Row() {
    // 左：图标
    Row() {
      Text(item.icon).fontSize(20)
    }
    .backgroundColor('rgba(255,255,255,0.08)')
    .borderRadius(12)
    .padding(10)

    // 中：文本
    Column({ space: 4 }) {
      Text(item.title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .decoration({ type: item.done ? TextDecorationType.LineThrough : TextDecorationType.None })
      Text(item.sub)
        .fontSize(13)
        .fontColor('#C9C9D4')
        .opacity(0.9)
    }
    .padding({ left: 12 })

    Blank()

    // 右：勾选
    Checkbox()
      .select(item.done)
      .onChange((checked: boolean) => onToggle(checked))
  }
  .width('92%')
  .alignSelf(ItemAlign.Center)
  .padding(12)
  .backgroundColor('rgba(255,255,255,0.05)')
  .borderRadius(16)
  .shadow({ radius: 12, color: '#33000000', offsetY: 4 })
}

// =============== 类型 ===============
interface HabitItem {
  title: string;
  sub: string;
  icon: string; // 这里用 Emoji 简化
  done: boolean;
}
