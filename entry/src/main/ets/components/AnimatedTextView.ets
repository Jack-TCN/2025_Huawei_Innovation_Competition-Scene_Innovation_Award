import { runVibration, stopVibrationSmart } from '../utils/runVibration'

@Component
export struct AnimatedTextView {
  // 引用4中的状态管理思想
  @State private currentText: string = ''
  @State private textIndex: number = 0
  @State private currentDelay: number = 220 // 初始200ms间隔
  private readonly SPEED_FACTOR: number = 0.8 // 每次加速系数
  private readonly MIN_DELAY: number = 35 // 最小间隔50ms
  private charIndex: number = 0
    // 处理过程示例：
  // 9字符文本：
  // 0-7（首行8字符） → 第8字符为索引7 → 不换行
  // 索引8为最后一个字符 → 禁止换行

  // 10字符文本：
  // 首行0-7 → 索引7时换行
  // 第二行8-9 → 索引9为末尾不换行
  private textList: string[] = [
    '发射有害健康 易演变成小鸟',
    '更好的你 正在未来等着与你相遇',
    '切勿虚耗自身潜能'
  ]

  // 定时器相关（模拟引用4中的事件处理）
  private timerID: number | null = null
  private readonly CHAR_DELAY: number = 200 // 字符间隔200ms
  aboutToAppear() {
    this.running = true               // ★
    this.startAnimation() // 添加组件挂载时自动启动
  }
  private running: boolean = false   // ★ 新增
  aboutToDisappear() {
    this.running = false              // ★
    if (this.timerID) clearTimeout(this.timerID)
    this.timerID = null
  }

  startAnimation() {
    const animate = () => {

      // ★ 逃生阀1：组件不再运行就立即退出，不再触发 runVibration/续定时器
      if (!this.running) return

      // ★ 逃生阀2：若外部清了 timerID（onDisAppear），也立即退出
      if (this.timerID === null) return



      if (this.charIndex < this.textList[this.textIndex].length) {
        // 字符显示与震动逻辑
        this.currentText += this.textList[this.textIndex].charAt(this.charIndex)
        this.charIndex++
        runVibration(1)

        // // 换行控制（每9字符换行）
        // if (this.charIndex % 9 === 0) {
        //   this.currentText += '\n'
        // }
        const LINE_MAX = 10;       // 单行最大字符数
        const FIRST_LINE_MAX = 8;  // 首行最大字符数

        const totalLen = this.textList[this.textIndex].length

        const shouldLineBreak: boolean =
          (
            // 首行末尾：刚好到第 8 个字符
            this.charIndex === FIRST_LINE_MAX ||
              // 后续行：每满 10 个字符
              (this.charIndex > FIRST_LINE_MAX &&
                (this.charIndex - FIRST_LINE_MAX) % LINE_MAX === 0)
          ) &&
            // 严格末尾不换行：已显示数 < 总长度
            this.charIndex < totalLen

        if (shouldLineBreak) {
          this.currentText += '\n'
        }


        // 动态加速逻辑（每次减少10%间隔）
        this.currentDelay = Math.max(
          Math.floor(this.currentDelay * this.SPEED_FACTOR),
          this.MIN_DELAY
        )

        // 递归调用实现动态间隔
        this.timerID = setTimeout(animate, this.currentDelay)
      } else {
        // 段落结束处理
        clearTimeout(this.timerID!)

        setTimeout(() => {
          // 重置状态并启动下一段落
          this.currentText = ''
          this.textIndex = (this.textIndex + 1) % this.textList.length
          this.charIndex = 0
          this.currentDelay = 200 // 重置初始速度
          this.timerID = setTimeout(animate, this.currentDelay)
        }, 2500) // 段落停留时间
      }
    }
    if (!this.running) return

    // 初始化启动
    this.timerID = setTimeout(animate, this.currentDelay)
  }
  private stopPending: boolean = false

  build() {
    // Column() {
      // 引用10的背景框实现
      Column() {
        Text(this.currentText)
          .fontSize(21)
          .fontColor('#FFFFFF')
          .textAlign(TextAlign.Center)
          .textOverflow({ overflow: TextOverflow.Clip })
          .fontWeight(FontWeight.Bold)
          .maxLines(5) // 最大显示5行
          .constraintSize({ maxWidth: '90%' }) // 添加宽度约束
          .lineHeight(28) // 明确行高
          .minFontSize(18) // 防止字体缩放
      }
      // .width('80%')
      .backgroundColor('#74808080') // 灰色透明度50%
      .borderRadius(22)
      .padding(16)
      .onDisAppear(async () => {
        if (this.stopPending) return          // ★ 节流：同一时刻只停一次
        this.stopPending = true

        this.running = false
        if (this.timerID) clearTimeout(this.timerID)
        this.timerID = null

        await stopVibrationSmart()

        // 下一帧再允许 stop，避免短时间重复触发
        setTimeout(() => { this.stopPending = false }, 16)
      })


  }
}