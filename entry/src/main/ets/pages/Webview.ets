import { webview } from "@kit.ArkWeb";

@Builder
export function WebviewBuilder(name:string,parm:string){
  Webview({name: name,value:parm});
}
interface ActionButton {
  icon: Resource
  label: string
}
@Entry
@Component
struct Webview{
  public  sheetoptions:SheetOptions={
    height:SheetSize.FIT_CONTENT,
    preferType:SheetType.POPUP,
    blurStyle:BlurStyle.Thin
  }
  private  actionButtons: ActionButton[] = [
    { icon: $r("app.media.star"), label: "添加书签" },
    { icon: $r("app.media.list_bullet"), label: "书签收藏" },
    { icon: $r("app.media.doc_text_badge_magnifyingglass"),label:"浏览记录"}
  ]
  @State isCoverVisible:boolean=false;
  uiContsxt:UIContext=this.getUIContext();
  public  webString:string=""
  private webviewController:WebviewController=new webview.WebviewController();
  pathStack:NavPathStack|undefined=undefined;
  Toolbar:Array<ToolbarItem>=[
    {value:"",icon:$r("app.media.arrow_left"),
    action:(()=>{
      this.webviewController.backward()
    })},
    {value:"",icon:$r("app.media.arrow_clockwise"),
    action:(()=>{
      this.webviewController.refresh()
    })},
    {value:"",icon:$r("app.media.arrow_right"),
    action:(()=>{
      this.webviewController.forward()
    })},
    {value:"",icon:$r("app.media.house")},
    {value:"",icon:$r("app.media.more"),
    action:(()=>{
      this.isCoverVisible=!this.isCoverVisible;
    })}
  ]
  @Builder
  titlebuilder(){
    TextInput()
      .width(280)
      .margin({left:10})
  }
  @State sheetlistItems:string[]=['例1','2','3','4']
  @State value:string=""
  name:string=""
@Builder
 Modalcontent(){
   Column(){
    Row(){
      ForEach(this.actionButtons,(item:ActionButton)=>{
        Column(){
          Image(item.icon)
            .width(24)
            .height(24)
          Text(item.label)
            .fontSize(12)
        }
        .padding(10)
      })
    }
    .width('100%')
     .padding(12)
     List({space:12}){
      ForEach(this.sheetlistItems,(item:string)=>{
        ListItem(){
          Text(item)
            .fontSize(16)
            .width('100%')
        }
      })
     }
     .width('100%')
     .scrollBar(BarState.Off)
     .height('70%')
   }
   .backdropBlur(20)
   .borderRadius(16)
   .opacity(0.7)
   .width('100%')
   .height('70%')
   .backgroundColor(Color.White)
}
  build() {
    Stack(){
    NavDestination() {
      Web({
        src: "https://cn.bing.com/search?q=" + this.webString +
          "&qs=HS&sk=HS1&sc=20-0&cvid=47153628BBDF43819C932916E7554F61&FORM=QBLH&sp=2&lq=0",
        controller: this.webviewController,
        renderMode: RenderMode.ASYNC_RENDER
      })

        .bindSheet(
          this.isCoverVisible,
          this.Modalcontent(),
          {
            height:"50%",
            blurStyle:BlurStyle.Thin,
            onWillDismiss: () => {
            this.isCoverVisible = false
          }
        }

        )
        .onPageBegin(() => {

        })
        .onControllerAttached(() => {
          if (!(this.webString = '')) {
            this.webviewController.loadUrl("https://cn.bing.com/search?q=" + this.webString +
              "&qs=HS&sk=HS1&sc=20-0&cvid=47153628BBDF43819C932916E7554F61&FORM=QBLH&sp=2&lq=0")

          }
          //配置UA参数
        })
        .overScrollMode(OverScrollMode.ALWAYS)
        .layoutMode(WebLayoutMode.NONE)
    }
    .toolbarConfiguration(this.Toolbar, {
      backgroundBlurStyle: BlurStyle.Regular
    })
    .title({ builder: this.titlebuilder, height: 40 })
    .onReady((context: NavDestinationContext) => {
      this.webString = context.pathInfo.param as string;
      this.pathStack = context.pathStack;
    })
   }
  }
}


