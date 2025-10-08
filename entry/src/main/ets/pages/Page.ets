/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

import { common } from '@kit.AbilityKit';
import { iap } from '@kit.IAPKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
@Builder
export function PageBuilder(name:string,parm:string[]){
  Page();
}
const DOMAIN = 0x0000;

/**
 * What you need to know before you start:
 * 1. The value of bundleName in AppScope/app.json5 must be the same as the package name in Create App in AppGallery Connect.
 * 2. Update the configuration items in the entry/src/main/module.json5 file. add app_id and client_id in ["module" -> "metadata"].
 *   - configuration like {"module": { //... "metadata": [{"name": "app_id", "value": "***"}, {"name": "client_id", "value": "***"}]}}
 *   - you can get the app_id value at [AppGallery Connect > My apps (select an app) > App info > App ID].
 *   - you can get the client_id value at [AppGallery Connect -> My Apps (select an app) -> App Info -> OAuth 2.0 Client ID (Credentials)]
 * 3. Configure the app signature in the sample project. You need to configure signature certificate fingerprint for the app.
 * 4. Configure Your Products in AppGallery Connect. Then replace productIds at 'loadProducts' function With your products.
 */

@Entry
@Component
struct Page {
  private context: common.UIAbilityContext = {} as common.UIAbilityContext;

  build() {

    Column() {
      Text('HELLOWORLD').fontSize(32)

    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)

  }
}