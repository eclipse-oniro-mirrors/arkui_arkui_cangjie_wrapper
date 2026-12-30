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

package ohos.base

import ohos.labels.{APILevel}
import ohos.business_exception.BusinessException

var _transAppResourceToResourceColor: ?(ResourceColor) -> UInt32 = None

// Register the function to convert AppResource to ResourceColor. And add register function to avoid dependency cycle.
protected func registerTransAppResourceToResourceColor(fn: (ResourceColor) -> UInt32): Unit {
    _transAppResourceToResourceColor = fn
}

/**
 * Instantiate the ColorMetrics class using ResourceColor
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public interface ResourceColor {
    /**
     * The value type of ResourceColor.
     * @returns { UInt32 } - Color value in rgba
     * @throws { BusinessException } 100001 - Internal error.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    func toUInt32(): UInt32 {
        match (_transAppResourceToResourceColor) {
            case Some(fn) => fn(this)
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

extend Int64 <: ResourceColor {
    /**
     * The hexadecimal value of the color.
     *
     * @returns { UInt32 } The rgba value of color.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @OverflowWrapping
    public func toUInt32(): UInt32 {
        return Color.alphaAdapt(UInt32(this))
    }
}

extend UInt32 <: ResourceColor {
    /**
     * The hexadecimal value of the color.
     *
     * @returns { UInt32 } The rgba value of color.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func toUInt32(): UInt32 {
        return Color.alphaAdapt(this)
    }
}

/**
 * Common class of color.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class Color <: ResourceColor {
    private var value_: UInt32 = 0

    /**
     * Black.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Black: Color = Color(0xff000000)

    /**
     * Blue.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Blue: Color = Color(0xff0000ff)

    /**
     * Gray.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Gray: Color = Color(0xff808080)

    /**
     * Green.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Green: Color = Color(0xff008000)

    /**
     * Red.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Red: Color = Color(0xffff0000)

    /**
     * White.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let White: Color = Color(0xffffffff)

    /**
     * Transparent.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Transparent: Color = Color(0, 0, 0, alpha: 0.0)

    /**
     * Grey.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Grey: Color = Color(0xff808080)

    /**
     * Orange.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Orange: Color = Color(0xffffa500)

    /**
     * Yellow.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public static let Yellow: Color = Color(0xffffff00)

    /**
     * Constructor of Color.
     *
     * @param { UInt8 } red - Red component of color
     * @param { UInt8 } green - Green component of color
     * @param { UInt8 } blue - Blue component of color
     * @param { ?Float32 } alpha - Alpha component of color
     * @default alpha - 1.0
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(red: UInt8, green: UInt8, blue: UInt8, alpha!: ?Float32 = None) {
        let tmpAlpha = alpha ?? 1.0

        let a: UInt32 = match {
            case tmpAlpha > 1.0 => 0xff
            case tmpAlpha < 0.0 => 0
            case _ => UInt32(tmpAlpha * Float32(0xff))
        } << 24
        let r: UInt32 = UInt32(red) << 16
        let g: UInt32 = UInt32(green) << 8
        let b: UInt32 = UInt32(blue)
        this.value_ = a + r + g + b
    }

    /**
     * Constructor of Color.
     *
     * @param { UInt32 } value - The rgba value of color
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(value: UInt32) {
        this.value_ = alphaAdapt(value)
    }

    protected static func alphaAdapt(origin: UInt32): UInt32 {
        var result: UInt32 = origin
        if ((origin >> 24) == 0) {
            result = origin | 0xff000000
        }
        return result
    }

    /**
     * The hexadecimal value of the color.
     *
     * @returns { UInt32 } The rgba value of color.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func toUInt32(): UInt32 {
        this.value_
    }
}
