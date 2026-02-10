import { media } from '@kit.MediaKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Component
export struct morning_page {
  private countUpTextTimerController: TextTimerController = new TextTimerController()

  @State isRunning: boolean = false
  @State isMusicPlaying: boolean = true

  // ✅ 复用同一个播放器实例，避免二次进入重缓冲
  private static sharedPlayer: media.AVPlayer | null = null
  avPlay: media.AVPlayer | null = null

  // 避免重复创建中的竞态
  private creating = false

  async aboutToAppear() {
    // 轻微延迟仅用于让首帧 UI 更顺滑；保留你的写法
    setTimeout(() => {
      this.countUpTextTimerController.start()
      this.isRunning = true
    }, 300)

    // ✅ 如果已有共享实例，直接复用并播放；否则创建一次
    if (morning_page.sharedPlayer) {
      this.avPlay = morning_page.sharedPlayer
      // 已经缓冲过：直接恢复播放更快
      this.safeResumePlay()
      return
    }

    if (this.creating) return
    this.creating = true
    try {
      const player = await media.createAVPlayer()
      this.setAVPlayerCallback(player)
      // 先赋给共享实例再设 URL，避免回调里拿不到引用
      morning_page.sharedPlayer = player
      this.avPlay = player

      // 只设置一次 URL（后续页面进出不再反复设置）
      player.url = 'https://down.ear0.com:3321/index/preview?soundid=37266&type=mp3&audio=sound.mp3&token=czovL2Rvd24uZWFyMC5jb206MzMyMS9pbmRleC9wcmV2aWV3P3NvdW5kaWQ9MzcyNjYmdHlwZT1tcDMmYXVkaW89c291bmQubXAz&sound=audio.mp3'
      // 初始化状态：回调中收到 'initialized' 会自动 prepare → play
    } catch (e) {
      console.error('创建播放器失败：', e)
    } finally {
      this.creating = false
    }
  }

  async aboutToDisappear() {
    // ❗ 不再 release，不再 stop，避免下次进入重新缓冲
    if (this.avPlay) {
      try {
        // 仅暂停，保持缓冲状态
        if (this.avPlay.state === 'playing') {
          this.avPlay.pause((err: BusinessError) => {
            if (!err) this.isMusicPlaying = false
          })
        }
      } catch (err) {
        console.error('暂停播放器失败：', err)
      }
    }

    // 计时器按你的逻辑重置
    try {
      this.countUpTextTimerController.pause()
      this.isRunning = false
    } catch {}
  }

  private safeResumePlay() {
    if (!this.avPlay) return
    // 如果已经准备好，直接播放；否则等回调走到 prepared 再播
    if (this.avPlay.state === 'paused' || this.avPlay.state === 'prepared') {
      this.avPlay.play((err: BusinessError) => {
        if (!err) this.isMusicPlaying = true
      })
    } else if (this.avPlay.state === 'playing') {
      this.isMusicPlaying = true
    }
  }

  setAVPlayerCallback(avPlayer: media.AVPlayer) {
    avPlayer.on('seekDone', (seekDoneTime: number) => {
      console.info(`AVPlayer seek succeeded, seek time is ${seekDoneTime}`)
    })

    avPlayer.on('error', (err: BusinessError) => {
      console.error(`Invoke avPlayer failed, code is ${err.code}, message is ${err.message}`)
      // 出错时重置但不立即释放共享实例，避免空引用；下次进入重新prepare
      try { avPlayer.reset() } catch {}
      this.isMusicPlaying = false
    })

    avPlayer.on('stateChange', (state: string) => {
      // console.info('stateChange ->', state)
      switch (state) {
        case 'initialized':
          // 第一次创建时走这里
          try { avPlayer.prepare() } catch {}
          break
        case 'prepared':
          // 只在首次 prepared 后自动播放；后续页面切换使用 pause/resume
          avPlayer.play((err: BusinessError) => {
            if (!err) this.isMusicPlaying = true
          })
          break
        case 'playing':
          this.isMusicPlaying = true
          break
        case 'paused':
          this.isMusicPlaying = false
          break
        case 'completed':
          // 循环播放
          try {
            avPlayer.seek(0)
            avPlayer.play()
          } catch {}
          break
      }
    })
  }

  build() {
    NavDestination() {
      Stack() {
        // 背景
        Image($r('app.media.morning'))
          .objectFit(ImageFit.Cover)
          .width('100%')
          .height('100%')

        // 半透明遮罩层
        Rect()
          .fillOpacity(0.35)
          .width('100%')
          .height('100%')

        // 内容层
        Column() {
          // 顶部标题
          Column() {
            Text('海洋自习静心厅')
              .fontSize(32)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .margin({ top: 60 })

            Text('你已经学习了')
              .fontSize(28)
              .fontWeight(FontWeight.Medium)
              .fontColor('#FFD700')
              .margin({ top: 10 })

            TextTimer({
              isCountDown: false,
              controller: this.countUpTextTimerController
            })
              .format('HH:mm:ss')
              .fontSize(26)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .margin({ top: 5 })
          }
          .width('100%')
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
          .flexGrow(1)

          // 底部控制区
          Row({ space: 40 }) {
            // 左：计时开始/暂停
            Button() {
              SymbolGlyph(this.isRunning ? $r('sys.symbol.pause') : $r('sys.symbol.play_fill'))
                .fontColor([Color.White])
                .fontSize(25)
            }
            .backgroundColor('rgba(255,255,255,0.25)')
            .borderRadius(40)
            .width(60)
            .height(60)
            .shadow({ color: '#00000088', radius: 5, offsetX: 2, offsetY: 2 })
            .onClick(() => {
              if (this.isRunning) {
                this.countUpTextTimerController.pause()
                this.isRunning = false
              } else {
                this.countUpTextTimerController.start()
                this.isRunning = true
              }
            })

            // 中：音乐播放/暂停
            Button() {
              SymbolGlyph(this.isMusicPlaying ? $r('sys.symbol.pause') : $r('sys.symbol.play_fill'))
                .fontColor([Color.Black])
                .fontSize(28)
            }
            .backgroundColor('#FFFFFF')
            .borderRadius(40)
            .width(70)
            .height(70)
            .shadow({ color: '#00000088', radius: 6, offsetX: 2, offsetY: 2 })
            .onClick(() => {
              if (!this.avPlay) return
              if (this.avPlay.state === 'playing') {
                this.avPlay.pause((err: BusinessError) => {
                  if (!err) this.isMusicPlaying = false
                })
              } else {
                this.avPlay.play((err: BusinessError) => {
                  if (!err) this.isMusicPlaying = true
                })
              }
            })

            // 右：重置计时
            Button() {
              SymbolGlyph($r('sys.symbol.xmark'))
                .fontColor([Color.White])
                .fontSize(24)
            }
            .backgroundColor('rgba(255,255,255,0.25)')
            .borderRadius(40)
            .width(60)
            .height(60)
            .shadow({ color: '#00000088', radius: 5, offsetX: 2, offsetY: 2 })
            .onClick(() => {
              this.countUpTextTimerController.reset()
              this.isRunning = false
            })
          }
          .justifyContent(FlexAlign.Center)
          .margin({ bottom: 80 })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#000000')
    }
    .title('放松一刻：海的声音')
  }
}
