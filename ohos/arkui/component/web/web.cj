/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package ohos.arkui.component.web

import ohos.arkui.component.common.{CallbackCJWebResourceRequest, CommonMethodComponent, MixedMode, NestedScrollMode, WebDarkMode}
import ohos.arkui.component.native_struct.{FfiMapToCFFIArray, FfiWebResourceRequest, CJSetRotate}
import ohos.arkui.component.util.{transResourceMediaToString, transAppResourceToResourceColor, transAppResourceToLength}
import ohos.base.{APP_LOG, VectorStringHandle, ExternalString, FFIVectorString, FFIVectorInt64, VectorInt64Handle, ResourceStr, Callback, ResourceColor, Color, Length, LengthProp}
import ohos.ffi.{CArrString, BaseCallBack, Callback1Param}
import ohos.labels.{APILevel}
import ohos.web.webview.{WebviewController}
import std.collection.ArrayList

type VectorScriptItemHandle = CPointer<Unit>

type VectorExpandedMenuItemOptionsHandle = CPointer<Unit>

type VectorHeaderHandle = CPointer<Unit>

foreign {
    func FfiOHOSAceFrameworkWebHandleCancel(result: Int64): Unit

    func FfiOHOSAceFrameworkWebHandleConfirm(result: Int64): Unit

    func FfiOHOSAceFrameworkWebHandlePromptConfirm(result: Int64, message: CString): Unit

    func FfiOHOSAceFrameworkWebReleaseResult(result: Int64): Unit

    func FfiOHOSAceFrameworkWebCreate(src: CString, controller: Int64, webType: Int32, mode: Bool): Unit

    func FfiOHOSAceFrameworkWebFileAccessEnabled(isFileAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebDomStorageAccessEnabled(isOnLineImageAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebImageAccessEnabled(isImageAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebOnlineImageAccessEnabled(isImageAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebMixedMode(MixedModeNum: Int32): Unit

    func FfiOHOSAceFrameworkWebZoomAccessEnabled(isZoomAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebGeolocationAccessEnabled(isGeolocationAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkWebVerticalScrollBarAccessEnabled(isVerticalScrollBarAccessEnabled: Bool): Unit

    func FfiOHOSAceFrameworkNestedScroll(nestedScrollNum: Int32, scrollBackwardNum: Int32): Unit

    func FfiOHOSAceFrameworkWebBackgroundColor(color: UInt32): Unit

    func FfiOHOSAceFrameworkWebOnAlert(callback: Int64): Unit

    func FfiOHOSAceFrameworkWebOnPageStart(callback: Int64): Unit

    func FfiOHOSAceFrameworkWebOnPageFinish(callback: Int64): Unit

    func FfiOHOSAceFrameworkWebOnLoadIntercept(callback: Int64): Unit

    func FfiOHOSAbilityAccessCtrlRequestPermissionsFromUserByStdFunc(context: CPointer<Unit>,
        cPermissionList: CArrString, callbackPtr: CPointer<Unit>): Unit

    func FfiOHOSAceFrameworkWebSetCallback(cb: CFunc<(CPointer<Unit>, CArrString, CPointer<Unit>) -> Unit>): Unit

    func FfiOHOSAceFrameworkWebJavaScriptProxy(funcList: VectorInt64Handle, name: CString,
        methodList: VectorStringHandle, controller: Int64): Unit

    func FfiOHOSAceFrameworkWebDarkMode(darkMode: Int32): Unit

    func FfiOHOSAceFrameworkWebForceDarkAccess(access: Bool): Unit

    func FfiWebEnableNativemediaPlayer(enable: Bool, shouldOverlay: Bool): Unit

    func FfiWebOnControllerAttached(callback: Int64): Unit

    func FfiWebOnPermissionRequest(calllback: Int64): Unit

    func FfiWebJavaScriptAccess(javaScriptAccess: Bool): Unit

    func FfiWebOverScrollMode(mode: Int32): Unit

    func FfiWebOverviewModeAccess(overviewModeAccess: Bool): Unit

    func FfiWebDatabaseAccess(databaseAccess: Bool): Unit

    func FfiWebMediaPlayGestureAccess(access: Bool): Unit

    func FfiWebMultiWindowAccess(multiWindow: Bool): Unit

    func FfiWebHorizontalScrollBarAccess(horizontalScrollBar: Bool): Unit

    func FfiWebCacheMode(cacheMode: Int32): Unit

    func FfiWebCopyOptions(value: Int32): Unit

    func FfiWebTextZoomRatio(textZoomRatio: Int32): Unit

    func FfiWebInitialScale(percent: Float32): Unit

    func FfiWebBlockNetwork(block: Bool): Unit

    func FfiWebDefaultFixedFontSize(size: Int32): Unit

    func FfiWebDefaultFontSize(size: Int32): Unit

    func FfiWebMinFontSize(size: Int32): Unit

    func FfiWebMinLogicalFontSize(size: Int32): Unit

    func FfiWebFixedFont(family: CString): Unit

    func FfiWebSansSerifFont(family: CString): Unit

    func FfiWebSerifFont(family: CString): Unit

    func FfiWebStandardFont(family: CString): Unit

    func FfiWebFantasyFont(family: CString): Unit

    func FfiWebCursiveFont(family: CString): Unit

    func FfiWebPinchSmooth(isEnabled: Bool): Unit

    func FfiWebAllowWindowOpenMethod(flag: Bool): Unit

    func FfiWebMediaOptions(resumeInterval: Int32, audioExclusive: Bool): Unit

    func FfiWebJavaScriptOnDocumentStart(value: VectorScriptItemHandle): Unit

    func FfiWebJavaScriptOnDocumentEnd(value: VectorScriptItemHandle): Unit

    func FfiWebLayoutMode(mode: Int32): Unit

    func FfiWebEnableNativeEmbedMode(mode: Bool): Unit

    func FfiWebRegisterNativeEmbedRule(tag: CString, ty: CString): Unit

    func FfiWebDefaultTextEncodingFormat(format: CString): Unit

    func FfiWebMetaViewport(enabled: Bool): Unit

    func FfiWebTextAutosizing(textAutosizing: Bool): Unit

    func FfiWebSelectionMenuOptions(value: VectorExpandedMenuItemOptionsHandle): Unit

    func FfiWebOnAdsBlocked(callback: Int64): Unit

    func FfiWebKeyboardAvoidMode(mode: Int32): Unit

    func FfiWebEditMenuOptions(callbackOnCreateMenu: Int64, callbackOnMenuItemClick: Int64): Unit

    func FfiWebOnBeforeUnload(callback: Int64): Unit

    func FfiWebOnConfirm(callback: Int64): Unit

    func FfiWebOnPrompt(callback: Int64): Unit

    func FfiWebOnConsole(callback: Int64): Unit

    func FfiWebConsoleGetLineNumber(msg: CPointer<Unit>): Int32

    func FfiWebConsoleGetMessage(msg: CPointer<Unit>): ExternalString

    func FfiWebConsoleGetMessageLevel(msg: CPointer<Unit>): Int32

    func FfiWebConsoleGetSourceId(msg: CPointer<Unit>): ExternalString

    func FfiWebFreeConsoleMessage(msg: CPointer<Unit>): Unit

    func FfiWebOnDownloadStart(callback: Int64): Unit

    func FfiWebOnErrorReceive(callback: Int64): Unit

    func FfiWebGetErrorInfo(ptr: CPointer<Unit>): ExternalString

    func FfiWebGetErrorCode(ptr: CPointer<Unit>): Int32

    func FfiWebFreeResourceError(ptr: CPointer<Unit>): Unit

    func FfiWebGetRequestHeader(ptr: CPointer<Unit>): VectorHeaderHandle

    func FfiWebGetRequestUrl(ptr: CPointer<Unit>): ExternalString

    func FfiWebIsMainFrame(ptr: CPointer<Unit>): Bool

    func FfiWebIsRedirect(ptr: CPointer<Unit>): Bool

    func FfiWebIsRequestGesture(ptr: CPointer<Unit>): Bool

    func FfiWebGetRequestMethod(ptr: CPointer<Unit>): ExternalString

    func FfiWebFreeResourceRequest(ptr: CPointer<Unit>): Unit

    func FfiWebGetReasonMessage(ptr: CPointer<Unit>): ExternalString

    func FfiWebGetResponseCode(ptr: CPointer<Unit>): Int32

    func FfiWebGetResponseData(ptr: CPointer<Unit>): ExternalString

    func FfiWebGetResponseEncoding(ptr: CPointer<Unit>): ExternalString

    func FfiWebGetResponseHeader(ptr: CPointer<Unit>): VectorHeaderHandle

    func FfiWebFreeResourceResponse(ptr: CPointer<Unit>): Unit

    func FfiOHOSAceFrameworkWebSetRotate(value: CJSetRotate): Unit
}

enum WebType {
    Surface
    | Texture
    | ...

    func getValue(): Int32 {
        match (this) {
            case Surface => 0
            case Texture => 1
            case _ => 0
        }
    }
}

@C
func FfiOHOSAbilityAccessCtrlRequestPermissionsFromUserCallBack(context: CPointer<Unit>, cPermissionList: CArrString,
    callbackPtr: CPointer<Unit>): Unit {
    unsafe { FfiOHOSAbilityAccessCtrlRequestPermissionsFromUserByStdFunc(context, cPermissionList, callbackPtr) }
}

const RAWFILE_TYPE: Int32 = 30000

/**
 * Defines the triggered function at the begin of web page loading.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class OnPageBeginEvent {
    /**
     * The url of page.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public var url: String
    /**
     * Defines OnPageBeginEvent Component instance.
     *
     * @param { String } url - The URL of the page that begins to load.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public init(url: String) {
        this.url = url
    }
}
/**
 * Defines the triggered function at the end of web page loading.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class OnPageEndEvent {
    /**
     * The URL of the page.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public var url: String
    /**
     * Defines OnPageEndEvent Component instance.
     *
     * @param { String } url - The URL of the page that finished loading.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public init(url: String) {
        this.url = url
    }
}
/**
 * Defines the triggered callback when the resources loading is intercepted.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class OnLoadInterceptEvent {
    /**
     * The information of request.
     */
    @!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
    public var data: WebResourceRequest
    /**
     * Defines OnLoadInterceptEvent Component instance.
     *
     * @param { WebResourceRequest } data - The web resource request information.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public init(data: WebResourceRequest) {
        this.data = data
    }
}
/**
 * Defines the Web's request/response header.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class Header {
    /**
     * Gets the key of the request/response header.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public var headerKey: ?String
    /**
     * Gets the value of the request/response header.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public var headerValue: ?String

    init(
        headerKey: String,
        headerValue: String
    ) {
        this.headerKey = headerKey
        this.headerValue = headerValue
    }
}

/**
 * Defines the Web resource request.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class WebResourceRequest {
    WebResourceRequest(
        let requestUrl_: String,
        let isMainFrame_: Bool,
        let isRedirect_: Bool,
        let isRequestGesture_: Bool,
        let requestMethod_: String,
        let headers: FfiMapToCFFIArray
    ) {}
    /**
     * Gets request headers.
     *
     * @returns { Array<Header> }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func getRequestHeader(): Array<Header> {
        let vecFFi = this.headers
        let size = vecFFi.size
        var result = ArrayList<Header>()
        for (idx in 0..size) {
            unsafe {
                let key = CString(CPointer<UInt8>(vecFFi.key.read(Int64(idx))))
                let value = CString(CPointer<UInt8>(vecFFi.value.read(Int64(idx))))
                try {
                    var kstr = key.toString()
                    var vstr = value.toString()
                    result.add(Header(kstr, vstr))
                } catch (e: Exception) {
                    APP_LOG.debug("getRequestHeader Exception: ${e.message}")
                }
            }
        }
        return result.toArray()
    }
    /**
     * Gets the request URL.
     *
     * @returns { String }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func getRequestUrl(): String {
        return requestUrl_
    }
    /**
     * Check whether the request is for getting the main frame.
     *
     * @returns { Bool }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func isMainFrame(): Bool {
        return isMainFrame_
    }
    /**
     * Check whether the request redirects.
     *
     * @returns { Bool }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func isRedirect(): Bool {
        return isRedirect_
    }
    /**
     * Check whether the request is associated with gesture.
     *
     * @returns { Bool }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func isRequestGesture(): Bool {
        return isRequestGesture_
    }
    /**
     * Get request method.
     *
     * @returns { String }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func getRequestMethod(): String {
        return requestMethod_
    }
}
/**
 * Defines the triggered callback when the host application that web content from the specified origin is
 * attempting to access the resources.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class OnPermissionRequestEvent {
    /**
     * Defines the onPermissionRequest callback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public var request: PermissionRequest
    /**
     * Defines OnPermissionRequestEvent Component instance.
     *
     * @param { PermissionRequest } request - The permission request object.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public init(request: PermissionRequest) {
        this.request = request
    }
}
/**
 * Implements the PermissionRequest object, related to onPermissionRequest method.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class PermissionRequest {
    let cDeny: CFunc<(CPointer<Unit>) -> Unit>
    let cGetOrigin: CFunc<(CPointer<Unit>) -> ExternalString>
    let cGetAccessibleResource: CFunc<(CPointer<Unit>) -> VectorStringHandle>
    let cGrant: CFunc<(VectorStringHandle, CPointer<Unit>) -> Unit>
    let cPermission: CPointer<Unit>
    let cFree: CFunc<(CPointer<Unit>) -> Unit>
    /**
     * Reject the request.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func deny(): Unit {
        unsafe {
            cDeny(cPermission)
        }
    }
    /**
     * Gets the source if the webpage that attempted to access the restricted resource.
     *
     * @returns { String }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func getOrigin(): String {
        unsafe {
            let cstr = cGetOrigin(cPermission)
            let res = cstr.toString()
            cstr.free()
            return res
        }
    }
    /**
     * Obtains the list of accessible resources requested for the web page.
     *
     * @returns { Array<String> }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func getAccessibleResource(): Array<String> {
        unsafe {
            let arrayPtr = FFIVectorString(cGetAccessibleResource(cPermission))
            let array = Array<String>(arrayPtr.getSize(), {
                i => arrayPtr.getElement(i)
            })
            arrayPtr.free()
            return array
        }
    }
    /**
     * Grant origin access to a given resource.
     *
     * @param { Array<String> } resources - An array of resources to grant access to.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func grant(resources: Array<String>): Unit {
        unsafe {
            let resourcesPtr = FFIVectorString(resources.size)
            for (i in 0..resources.size) {
                resourcesPtr.setElement(i, resources[i])
            }
            cGrant(resourcesPtr.getNativeHandle(), cPermission)
            resourcesPtr.free()
        }
    }

    init(
        cDeny: CFunc<(CPointer<Unit>) -> Unit>,
        cGetOrigin: CFunc<(CPointer<Unit>) -> ExternalString>,
        cGetAccessibleResource: CFunc<(CPointer<Unit>) -> VectorStringHandle>,
        cGrant: CFunc<(VectorStringHandle, CPointer<Unit>) -> Unit>,
        cPermission: CPointer<Unit>,
        cFree: CFunc<(CPointer<Unit>) -> Unit>
    ) {
        this.cDeny = cDeny
        this.cGetOrigin = cGetOrigin
        this.cGetAccessibleResource = cGetAccessibleResource
        this.cGrant = cGrant
        this.cPermission = cPermission
        this.cFree = cFree
    }

    ~init() {
        unsafe {
            cFree(cPermission)
        }
    }
}

@C
struct CPermissionRequest {
    CPermissionRequest(
        let deny: CFunc<(CPointer<Unit>) -> Unit>,
        let getOrigin: CFunc<(CPointer<Unit>) -> ExternalString>,
        let getAccessibleResource: CFunc<(CPointer<Unit>) -> VectorStringHandle>,
        let grant: CFunc<(VectorStringHandle, CPointer<Unit>) -> Unit>,
        let permissionPtr: CPointer<Unit>,
        let free: CFunc<(CPointer<Unit>) -> Unit>
    ) {}
}

@C
struct COnPermissionRequestEvent {
    COnPermissionRequestEvent(let request: CPermissionRequest) {}
}

func parsePermissionRequestEvent(event: COnPermissionRequestEvent): OnPermissionRequestEvent {
    unsafe {
        return OnPermissionRequestEvent(
            PermissionRequest(
                event.request.deny,
                event.request.getOrigin,
                event.request.getAccessibleResource,
                event.request.grant,
                event.request.permissionPtr,
                event.request.free
            )
        )
    }
}

/**
 * Defines Web Component.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public class Web <: CommonMethodComponent<Web> & WebAttribute {
    /**
     * Web constructor.
     *
     * @param { ResourceStr } src - The source URL of the web content.
     * @param { WebviewController } controller - The controller for managing the web component.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public init(
        src!: ResourceStr,
        controller!: WebviewController
    ) {
        unsafe {
            FfiOHOSAceFrameworkWebSetCallback(FfiOHOSAbilityAccessCtrlRequestPermissionsFromUserCallBack)
            try (srcStr = LibC.mallocCString(transResourceMediaToString(src)).asResource()) {
                FfiOHOSAceFrameworkWebCreate(srcStr.value, controller.getID(), WebType.Surface.getValue(), false)
            }
        }
    }
    /**
     * Sets whether to enable access to the file system in the application.
     *
     * @param { ?Bool } fileAccess - true means enable local file system access in Web; false otherwise.
     *     The default value is false.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func fileAccess(fileAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebFileAccessEnabled(fileAccess ?? false)
        }
        this
    }
    /**
     * Sets whether to enable the DOM Storage API. By default, this feature is disabled.
     *
     * @param { ?Bool } domStorageAccess - Whether to enable the DOM Storage API. true means to enable
     *     the DOM Storage API; false means to disable the DOM Storage API.
     *     The default value is false.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func domStorageAccess(domStorageAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebDomStorageAccessEnabled(domStorageAccess ?? false)
        }
        this
    }
    /**
     * Sets whether to enable automatic image loading.
     *
     * @param { ?Bool } imageAccess - Sets whether to enable automatic image loading.
     *     true means the Web can automatically load image resources, false otherwise.
     *     Default value: true.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func imageAccess(imageAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebImageAccessEnabled(imageAccess ?? false)
        }
        this
    }
    /**
     * Sets whether to enable access to online images through HTTP and HTTPS.
     *
     * @param { ?Bool } onlineImageAccess - Sets whether to enable access to online images.
     *     true means means setting to allow loading image resources from the network, false otherwise.
     *     Default value: true.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func onlineImageAccess(onlineImageAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebOnlineImageAccessEnabled(onlineImageAccess ?? false)
        }
        this
    }
    /**
     * Sets the behavior when a secure origin attempts to load a resource from an insecure origin.
     * The default is MixedMode.None, meaning not allow a secure origin to load content from an insecure origin.
     *
     * @param { ?MixedMode } mixedMode - The mixed mode, which can be MixedMode.
     *     Default value: MixedMode.None, which means that secure origin is not allowed to load content from insecure origin.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func mixedMode(mixedMode: ?MixedMode): This {
        unsafe {
            FfiOHOSAceFrameworkWebMixedMode((mixedMode ?? MixedMode.None).getValue())
        }
        this
    }
    /**
     * Sets whether the Web supports zooming using gestures.
     *
     * @param { ?Bool } zoomAccess - true means the Web supports zooming using gestures; false otherwise. The default value is true
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func zoomAccess(zoomAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebZoomAccessEnabled(zoomAccess ?? false)
        }
        this
    }
    /**
     * Set whether to enable geolocation access. By default, this feature is enabled.
     * For details, see Managing Location Permissions.
     *
     * @param { ?Bool } geolocationAccess - Whether to enable geolocation access. true means the Web
     *     allows access to geographical locations; false means the
     *     Web disallows access to geographical locations. The default value is true.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func geolocationAccess(geolocationAccess: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebGeolocationAccessEnabled(geolocationAccess ?? false)
        }
        this
    }
    /**
     * Set whether paint vertical scroll bar, including the system default scrollbar and user-defined scrollbar.
     *
     * @param { ?Bool } verticalScrollBar - True if it needs to paint vertical scroll bar. The default value is true
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func verticalScrollBarAccess(verticalScrollBar: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebVerticalScrollBarAccessEnabled(verticalScrollBar ?? false)
        }
        this
    }
    /**
     * Called to setting the nested scroll options.
     *
     * @param { ?NestedScrollMode } scrollForward - Set NestedScrollMode when the scrollable component scrolls forward.
     * @param { ?NestedScrollMode } scrollBackward - Set NestedScrollMode when the scrollable component scrolls backward.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func nestedScroll(
        scrollForward!: ?NestedScrollMode,
        scrollBackward!: ?NestedScrollMode
    ): This {
        let tmpScrollForward = scrollForward ?? NestedScrollMode.SelfFirst
        let tmpScrollBackward = scrollBackward ?? NestedScrollMode.SelfFirst
        unsafe {
            FfiOHOSAceFrameworkNestedScroll(tmpScrollForward.getValue(), tmpScrollBackward.getValue())
        }
        this
    }
    /**
     * Triggered when the resources loading is intercepted.
     *
     * @param { ?Callback<OnLoadInterceptEvent, Bool> } callback - The triggered callback when the resources loading is intercepted
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func onLoadIntercept(callback: ?Callback<OnLoadInterceptEvent, Bool>): This {
        let tmpCallback = callback ?? { _ => true}
        unsafe {
            let wrapper = {
                ffiRequest: FfiWebResourceRequest =>
                let event = WebResourceRequest(
                    ffiRequest.requestUrl.toString(),
                    ffiRequest.isMainFrame,
                    ffiRequest.isRedirect,
                    ffiRequest.isRequestGesture,
                    ffiRequest.requestMethod.toString(),
                    ffiRequest.ffiHeaders.read()
                )
                return tmpCallback(OnLoadInterceptEvent(event))
            }
            let lambdaData = CallbackCJWebResourceRequest(wrapper)
            FfiOHOSAceFrameworkWebOnLoadIntercept(lambdaData.getID())
        }
        this
    }
    /**
     * Called when the web page starts to be loaded.
     *
     * @param { ?Callback<OnPageBeginEvent, Unit> } callback - The triggered function at the begin of web page loading
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func onPageBegin(callback: ?Callback<OnPageBeginEvent, Unit>): This {
        let tmpCallback = callback ?? { _ => }
        let wrapper = {
            url: CString =>
            let event = OnPageBeginEvent(url.toString())
            tmpCallback(event)
        }

        let lambdaData = Callback1Param<CString, Unit>(wrapper)

        unsafe {
            FfiOHOSAceFrameworkWebOnPageStart(lambdaData.getID())
        }
        this
    }
    /**
     * Triggered at the end of web page loading.
     *
     * @param { ?Callback<OnPageEndEvent, Unit> } callback - The triggered function at the end of web page loading
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func onPageEnd(callback: ?Callback<OnPageEndEvent, Unit>): This {
        let tmpCallback = callback ?? { _ => }
        let wrapper = {
            url: CString =>
            let event = OnPageEndEvent(url.toString())
            tmpCallback(event)
        }

        let lambdaData = Callback1Param<CString, Unit>(wrapper)

        unsafe {
            FfiOHOSAceFrameworkWebOnPageFinish(lambdaData.getID())
        }
        this
    }
    /**
     * Registers the supplied ArkTS object in javaScriptProxy into this Web component.
     *
     * @param { ?Array<(String) -> String> } funcList - An array of functions to register.
     * @param { ?String } name - The name of the JavaScript object.
     * @param { ?Array<String> } methodList - An array of method names to register.
     * @param { ?WebviewController } controller - The web view controller.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func javaScriptProxy(funcList!: ?Array<(String) -> String>, name!: ?String, methodList!: ?Array<String>,
        controller!: ?WebviewController): This {
        let tmpFuncList = funcList ?? []
        let tmpName = name ?? ""
        let tmpMethodList = methodList ?? []
        let tmpController = controller ?? WebviewController()
        unsafe {
            try(cname = LibC.mallocCString(tmpName).asResource()) {
                let vecFfi = FFIVectorString(tmpMethodList.size)
                for (i in 0..tmpMethodList.size) {
                    vecFfi.setElement(i, tmpMethodList[i])
                }

                let funcVec = FFIVectorInt64(tmpFuncList.size)
                for (i in 0..tmpFuncList.size) {
                    let lambdaData = WebProxyCallback({ data => tmpFuncList[i](data) })
                    funcVec.setElement(i, lambdaData.getID())
                }

                FfiOHOSAceFrameworkWebJavaScriptProxy(funcVec.getNativeHandle(), cname.value,
                    vecFfi.getNativeHandle(), tmpController.getID())
                vecFfi.free()
                funcVec.free()
            }
        }
        this
    }

    protected override func backgroundColorInner(value: ?ResourceColor): This {
        unsafe {
            FfiOHOSAceFrameworkWebBackgroundColor(transAppResourceToResourceColor(value ?? Color.Transparent))
        }
        this
    }
    /**
     * Sets the web dark mode. By default, web dark mode is disabled. When it is enabled,
     * the Web component enables the dark theme defined for web pages
     * if the theme has been defined in prefers-color-scheme of a media query,
     * and remains unchanged otherwise. To enable the forcible dark mode, use this API with forceDarkAccess.
     *
     * @param { ?WebDarkMode } mode - Web dark mode to set.
     *     Default value: WebDarkMode.Off.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func darkMode(mode: ?WebDarkMode): This {
        unsafe {
            FfiOHOSAceFrameworkWebDarkMode((mode ?? WebDarkMode.Off).getValue())
        }
        this
    }
    /**
     * Sets whether to enable forcible dark mode for the web page. This API is applicable only when dark mode is enabled in {
     *
     * @param { ?Bool } access - Sets whether to enable forcible dark mode for the web page.
     *      true means enable forcible dark mode for the web page.
     *      false means not enable forcible dark mode for the web page.
     *      The default value is false.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    public func forceDarkAccess(access: ?Bool): This {
        unsafe {
            FfiOHOSAceFrameworkWebForceDarkAccess(access ?? false)
        }
        this
    }

    protected override func rotateInner(x: ?Float32, y: ?Float32, z: ?Float32, angle: ?Float32, centerX: ?Length, centerY: ?Length): This {
        var cx = transAppResourceToLength(centerX ?? 50.percent)
        var cy = transAppResourceToLength(centerY ?? 50.percent)
        unsafe {
            FfiOHOSAceFrameworkWebSetRotate(
                CJSetRotate(x ?? 0.0, y ?? 0.0, z ?? 1.0, angle ?? 0.0,
                    cx.value, cx.unitType.getValue(), cy.value, cy.unitType.getValue()))
        }
        this
    }
}

// Mark the argument as consumed before invoking application code, even if it throws.
private class WebProxyCallback <: BaseCallBack {
    WebProxyCallback(let callback: (String) -> String) {
        registerSelf()
    }

    protected func invoke(argc: Int32, argv: CPointer<CPointer<Unit>>, res: CPointer<Unit>): Unit {
        if (argc != 1 || argv.isNull() || res.isNull()) {
            return
        }
        unsafe {
            let input = CPointer<CString>(argv.read()).read()
            let output = CPointer<CString>(res)
            output.write(CString(CPointer<UInt8>()))
            let data: String
            try {
                data = input.toString()
            } finally {
                LibC.free(input)
            }
            output.write(LibC.mallocCString(callback(data)))
        }
    }
}
