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

package ohos.arkui.component.rect

import ohos.arkui.component.shape.{CommonShapeMethodComponent}
import ohos.arkui.component.util.{transAppResourceToLength, toNativeOptionLength}
import ohos.base.{Length, LengthProp, NativeOptionLength, FFIVectorFloat64, FFIVectorInt32, VectorFloat64Handle, VectorInt32Handle}
import ohos.labels.{APILevel}
import ohos.device_info.{DeviceInfo}

foreign {
    func FfiOHOSAceFrameworkRectCreate(width: Float64, widthUnit: Int32, height: Float64, heightUnit: Int32): Unit

    func FfiOHOSAceFrameworkRectCreateEx(width: NativeOptionLength, height: NativeOptionLength): Unit

    func FfiOHOSAceFrameworkRectSetRadiusWidth(value: Float64, unit: Int32): Unit

    func FfiOHOSAceFrameworkRectSetRadiusHeight(value: Float64, unit: Int32): Unit

    func FfiOHOSAceFrameworkRectSetRadius(value: Float64, unit: Int32): Unit

    func FfiOHOSAceFrameworkRectSetRadiusArray(arrayValue: VectorFloat64Handle, arrayUnit: VectorInt32Handle): Unit

    func FfiOHOSAceFrameworkRectSetRadiusTupleArray(
        arrayWidthValue: VectorFloat64Handle,
        arrayWidthUnit: VectorInt32Handle,
        arrayHeightValue: VectorFloat64Handle,
        arrayHeightUnit: VectorInt32Handle
    ): Unit
}

/**
 * Round rect.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class Rect <: CommonShapeMethodComponent<Rect> & RectAttribute {
    /**
     * Initializes a Rect component with optional width and height.
     *
     * @param { ?Length } [width] - Width of the rectangle.
     * @param { ?Length } [height] - Height of the rectangle.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(width!: ?Length = None, height!: ?Length = None) {
        unsafe {
            if (DeviceInfo.sdkApiVersion >= 26) {
                let widthOpt = toNativeOptionLength(width)
                let heightOpt = toNativeOptionLength(height)
                FfiOHOSAceFrameworkRectCreateEx(widthOpt, heightOpt)
            } else {
                let width_ = transAppResourceToLength(width ?? 0.vp)
                let height_ = transAppResourceToLength(height ?? 0.vp)
                FfiOHOSAceFrameworkRectCreate(
                    width_.value,
                    width_.unitType.getValue(),
                    height_.value,
                    height_.unitType.getValue()
                )
            }
        }
    }
    /**
     * Sets the radius of the corner around the menu. When the radius is more than the menu width, the default border radius is used
     *
     * @param { ?Length } value - Radius width of the rectangle corners.
     * @returns { This } Returns the Rect instance.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func radiusWidth(value: ?Length): This {
        var value_ = transAppResourceToLength(value ?? 0.vp)
        unsafe {
            FfiOHOSAceFrameworkRectSetRadiusWidth(value_.value, value_.unitType.getValue())
        }
        this
    }
    /**
     * Sets the fillet height.
     *
     * @param { ?Length } value - Radius height of the rectangle corners.
     * @returns { This } Returns the Rect instance.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func radiusHeight(value: ?Length): This {
        var value_ = transAppResourceToLength(value ?? 0.vp)
        unsafe {
            FfiOHOSAceFrameworkRectSetRadiusHeight(value_.value, value_.unitType.getValue())
        }
        this
    }
    /**
     * Sets the radius of the corner around the menu.
     * When the radius is more than the menu width, the default border radius is used.
     *
     * @param { ?Length } value - the border radius.
     * @returns { This } Returns the Rect instance.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func radius(value: ?Length): This {
        var value_ = transAppResourceToLength(value ?? 0.vp)
        unsafe {
            FfiOHOSAceFrameworkRectSetRadius(value_.value, value_.unitType.getValue())
        }
        this
    }
    /**
     * Sets the radius of the corner around the menu.
     * When the radius is more than the menu width, the default border radius is used.
     *
     * @param { ?Array<Length> } value - the border radius.
     * @returns { This } Returns the Rect instance.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func radius(value: ?Array<Length>): This {
        let tmpValue = value ?? []
        var radiusArray_ = Array<Length>(tmpValue.size) {index => (transAppResourceToLength(tmpValue[index]))}
        let vecValueHandle = FFIVectorFloat64(radiusArray_.size)
        let vecUnitHandle = FFIVectorInt32(radiusArray_.size)
        for (i in 0..radiusArray_.size) {
            vecValueHandle.setElement(i, radiusArray_[i].value)
            vecUnitHandle.setElement(i, radiusArray_[i].unitType.getValue())
        }
        unsafe {
            FfiOHOSAceFrameworkRectSetRadiusArray(vecValueHandle.getNativeHandle(), vecUnitHandle.getNativeHandle())
        }
        vecValueHandle.free()
        vecUnitHandle.free()
        this
    }
    /**
     * Set the corner radius size.
     * Configures the radius width and height of each rectangle corner with individual values.
     *
     * @param { ?Array<(Length, Length)> } value - Array of radius values (width, height) for rectangle corners.
     * @returns { This } Returns itself.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func radius(value: ?Array<(Length, Length)>): This {
        let tmpValue = value ?? []
        var radiusArray_ = Array<(Length, Length)>(tmpValue.size) {
            index => (transAppResourceToLength(tmpValue[index][0]), transAppResourceToLength(tmpValue[index][1]))
        }

        let vecWidthValueHandle = FFIVectorFloat64(radiusArray_.size)
        let vecWidthUnitHandle = FFIVectorInt32(radiusArray_.size)
        let vecHeightValueHandle = FFIVectorFloat64(radiusArray_.size)
        let vecHeightUnitHandle = FFIVectorInt32(radiusArray_.size)
        for (i in 0..radiusArray_.size) {
            vecWidthValueHandle.setElement(i, if (radiusArray_[i][0].value < 0.0) {
                0.0
            } else {
                radiusArray_[i][0].value
            })
            vecWidthUnitHandle.setElement(i, radiusArray_[i][0].unitType.getValue())
            vecHeightValueHandle.setElement(i, if (radiusArray_[i][1].value < 0.0) {
                0.0
            } else {
                radiusArray_[i][1].value
            })
            vecHeightUnitHandle.setElement(i, radiusArray_[i][1].unitType.getValue())
        }
        unsafe {
            FfiOHOSAceFrameworkRectSetRadiusTupleArray(
                vecWidthValueHandle.getNativeHandle(),
                vecWidthUnitHandle.getNativeHandle(),
                vecHeightValueHandle.getNativeHandle(),
                vecHeightUnitHandle.getNativeHandle()
            )
        }
        vecWidthValueHandle.free()
        vecWidthUnitHandle.free()
        vecHeightValueHandle.free()
        vecHeightUnitHandle.free()
        this
    }

    protected override func initial() {}
}
