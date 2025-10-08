import { PromptAction } from "@kit.ArkUI";

@Builder
export function WebMarklistBuilder(){
  WebMarkList();
}
interface Markitem{
  index:number
  title:string
  web:string
}
PersistentStorage.persistProp('marknumber',0)
@Entry
@Component
struct WebMarkList{
  public  paramstr:string[]=[]
  addwebmark:string=""
  addtitlemark:string=""
  markitems:Markitem[]=[]
  @StorageLink('marknumber')
  marknumber:number=0
  aboutToAppear(): void {
    this.addwebmark=this.paramstr[0]
    this.addtitlemark= this.paramstr[1]
    this.markitems.push({
      index:this.marknumber,
      web:this.addwebmark,
      title:this.addtitlemark
    })
    if (this.paramstr!=null) {
      this.marknumber+=1
    }
    this.promptAction.showDialog({message:this.marknumber.toString()+this.paramstr[1]})
  }
  promptAction:PromptAction=this.getUIContext().getPromptAction()
  pageStack:NavPathStack=new NavPathStack()
  name:string=""
  value:string[]=[]
  build() {
  NavDestination(){
      Column(){
    List({space:10,initialIndex:0}){
     ForEach(this.markitems,(item:Markitem)=>{
       ListItem(){
         Column(){
           Row(){
             Text(item.title)
             Text(item.web)
           }
           .width('100%')
          .backgroundColor(Color.Pink)
         }
         .height('100%')
         .backgroundColor(Color.Pink)
       }
     })
    }
      }
    }
.onReady((ctx:NavDestinationContext)=>{
  this.pageStack=ctx.pathStack
  this.paramstr=ctx.pathInfo.param as string[]

})
  }
}