
@ComponentV2
export struct PageFinal {
  @Local pageInfos: NavPathStack = new NavPathStack()
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();
aboutToAppear(): void {
  this.appPathStack.pushPath({name:'HomePage'},false)
}
  build() {
    NavDestination() {

    }
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
