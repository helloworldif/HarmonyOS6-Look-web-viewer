import text from '@ohos.graphics.text';
import { scanCore, scanBarcode } from '@kit.ScanKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';
@Entry
@Component
struct NavigationExample{
  webtext:string="";
  pageStack:NavPathStack=new NavPathStack();
  uiContsxt:UIContext=this.getUIContext();
  @Builder
  NaviationTitle(){
    Row(){
      Image($r('app.media.line_viewfinder'))
        .width(21)
        .margin({left:315,top:14})
        .onClick(()=>{
          let options: scanBarcode.ScanOptions = {
            scanTypes: [scanCore.ScanType.ALL],
            enableMultiMode: true,
            enableAlbum: true
          };
          try {
            // 可调用getHostContext接口获取当前页面关联的Context
            scanBarcode.startScanForResult(this.getUIContext().getHostContext(), options).then((result: scanBarcode.ScanResult) => {
              // 解析码值结果跳转应用服务页
              hilog.info(0x0001, '[Scan CPSample]', `Succeeded in getting ScanResult by promise with options, result is ${JSON.stringify(result)}`);
              this.webtext=String(result);
              this.pageStack.pushPath({name:"Webview",param:this.webtext})
            }).catch((error: BusinessError) => {
              hilog.error(0x0001, '[Scan CPSample]',
                `Failed to get ScanResult by promise with options. Code:${error.code}, message: ${error.message}`);
            });
          } catch (error) {
            hilog.error(0x0001, '[Scan CPSample]',
              `Failed to start the scanning service. Code:${error.code}, message: ${error.message}`);
          }
        })
    }.width("100%")
    .height(40)
  }
  @Builder
  NavigationMenus(){
    Row(){

    }
  }
  build() {
    Column() {
      Navigation(this.pageStack){
        Row() {
          TextInput({text:$$this.webtext})
            .width(280)
            .margin({right:10})
          Image($r('app.media.magnifyingglass'))
            .width(24)
            .onClick(()=>{
            this.pageStack.pushPath({name:"Webview",param:this.webtext})

            })
        }
        .margin({top:170})
        .height(80)
        .width("96%")
        .padding(15)
       }

       .hideBackButton(true)
       .titleMode(NavigationTitleMode.Mini)
       .title(this.NaviationTitle)
       .menus(this.NavigationMenus)
      }
    .width("100%")
    .height("100%")
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
