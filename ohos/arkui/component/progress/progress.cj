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

package ohos.arkui.component.progress

import ohos.arkui.component.common.{CommonMethodComponent, ProgressType}
import ohos.arkui.component.util.{transAppResourceToResourceColor, transAppResourceToLength, lessOrEqual, LENGTH_PERCENT}
import ohos.base.{VectorFloat64Handle, VectorInt32Handle, Length, ResourceColor, VectorUInt32Handle, LengthProp}
import ohos.labels.{APILevel}
import std.deriving.Derive
import ohos.business_exception.BusinessException

@C
struct RingStyle {
    RingStyle(
        let value: Float64,
        let unitType: Int32,
        let shadow: Bool,
        let status: Int32,
        let enableSmoothEffect: Bool,
        let enableScanEffect: Bool
    ) {}
}

@C
struct ScaleRingStyle {
    ScaleRingStyle(
        let strokeWidthValue: Float64,
        let strokeWidthUnit: Int32,
        let scaleCount: Int32,
        let scaleWidthValue: Float64,
        let scaleWidthUnit: Int32,
        let enableSmoothEffect: Bool
    ) {}
}

@C
struct LinearStyle {
    LinearStyle(
        let strokeWidthValue: Float64,
        let strokeWidthUnit: Int32,
        let radiusValue: Float64,
        let radiusUnit: Int32,
        let enableSmoothEffect: Bool,
        let enableScanEffect: Bool
    ) {}
}

@C
struct CapsuleStyle {
    CapsuleStyle(
        let borderColor: Float32,
        let borderWidthValue: Float64,
        let borderWidthUnit: Int32,
        let content: CString,
        let fontColor: Float32,
        let showDefaultPercentage: Bool,
        let enableSmoothEffect: Bool,
        let enableScanEffect: Bool,
        let fontSizeValue: Float64,
        let fontSizeUnit: Int32,
        let fontWeight: Int32,
        let fontStyle: Int32
    ) {}
}

foreign {
    func FfiOHOSAceFrameworkProgressCreate(value: Float64, total: Float64, `type`: Int32): Unit

    func FfiOHOSAceFrameworkProgressSetValue(value: Float64): Unit

    func FfiOHOSAceFrameworkProgressSetColor(color: UInt32): Unit

    func FfiOHOSAceFrameworkProgressSetBackgroundColor(color: UInt32): Unit

    func FfiOHOSAceFrameworkProgressSetStyle(strokeWidth: Float64, strokeWidthUnit: Int32, scaleCount: Int32,
        scaleWidth: Float64, scaleWidthUnit: Int32): Unit

    func FfiOHOSAceFrameworkProgressSetLinearStyle(linearStyle: LinearStyle): Unit

    func FfiOHOSAceFrameworkProgressSetCapsuleStyle(capsuleStyle: CapsuleStyle, family: CString): Unit

    func FfiOHOSAceFrameworkProgressSetScaleRingStyle(scaleRingStyle: ScaleRingStyle): Unit

    func FfiOHOSAceFrameworkProgressSetRingStyle(ringStyle: RingStyle): Unit

    func FfiOHOSAceFrameworkProgressSetEclipseStyle(enableSmoothEffect: Bool): Unit

    func FfiOHOSAceFrameworkProgressSetGradientColor(color: VectorUInt32Handle, number: VectorFloat64Handle,
        unitType: VectorInt32Handle): Unit

    func FfiOHOSAceFrameworkProgressResetColor(progressType: Int32): Unit

    func FfiOHOSAceFrameworkProgressResetBackgroundColor(progressType: Int32): Unit
}

