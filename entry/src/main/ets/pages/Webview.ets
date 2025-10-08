import { webview } from "@kit.ArkWeb";
import { ComponentContent, PromptAction } from "@kit.ArkUI";
import UIAbility from '@ohos.app.ability.UIAbility';
import AbilityConstant from "@ohos.app.ability.AbilityConstant";
import Want from "@ohos.app.ability.Want";
import { AppUtil } from "@pura/harmony-utils";
import {UIContext} from '@kit.ArkUI'
import router from '@ohos.router';
@Builder
export function WebviewBuilder(name:string,parm:string){
  Webview({name: name,value:parm});
}
export  default class  EntryAbility extends UIAbility{
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    AppUtil.init(this.context)
  }
}
interface ActionButton {
  icon: Resource
  label: string
}

@Entry()
@Component
struct Webview{
  public DownloadisVisibleID:number=0
  private ctx:UIContext=this.getUIContext();
  pathStack:NavPathStack=new NavPathStack();
  promptAction:PromptAction=this.getUIContext().getPromptAction();
  public  sheetoptions:SheetOptions={
    height:SheetSize.FIT_CONTENT,
    preferType:SheetType.POPUP,
    blurStyle:BlurStyle.Thin
  }
  private  actionButtons: ActionButton[] = [
    { icon: $r("app.media.star"), label: "添加书签" },
    { icon: $r("app.media.list_bullet"), label: "书签收藏" },
    { icon: $r("app.media.doc_text"),label:"浏览记录"},
    { icon: $r("app.media.arrowshape_down_to_line_fill"),label:"下载管理"},
    { icon: $r("app.media.doc_text_badge_magnifyingglass"),label:"页内查找"}
  ]
  @State isCoverVisible:boolean=false;
  uiContsxt:UIContext=this.getUIContext();
  public  webString:string=""
  private webviewController:WebviewController=new webview.WebviewController();
  delegate:webview.WebDownloadDelegate=new webview.WebDownloadDelegate();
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
  title2(){
    Row(){
      Text("更多")
      .fontSize(20)
    }
    .margin({top:4})
    .height(25)
  }
  @Builder
DownloadingStart(FileName:string,URL:string){
  Column(){
    Text("开始下载")
      .margin({top:10,left:135})
    Row(){
      Text("文件名:")
        .margin({left:10})
      Text(FileName)
        .margin({left:20})
        .width(240)
        .textOverflow({
        overflow:TextOverflow.Ellipsis
      })
        .maxLines(2)
    }
    .height(42)
   Row(){
      Text("下载链接:")
        .margin({left:10})
      Text(URL)
        .margin({left:5})
        .textOverflow({
          overflow:TextOverflow.Ellipsis
        })
        .maxLines(2)
   }
   .alignItems(VerticalAlign.Top)
    .height(42)
    .width(240)
    Row(){
      Button("取消")
        .width(150)
        .margin({right:5})
        .fontColor('#4169E1')
        .backgroundColor(Color.Transparent)
        .onClick(()=>{
          this.promptAction.closeCustomDialog(this.DownloadisVisibleID)
        })
      Button("下载")
        .width(150)
        .fontColor('#4169E1')
        .backgroundColor(Color.Transparent)
    }
    .margin({left:14})
    .width(300)
    .justifyContent(FlexAlign.SpaceBetween)
  }//开始下载弹窗自定义组件
  .width('100%')
  .alignItems(HorizontalAlign.Start)
  .padding({bottom:20})
}
  @Builder
  titlebuilder(){
    TextInput()
      .width(280)
      .margin({left:10})
  }
    @State customUserAgent:string=''
    @State sheetlistItems:string[]=
      ['切换浏览器模式',
      '分享',
      '多开页面',
      '全屏',
      '设置']
  @State value:string=""
  name:string=""
  UAselct:string=""
@State webviewmode:string="phone"
  public webmark:string=''
  public titlemark:string=''
  private addmarsklist(index:number){
    if (index==1) {
      let web=this.webviewController.getUrl()
      let title=this.webviewController.getTitle()
      this.webmark=web
      this.titlemark=title
      this.isCoverVisible=false
    this.pathStack?.pushPath({name:"WebMarkList",param:[this.webmark,this.titlemark]})

    }
  }
  private handleitemclickbelow(id:string){
    if (id=="添加书签"){
    this.promptAction.showDialog({
      title:"添加书签",
      message:"                    是否添加该网址",
      buttons:[{text:"否",color:'#666666'},
               {text:"是",color:"#666666"}],
      alignment:DialogAlignment.Center
    })
      .then(data=>{
        this.addmarsklist(data.index)
      })
    }
    if (id=="书签收藏") {
      this.pathStack?.pushPath({name:"WebMarkList"})
    }

    if (id=="切换浏览器模式") {
      if (this.webviewmode=="phone") {
        let userAgent=this.webviewController.getUserAgent()
        this.webviewController.setCustomUserAgent("Mozilla/5.0 " +
          "(Windows NT 10.0; Win64; x64) " +
          "AppleWebKit/537.36 (KHTML, like Gecko)" +
          " Chrome/120.0.0.0 Safari" +
          "/537.36 Edg" +
          "/120.0.0.0")
        this.webviewController.refresh()
        this.webviewmode="PC"
      }
      else {
        this.webviewController.setCustomUserAgent("Mozilla/5.0 " +
          "(Phone; OpenHarmony 5.0)" +
          "AppleWebKit/537.36 (KHTML, like Gec ko)" +
          " Chrome/114.0.0.0 Safari" +
          "/537.36 Ar kWeb" +
          "/4.1.6.1 Mobile")
        this.webviewController.refresh()
        this.webviewmode="phone"
      }
    }

  }
@Builder
 Modalcontent(){
   Column(){
    Row(){
      ForEach(this.actionButtons,(item:ActionButton)=>{
        Column(){
          Image(item.icon)
            .width(25)
            .height(25)
            .margin({bottom:5})
          Text(item.label)
            .fontSize(13)
        }
        .onClick(()=>{this.handleitemclickbelow(item.label)})
        .padding(10)
      })
    }
    .margin({bottom:10})
    .width('100%')
     List({space:4}){
      ForEach(this.sheetlistItems,(item:string)=>{
        ListItem(){
          Row(){ Text(item)
            .fontSize(14)
            .width('100%')
            .margin({left:7})
          }
          .onClick(()=>this.handleitemclickbelow(item))
          .backgroundColor("#EEE9E9")
         .width("95%")
          .height(42)
          .margin({left:10})
          .padding(0)
          .borderRadius(16)
         .justifyContent(FlexAlign.Center)
        }
      })
     }
     .divider(null)
     .width('100%')
     .scrollBar(BarState.Off)
     .height('80%')
   }
   .backdropBlur(20)
   .borderRadius(16)
   .opacity(0.7)
   .width('100%')
   .height('100%')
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
        .height(730)
        .bindSheet(
          $$this.isCoverVisible,
          this.Modalcontent(),
          {
            height:"60%",
            blurStyle:BlurStyle.Thin,
            onWillDismiss: () =>
            {
            this.isCoverVisible = false
            },
            dragBar:true,
            title:this.title2,
          }
          )
        .onPageBegin(() => {

        })

        .onControllerAttached(() => {
          this.webviewController.setDownloadDelegate(this.delegate)//注册下载监听器
          this.delegate.onBeforeDownload(async (webDownloadItem:webview.WebDownloadItem)=>{
            const result:number=await this.promptAction.openCustomDialog({
            builder:()=>{
              this.DownloadingStart(webDownloadItem.getSuggestedFileName(),webDownloadItem.getUrl())//自定义弹窗
            },
              backgroundColor:Color.Transparent,
              backgroundBlurStyle:BlurStyle.Thick,
         })
            this.DownloadisVisibleID=result
            webDownloadItem.start("/data/storage/el2/base/files/"+webDownloadItem.getSuggestedFileName())//开始下载任务
          })//监听到下载任务
          if (!(this.webString = '')) {
            this.webviewController.loadUrl("https://cn.bing.com/search?q=" + this.webString +
              "&qs=HS&sk=HS1&sc=20-0&cvid=47153628BBDF43819C932916E7554F61&FORM=QBLH&sp=2&lq=0")
          }
        })
        .overScrollMode(OverScrollMode.ALWAYS)
        .layoutMode(WebLayoutMode.NONE)
    }
    .toolbarConfiguration(this.Toolbar, {
      backgroundColor:Color.Transparent,
      backgroundBlurStyle: BlurStyle.Thin,
      backgroundEffect:{adaptiveColor:AdaptiveColor.DEFAULT,radius:24
      }
    }).expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.BOTTOM])
    .title({ builder: this.titlebuilder, height: 52 })
    .onReady((context: NavDestinationContext) => {
      this.webString = context.pathInfo.param as string;
      this.pathStack = context.pathStack;
    })
   }
  }
}


