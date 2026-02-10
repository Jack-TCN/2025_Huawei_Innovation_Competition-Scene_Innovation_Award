import { Note } from "richeditor";
import { authentication, loginComponentManager, LoginWithHuaweiIDButton } from "@kit.AccountKit";
import { common } from "@kit.AbilityKit";
import { Node } from "@kit.ArkGraphics3D";
import { AppStorageV2 } from '@kit.ArkUI';
import { it } from "@ohos/hypium";


@Builder
export function testBuilder() {
  test();
}
@ObservedV2
export class GlobalData {
  @Trace currentNote: Note[] = [
                                ]; // 初始化为空数组

  // 添加元素的公共方法（使用标准API触发更新）
  addItem(item: Note) {
    this.currentNote.push(item); // 使用push方法修改数组
  }
}


interface Inode {
  currentNote: Note
}

@ComponentV2
export struct test {
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();
  // @Local currentNote: Note[] = [
  //   new Note(new MutableStyledString('')),
  // ];
  // 连接AppStorageV2（首次创建实例）
  globalData = AppStorageV2.connect(
  GlobalData,
  'global_items',
  () => new GlobalData() // 默认构造器 //共享note
)!;


  build() {
      Column() {
        Column() {
          // 一个按钮

          Column() {
            Text('Journal').fontSize(23).fontWeight(900)
          }.width('100%').padding({ left: 8, bottom: 5, })
          .alignItems(HorizontalAlign.Start)

          ForEach(this.globalData.currentNote, (item: Note, index: number) => {
            List({space:7}) {
              ListItem() {
                Row() {
                  if (item.title!=''||item.styledString.getString()!= '') {
                    Divider().vertical(true).color(Color.Gray).strokeWidth(5).padding({ right: 10 })
                  }
                  Column() {
                    Text(item.title).fontWeight(FontWeight.Bolder).fontSize(18).maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                    Text(item.styledString.getString()).fontWeight(FontWeight.Bold).fontSize(16).padding({top:4}).maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                  }.width(230)
                  .alignItems(HorizontalAlign.Start)
                  .height('100%')
                  .onClick(() => {
                    console.log(typeof item.styledString.getString())
                  })
                  if (item.title!=''||item.styledString.getString()!= '') {
                    Image($r('app.media.modify_picture'))
                      .width(30)
                      .height(30)
                      .onClick(() => {
                        const params: Record<string, Object> =
                          { 'currentNote': this.globalData.currentNote[index] }; // 创建一个参数对象，用于传递当前笔记数据
                        // 将当前笔记数据传递到编辑页面
                        // params参数用于传递当前笔记的具体数据，供编辑页面使用
                        this.appPathStack.pushPathByName('EditNotes', params);
                      })

                  }


                }.width('100%')
                .height(45)
                .padding({ left: 15 })

              }.shadow({color: '#ffcba6a6',radius:3 }).width('100%').borderRadius(22).padding(7)
            }.width('100%')
            // .padding({left:5,right:5})

          })

          Button(){   //加入新的note对象
            Text('新建心灵日记')
              .letterSpacing(4) // 设置字符间距值（单位：fp）
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
          }
            .onClick(() => {
              const AddNote = new Note(new MutableStyledString(''))
              const params: Inode = {
                currentNote:AddNote
              }; // 创建一个参数对象，用于传递当前笔记数据
              this.appPathStack.pushPathByName('EditNotes', params);
              // this.globalData.currentNote.push(params.currentNote)

            })
          .backgroundColor('#dd8c96f8')
            .width('82%')
            .height(45)





        }
        .shadow({ radius: 30, type: ShadowType.COLOR, color: Color.Blue })
        .borderRadius(22)
        .padding({ top: 10, bottom: 10 ,left:17,right:17})
        .width('100%')


      }
      .width('100%')
      .padding({ right: 25, left: 25 })


  }
}


