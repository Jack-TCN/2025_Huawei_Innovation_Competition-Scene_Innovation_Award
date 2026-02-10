import { PersistenceV2 } from "@kit.ArkUI"


@ObservedV2
export class SystemOptions{
  @Trace firstStart:boolean = true

  @Monitor('firstStart')
  dataUpdate(){
    PersistenceV2.save('SystemOptions')
  }
}