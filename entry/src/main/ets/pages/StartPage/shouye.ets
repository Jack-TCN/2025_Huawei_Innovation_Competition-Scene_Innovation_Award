import { it } from '@ohos/hypium';
import type{BusinessError} from '@kit.BasicServicesKit';

interface TimeTable {
  title:string;
  projects:string[]
}
@ComponentV2

export  struct shouye{
  @Local listData: TimeTable[] =[
    {
      title:'Mental',
      projects:['Feeling unmotivated','Lack of ambition to pursue goals','Difficulty concentrating','Poor memory or brain fog','General anxiety']
    },
    {
      title:'Physical',
      projects:['Tiredness and lethargy','Low sex drive or desire','Weak erections without porn']
    },
    {
      title:'Social',
      projects:['Low self-confidence','Feeling unattractive or unworthy of love','Unsuccessful or unenjoyable sex','Reduced desire to socialize']
    },
  ];
  @Builder
  itemHead(text:string){
    Text(text)
      .textAlign(TextAlign.Center)
      .fontSize($r('sys.float.Body_L'))
      .backgroundColor($r('sys.color.comp_background_emphasize'))
      .fontColor($r('sys.color.font_on_primary'))
      .width('100%')
      .height(32)
      .margin({bottom:$r('sys.float.padding_level4')})
  }
  build() {
    Column({space:7}){
      Column() {
        Row() {
          Column(){
            SymbolGlyph($r('sys.symbol.chevron_left'))
              .fontSize(24)
              .fontColor([Color.White])
          }
          Column() {
            Text('症状')
              .fontSize(22)
              .fontColor(Color.White)
              .fontWeight(FontWeight.Normal)
              .opacity(1)
              .letterSpacing(2)
              .textShadow({ radius: 1 })
          }.width('100%').height('5%').margin({ top: 20 })
        }
      }
      Column({space:8}){
        Row() {
          Text('提示语：过度使用色情内容可能会对心理产生负面影响。')
            .fontColor(Color.White)
            .fontSize(20)
            .fontWeight(FontWeight.Normal)
            .opacity(1)
            .letterSpacing(3)
            .textShadow({ radius: 1 })
        }.margin(10).justifyContent(FlexAlign.Start)
      }.width('95%').height('10%').backgroundColor('#E25D38')
      .borderRadius(30)
      Column() {
        Row() {
          Text('请选择一下任意症状')
            .fontColor(Color.White)
            .fontSize(22)
            .fontWeight(FontWeight.Normal)
            .textAlign(TextAlign.Start)
        }.alignItems(VerticalAlign.Top)
      }.width('100%').height('10%')
      Column(){
        List({space:8}){
          ForEach(this.listData,(item:TimeTable) =>{
            ListItemGroup({header:this.itemHead(item.title) }) {
              ForEach(item.projects,(project:string)=>{
                ListItem(){
                  Column(){
                    Row(){
                      Toggle({
                        type:ToggleType.Checkbox,
                        isOn:false
                      })
                        .selectedColor(Color.White)
                    }
                    Text(project)
                      .fontSize($r('sys.float.Body_L'))
                      .fontColor('#FFFFFF')
                      .textAlign(TextAlign.Center)
                  }
                  .width('100%')
                  .height('100%')
                  .borderRadius($r('sys.float.corner_radius_level4'))
                  .border({width:1.5,color:$r('sys.color.comp_background_emphasize')})
                  .justifyContent(FlexAlign.Center)
                }
                .width('100%')
                .height('92vp')
                .aspectRatio(-1)
              }, (item:string) => item)
            }
          }, (item:TimeTable,_index:number) => item.title.toString())
        }
        .width('100%')
        .height('100%')
        .sticky(StickyStyle.Header)
        .scrollBar(BarState.Off)
        .lanes(1,2)
        .listDirection(Axis.Vertical)
        .edgeEffect(EdgeEffect.None)
        .scrollBar(BarState.Auto)
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('60%')
      .clip(true)
      .borderRadius($r('sys.float.corner_radius_level8'))
      Column() {
        Row() {
          Button('Reboot my brain', { type: ButtonType.Capsule })
            .buttonStyle(ButtonStyleMode.EMPHASIZED)
            .controlSize(ControlSize.NORMAL)
            .backgroundColor('#E25D38')
            .width('95%')
            .onClick(() => {
              const uiContext: UIContext = this.getUIContext();
              try {
                uiContext.showAlertDialog({
                  message: '按钮被点击',
                  autoCancel:true,
                  alignment:DialogAlignment.Center,
                  offset:{dx:0,dy:-20},
                  buttonDirection:DialogButtonDirection.HORIZONTAL,
                  buttons:[
                  ]
                });
              } catch (err) {
                const error: BusinessError = err as BusinessError;
                console.error('Show toast error, the code is ${error.code},the message is ${error.message}');
              }
            })
        }
      }.width('100%').height('10%')
    }.alignItems(HorizontalAlign.Center)
    .backgroundColor('#171238')
    .width('100%').height('100%')
  }
}
