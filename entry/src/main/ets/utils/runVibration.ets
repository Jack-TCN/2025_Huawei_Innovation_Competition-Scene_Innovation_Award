import { vibrator } from '@kit.SensorServiceKit';
import { BusinessError } from '@kit.BasicServicesKit';

const TAG: string = '[runVibration]';

/**
 * 触发设备震动
 * @param count - 震动次数，默认 1 次
 * @description
 * 1. 使用系统预置的“haptic.clock.timer”震动效果，适用于短时轻提醒场景。
 * 2. 调用前需确保已在 module.json5 中声明 ohos.permission.VIBRATE 权限。
 * 3. 方法内部已统一捕获异常，外部无需再 try-catch。
 * 4. 震动完成或失败均会通过日志输出结果，方便调试。
 * @example
 * // 默认震动 1 次
 * runVibration();
 *
 * // 连续震动 3 次
 * runVibration(3);
 */
export function runVibration(count = 1 ) {
  try {
    vibrator.startVibration({
      type: 'preset',
      effectId: 'haptic.effect.hard',
      count: count,
    }, {
      id: 0,
      usage: 'simulateReality'
    }, (error: BusinessError) => {
      if (error) {
        console.error(`Failed to start vibration. Code: ${error.code}, message: ${error.message}`);
        return;
      }
      console.info('Succeed in starting vibration');
    });
  } catch (err) {
    let e: BusinessError = err as BusinessError;
    console.error(`An unexpected error occurred. Code: ${e.code}, message: ${e.message}`);
  }
}

// 推荐：按 PRESET 模式停止；若设备忙(常见 14600101)稍等一帧重试；最后兜底“停全部”
export async function stopVibrationSmart(): Promise<void> {
  // 1) 先按 PRESET 停
  const stopPresetOnce = (): Promise<void> =>
  new Promise<void>((resolve) => {
    vibrator.stopVibration(
      vibrator.VibratorStopMode.VIBRATOR_STOP_MODE_PRESET,
      (err: BusinessError) => {
        if (err) {
          console.error(`[runVibration] stop PRESET failed code=${err.code}, msg=${err.message}`)
        }
        resolve()
      }
    )
  })

  await stopPresetOnce()

  // 2) 如果是“设备操作失败/忙”，等一帧再试一次（很多机型这样就能停）
  // 提示：不同 ROM 错误码含义略有差异，这里只做“再试一次”的温和处理
  await sleep(16)
  await stopPresetOnce()

  // 3) 兜底：部分版本支持无参 stop（停全部模式），用回调式以兼容
  await new Promise<void>((resolve) => {
    try {
      // 无参 stop（若版本不支持，会抛/回调错误，但不影响流程）

      vibrator.stopVibration((err: BusinessError) => {
        if (err) {
          console.error(`[runVibration] stop ALL failed code=${err.code}, msg=${err.message}`)
        }
        resolve()
      })
    } catch {
      resolve()
    }
  })
}

// utils/sleep.ts
export function sleep(ms: number): Promise<void> {
  // ArkTS 要显式 Promise<void>，避免推断告警
  return new Promise<void>((resolve) => {
    // ArkUI setTimeout(handler, delay) 返回 number
    setTimeout(resolve, Math.max(0, Math.floor(ms)))
  })
}
