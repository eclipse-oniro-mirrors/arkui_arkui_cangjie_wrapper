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

// The Cangjie API is in Beta. For details on its capabilities and limitations, please refer to the README file.

package ohos.arkui.component.canvas

import ohos.arkui.component.common.{LengthMetricsUnit}
import ohos.base.{FFIVectorUInt8, VectorUInt8Handle}
import ohos.ffi.{RemoteDataLite, releaseFFIData}
import ohos.labels.{APILevel}

foreign {
    func FfiOHOSAceFrameworkCanvasImageDataCtor(width: Float64, height: Float64, handle: VectorUInt8Handle, unit: Int32): Int64

    func FfiOHOSAceFrameworkCanvasImageDataCtorWithNoData(width: Float64, height: Float64, unit: Int32): Int64

    func FfiOHOSAceFrameworkCanvasImageDataGetHeight(id: Int64): Int32

    func FfiOHOSAceFrameworkCanvasImageDataGetWidth(id: Int64): Int32

    func FfiOHOSAceFrameworkCanvasImageDataGetData(id: Int64): VectorUInt8Handle
}

/**
 * Image data object.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class ImageData <: RemoteDataLite {
    private var isValid_ = false
    /**
     * The width of the image source.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public prop width: Int32 {
        get() {
            if (!isValid_) {
                return 0
            }
            unsafe {
                FfiOHOSAceFrameworkCanvasImageDataGetWidth(this.getID())
            }
        }
    }

    /**
     * The height of the image source.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public prop height: Int32 {
        get() {
            if (!isValid_) {
                return 0
            }
            unsafe {
                FfiOHOSAceFrameworkCanvasImageDataGetHeight(this.getID())
            }
        }
    }

    /**
     * Array containing image pixel data.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public prop data: Array<UInt8> {
        get() {
            if (!isValid_) {
                return []
            }
            unsafe {
                let res = FFIVectorUInt8(FfiOHOSAceFrameworkCanvasImageDataGetData(this.getID()))
                let list = Array<UInt8>(res.getSize(), {i => res.getElement(i)})
                res.free()
                list
            }
        }
    }

    /**
     * Create an ImageData object based on the input parameters.
     *
     * @param { ?Float64 } width - Width of the image.
     * @param { ?Float64 } height - Height of the image.
     * @param { ?Array<UInt8> } data - Data of the image. If this parameter is not specified, the default value is a black rectangular image.
     * @param { ?LengthMetricsUnit } unit - the unit mode
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(width: ?Float64, height: ?Float64, data!: ?Array<UInt8>,
        unit!: ?LengthMetricsUnit = None) {
        let id = unsafe {
            let tmpWidth = width ?? 0.0
            let tmpHeight = height ?? 0.0
            let tmpData = data ?? []
            let tmpUnit = unit ?? LengthMetricsUnit.Default
            var vecValueHandle = FFIVectorUInt8(tmpData.size)
            for (i in 0..tmpData.size) {
                vecValueHandle.setElement(i, tmpData[i])
            }
            let id = FfiOHOSAceFrameworkCanvasImageDataCtor(tmpWidth, tmpHeight, vecValueHandle.getNativeHandle(),
                tmpUnit.getValue())
            vecValueHandle.free()
            id
        }
        if (id > 0) {
            isValid_ = true
            dataInit(id)
        }
    }

    /**
     * Create an ImageData object based on the input parameters.
     *
     * @param { ?Float64 } width - Width of the image.
     * @param { ?Float64 } height - Height of the image.
     * @param { ?LengthMetricsUnit } unit - the unit mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(width: ?Float64, height: ?Float64, unit!: ?LengthMetricsUnit = None) {
        let id = unsafe {
            FfiOHOSAceFrameworkCanvasImageDataCtorWithNoData(width ?? 0.0, height ?? 0.0,
                (unit ?? LengthMetricsUnit.Default).getValue())
        }
        if (id > 0) {
            isValid_ = true
            dataInit(id)
        }
    }

    init(selfID: Int64) {
        super(selfID)
        isValid_ = true
    }

    ~init() {
        if (isValid_) {
            releaseFFIData(myDataId)
        }
    }
}
