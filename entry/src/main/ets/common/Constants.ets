/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the 'License');
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an 'AS IS' BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

export class Constants {
  /**
   * XComponent的宽度
   */
  static readonly X_COMPONENT_SURFACE_WIDTH = 1920; // 1920*1080 stride->1920
  /**
   * XComponent的高度
   */
  static readonly X_COMPONENT_SURFACE_HEIGHT = 1080;

  /**
   * image+cropSync方案说明
   */
  static readonly X_COMPONENT_DES = '在初始相机模块时，使用getXComponentSurfaceId获取XComponent对应Surface的ID，调用使用camera中的createPreviewOutput创建预览输出对象，图片送显。';
};


//
/*
// 以下为登录错误码
 */
export enum ErrorCode {
  // No HUAWEI ID has been signed in.
  ERROR_CODE_LOGIN_OUT = 1001502001,
  // A network exception occurs in the authorization API.
  ERROR_CODE_NETWORK_ERROR = 1001502005,
  // Internal error.
  ERROR_CODE_INTERNAL_ERROR = 1001502009,
  // Authorization revoking is performed.
  ERROR_CODE_USER_CANCEL = 1001502012,
  // System service exception.
  ERROR_CODE_SYSTEM_SERVICE = 12300001,
  // The agreements are not accepted.
  ERROR_CODE_AGREEMENT_STATUS_NOT_ACCEPTED = 1005300001,
  // Repeated request.
  ERROR_CODE_REQUEST_REFUSE = 1001500002
}


