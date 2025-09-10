import { webview } from "@kit.ArkWeb";

@Builder
export function WebviewBuilder(name:string,parm:string){
  Webview({name: name,value:parm});
}

@Entry
@Component

struct Webview{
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
    {value:"",icon:$r("app.media.more")}
  ]
  @Builder
  titlebuilder(){
    TextInput()
      .width(280)
      .margin({left:10})
  }
  @State value:string=""
  name:string=""

  build(){
    NavDestination(){
      Web({
        src:"https://cn.bing.com/search?q="+this.webString+"&qs=HS&sk=HS1&sc=20-0&cvid=47153628BBDF43819C932916E7554F61&FORM=QBLH&sp=2&lq=0",
        controller:this.webviewController,
        renderMode:RenderMode.ASYNC_RENDER
      })
        .onPageBegin(()=>{

        })
        .onControllerAttached(()=>{
          if (!(this.webString='')) {
            this.webviewController.loadUrl("https://cn.bing.com/search?q="+this.webString+"&qs=HS&sk=HS1&sc=20-0&cvid=47153628BBDF43819C932916E7554F61&FORM=QBLH&sp=2&lq=0")

          }
          //配置UA参数
        })
        .overScrollMode(OverScrollMode.ALWAYS)
        .layoutMode(WebLayoutMode.NONE)

    }
    .toolbarConfiguration(this.Toolbar,{
      backgroundBlurStyle:BlurStyle.Regular
    })
    .title({builder:this.titlebuilder,height:40})
    .onReady((context:NavDestinationContext)=>{
      this.webString=context.pathInfo.param as string;
      this.pathStack=context.pathStack;
    })
  }

}


