import { huanying } from './huanying';
import { xuanze } from './xuanze';
import { name1 } from './name1';
import { tuijian } from './tuijian';
import { qianming } from './qianming';
import { Index } from '../Index';
import { SystemOptions } from '../../model/SystemOptions';
import { PersistenceV2 } from '@kit.ArkUI';

@Entry
@ComponentV2
export struct StartPageIndex {
  @Local pageInfos: NavPathStack = new NavPathStack();
  // 用户设置项
  @Local option_system: SystemOptions =
    PersistenceV2.connect(SystemOptions, 'SystemOptions', () => new SystemOptions())!

  @Builder
  PagesMap(name: string) {
    if (name === 'huanying') {
      huanying()
    } else if (name === 'xuanze') {
      xuanze()
    } else if (name === 'name1') {
      name1()
    } else if (name === 'tuijian') {
      tuijian()
    } else if (name === 'qianming') {
      qianming()
    } else if (name === '神来') {
      Index()
    }
  }

  aboutToAppear(): void {
    if (this.option_system.firstStart) {
      this.pageInfos.pushPath({ name: 'huanying' }, false)

    } else {
      this.pageInfos.pushPath({ name: '神来' }, false)

    }
  }

  build() {
    Navigation(this.pageInfos) {
    }
    .width('100%')
    .height('100%')
    .mode(NavigationMode.Stack)
    .navDestination(this.PagesMap)
  }
}