/**
 * Current status of progress bar.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ProgressStatus {
    /**
     * Loading status.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Loading
    |
    /**
     * Processing status.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Progressing
    | ...

    func getValue(): Int32 {
        match (this) {
            case Progressing => 0
            case Loading => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Progress common style options.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
sealed interface CommonProgressStyleOptions {}

/**
 * Defines the ring style Options.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class RingStyleOptions <: CommonProgressStyleOptions {
    /**
     * Defines the strokeWidth property.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public var strokeWidth: ?Length

    /**
     * Enables progress shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public var shadow: ?Bool

    /**
     * The status of progress, default is PROGRESSING. Set to LOADING status will trigger the loading animation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public var status: ?ProgressStatus

    /**
     * Enable smooth effect.
     *
     * @default true
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public var enableSmoothEffect: ?Bool

    /**
     * Enable scan effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public var enableScanEffect: ?Bool

    /**
     * Constructor the ring style Options.
     *
     * @param { ?Length } strokeWidth - Stroke width of the ring. The default value is 4.0vp.
     * @param { ?Bool } shadow - Whether to enable shadow. The default value is false.
     * @param { ?ProgressStatus } status - Status of the progress. The default value is ProgressStatus.Progressing.
     * @param { ?Bool } enableSmoothEffect - Whether to enable smooth effect. The default value is true.
     * @param { ?Bool } enableScanEffect - Whether to enable scan effect. The default value is false.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(strokeWidth!: ?Length = None, shadow!: ?Bool = None, status!: ?ProgressStatus = None,
        enableSmoothEffect!: ?Bool = None, enableScanEffect!: ?Bool = None) {
        this.strokeWidth = transAppResourceToLength(strokeWidth ?? 4.vp)
        this.shadow = shadow ?? false
        this.status = status ?? ProgressStatus.Progressing
        this.enableSmoothEffect = enableSmoothEffect ?? true
        this.enableScanEffect = enableScanEffect ?? false
    }
}

/**
 * Defines Progress Component.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class Progress <: CommonMethodComponent<Progress> & ProgressAttribute {
    let mProgressType: ProgressType

    /**
     * Called when the progress bar is set.
     *
     * @param { ?Float64 } value - Current progress value. The default value is 0.
     * @param { ?Float64 } total - Total progress value. The default value is 100.
     * @param { ?ProgressType } progressType - Type of the progress bar. The default value is ProgressType.Linear.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(value!: ?Float64, total!: ?Float64 = None, progressType!: ?ProgressType = None) {
        let tmpProgressType = progressType ?? ProgressType.Linear
        this.mProgressType = tmpProgressType
        unsafe {
            FfiOHOSAceFrameworkProgressCreate(value ?? 0.0, total ?? 100.0, tmpProgressType.getValue())
        }
    }

    /**
     * Called when the current progress value is set.
     *
     * @param { ?Float64 } value - Current progress value.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func value(value: ?Float64): This {
        unsafe {
            FfiOHOSAceFrameworkProgressSetValue(value ?? 0.0)
        }
        this
    }

    /**
     * Called when the progress bar foreground is set.
     *
     * @param { ?ResourceColor } value - indicates the color of the progress.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func color(value: ?ResourceColor): This {
        if (let Some(v) <- value) {
            unsafe {
                FfiOHOSAceFrameworkProgressSetColor(transAppResourceToResourceColor(v))
            }
        } else {
            unsafe {
                FfiOHOSAceFrameworkProgressResetColor(this.mProgressType.getValue())
            }
        }
        this
    }

    protected override func backgroundColorInner(color: ?ResourceColor): This {
        if (let Some(v) <- color) {
            unsafe {
                FfiOHOSAceFrameworkProgressSetBackgroundColor(transAppResourceToResourceColor(v))
            }
        } else {
            unsafe {
                FfiOHOSAceFrameworkProgressResetBackgroundColor(this.mProgressType.getValue())
            }
        }
        this
    }

    /**
     * Called when the style of progress bar is set.
     *
     * @param { ?Length } [strokeWidth] - Stroke width of the progress bar. The default value is 4.0vp.
     * @param { ?Int32 } [scaleCount] - Number of scale intervals. The default value is 120.
     * @param { ?Length } [scaleWidth] - Width of each scale. The default value is 2.0vp.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func style(strokeWidth!: ?Length = None, scaleCount!: ?Int32 = None, scaleWidth!: ?Length = None): This {
        var strokeWidth_ = transAppResourceToLength(strokeWidth ?? 4.vp)
        if (lessOrEqual(strokeWidth_.value, 0.0) || strokeWidth_.unitType.getValue() == LENGTH_PERCENT || mProgressType == ProgressType.Capsule) {
            strokeWidth_ = 4.vp
        }
        var scaleCount_ = scaleCount ?? 120
        if (scaleCount_ <= 1) {
            scaleCount_ = 120
        }
        var scaleWidth_ = transAppResourceToLength(scaleWidth ?? 2.vp)
        if (lessOrEqual(scaleWidth_.value, 0.0) || scaleWidth_.value > strokeWidth_.value || scaleWidth_.unitType.getValue() == LENGTH_PERCENT) {
            scaleWidth_ = 2.vp
        }
        if (mProgressType != ProgressType.ScaleRing && mProgressType != ProgressType.Eclipse) {
            scaleCount_ = 120
            scaleWidth_ = 2.vp
        }
        unsafe {
            FfiOHOSAceFrameworkProgressSetStyle(strokeWidth_.value, strokeWidth_.unitType.getValue(), scaleCount_,
                scaleWidth_.value, scaleWidth_.unitType.getValue())
        }
        this
    }

    // progress does not need to implement pop function
    protected override func pop(): Unit {}

    /**
     * Called when the style of progress bar is set.
     *
     * @param { ?RingStyleOptions } value - Indicates the style of the progress.
     * @returns { This }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func style(value: ?RingStyleOptions): This {
        let tmpValue = value ?? RingStyleOptions()
        unsafe {
            FfiOHOSAceFrameworkProgressSetRingStyle(
                RingStyle((tmpValue.strokeWidth ?? 4.vp).value, (tmpValue.strokeWidth ?? 4.vp).unitType.getValue(),
                    tmpValue.shadow ?? false, (tmpValue.status ?? ProgressStatus.Progressing).getValue(),
                    tmpValue.enableSmoothEffect ?? true, tmpValue.enableScanEffect ?? false))
        }
        this
    }
}
