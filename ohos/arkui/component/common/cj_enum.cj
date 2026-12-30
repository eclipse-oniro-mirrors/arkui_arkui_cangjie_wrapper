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

package ohos.arkui.component.common

import ohos.labels.{APILevel, Hide}
import std.deriving.Derive
import ohos.business_exception.BusinessException

/**
 * indexer align property.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum IndexerAlign {
    /**
     * Right to left
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * From left to right
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * A dialog box is displayed on the start of the index bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Start
    |
    /**
     * A dialog box is displayed on the end of the index bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Left => 0
            case Right => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the type of input box.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum InputType {
    /**
     * Default State
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Pure digital input mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Number
    |
    /**
     * E-mail address input mode.
     *
     * NOTE:
     * This mode accepts only digits, letters, underscores (_), dots (.),
     * and the following special characters: ! # $ % & ' " * + - / = ? ^ ` { | } ~ @ (which can only appear once)
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Email
    |
    /**
     * Password entry mode.
     *
     * NOTE:
     * An eye icon is used to show or hide the password.
     * By default, the entered characters are temporarily shown before being obscured by dots;
     * The password input mode does not support underlines.
     * If Password Vault is enabled, autofill is available for the username and password.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Password
    |
    /**
     * Phone number entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PhoneNumber
    |
    /**
     * Number Password entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    NumberPassword
    |
    /**
     * Screen Lock Password entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    ScreenLockPassword
    |
    /**
     * UserName entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    UserName
    |
    /**
     * NewPassword entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    NewPassword
    |
    /**
     * Number decimal entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    NumberDecimal
    |
    /**
     * URL entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Url
    |
    /**
     * One time code mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    OneTimeCode
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case Number => 1
            case Email => 2
            case Password => 3
            case PhoneNumber => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the type of soft keyboard.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum EnterKeyType {
    /**
     * Go.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Go |
    /**
     * search component type
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Search |
    /**
     * Send.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Send |
    /**
     * Next.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Next |
    /**
     * After refresh, return to the initial state.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Done |
    /**
     * Showed as 'previous' pattern.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Previous |
    /**
     * Showed as 'new line' pattern.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NewLine | ...

    protected func getValue(): Int32 {
        match (this) {
            case Go => 2
            case Search => 3
            case Send => 4
            case Next => 5
            case Done => 6
            case Previous => 7
            case NewLine => 8
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * FlexDirection enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FlexDirection {
    /**
     * The main axis is consistent with the row direction as the layout mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Row |
    /**
     * The main axis is consistent with the column direction as the layout mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Column |
    /**
     * The layout is in the opposite direction to the Row direction.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RowReverse |
    /**
     * Layout in the opposite direction to the column.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ColumnReverse |
    ...

    protected func getValue(): Int32 {
        match (this) {
            case Row => 0
            case Column => 1
            case RowReverse => 2
            case ColumnReverse => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * FlexWrap enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FlexWrap {
    /**
     * The Flex container has a single row/column layout of elements, and children are not allowed to go beyond the container.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NoWrap |
    /**
     * The elements of the Flex container are arranged in multiple rows or columns, and the sub-items are allowed to exceed the container.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Wrap |
    /**
     * The elements of the Flex container are arranged in reverse multiple rows/columns, and children are allowed to exceed the container.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    WrapReverse |
    ...

    protected func getValue(): Int32 {
        match (this) {
            case NoWrap => 0
            case Wrap => 1
            case WrapReverse => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * FlexAlign enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FlexAlign {
    /**
     * The value of menu align type start
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start |
    /**
     * The elements are centered in the direction of the principal axis,
     * and the first element is the same distance from the beginning of the row as the last element is from the end of the row.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center |
    /**
     * Align the head of the cross axis direction.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End |
    /**
     * Elastic elements are evenly distributed in the direction of the Flex principal axis,
     * with the same distance between adjacent elements.
     * The first element aligns with the beginning of the line, and the last element aligns with the end of the line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpaceBetween |
    /**
     * Elastic elements are evenly distributed in the direction of the Flex principal axis,
     *  with the same distance between adjacent elements. Half the distance between adjacent elements as the distance between
     * the first element and the distance between the last element and the end of the row.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpaceAround |
    /**
     * Elements in the Flex axis direction are evenly spaced.
     * The spacing between adjacent elements, the spacing between the first element and the beginning of the row,
     * and the spacing between the last element and the end of the row are the same.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpaceEvenly | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 1
            case Center => 2
            case End => 3
            case SpaceBetween => 4
            case SpaceAround => 5
            case SpaceEvenly => 6
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * ItemAlign enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ItemAlign {
    /**
     * Defines menu automatically haptic feedback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    |
    /**
     * Start edge of the window,
     * which is the left edge for left-to-right scripts and the right edge for right-to-left scripts.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * The element is centered in the Flex container with the cross axis direction aligned.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * End edge of the window,
     * which is the right edge for left-to-right scripts and the left edge for right-to-left scripts.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * The source image's slices are stretched to fill the border box.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Stretch
    |
    /**
     * Element In the Flex container, the cross-axis direction text baseline is aligned.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Baseline
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Auto => 0
            case Start => 1
            case Center => 2
            case End => 3
            case Stretch => 4
            case Baseline => 5
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the type of status button.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ToggleType {
    /**
     * Checkbox
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Checkbox |
    /**
     * Switch component type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Switch |
    /**
     * The two ends of the dividing line are parallel lines.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Button |
    ...

    protected func getValue(): Int32 {
        match (this) {
            case Checkbox => 0
            case Switch => 1
            case Button => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Text style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FontStyle {
    /**
     * Default style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Italic style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Italic
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case Italic => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): FontStyle {
        match (value) {
            case 0 => Normal
            case 1 => Italic
            case _ => Normal
        }
    }

    protected static func parseFromString(value: String): FontStyle {
        match (value) {
            case "italic" => Normal
            case "normal" => Italic
            case _ => Normal
        }
    }
}

/**
 * Alignment enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Alignment {
    /**
     * Top Start.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopStart
    |
    /**
     * The top is centered horizontally
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Top tail end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopEnd
    |
    /**
     * Effective only for the starting edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Center sheet.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * End edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * Bottom starting end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomStart
    |
    /**
     * From the top down
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Bottom end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomEnd
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case TopStart => 0
            case Top => 1
            case TopEnd => 2
            case Start => 3
            case Center => 4
            case End => 5
            case BottomStart => 6
            case Bottom => 7
            case BottomEnd => 8
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * HorizontalAlign enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum HorizontalAlign {
    /**
     * Effective only for the starting edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Center alignment. The default alignment mode is used.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Effective only for the end edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 1
            case Center => 2
            case End => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * VerticalAlign enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum VerticalAlign {
    /**
     * Top edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Center sheet.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Bottom edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Top => 1
            case Center => 2
            case Bottom => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The font weight of the text.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FontWeight {
    /**
     * Normal font. Equivalent to a digital value of 400.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Bold. Equivalent to a numeric value of 700.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bold
    |
    /**
     * Defines a value that is heavier than [Inherited Value].
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bolder
    |
    /**
     * Defines a lighter value than [Inherited Value].
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Lighter
    |
    /**
     * The sheet height is half of the screen height.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Medium
    |
    /**
     * Defines a more general value than [Inherited Value].
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Regular
    |
    /**
     * Defines a FontWeight value W100.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W100
    |
    /**
     * Defines a FontWeight value W200.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W200
    |
    /**
     * Defines a FontWeight value W300.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W300
    |
    /**
     * Defines a FontWeight value W400.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W400
    |
    /**
     * Defines a FontWeight value W500.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W500
    |
    /**
     * Defines a FontWeight value W600.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W600
    |
    /**
     * Defines a FontWeight value W700.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W700
    |
    /**
     * Defines a FontWeight value W800.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W800
    |
    /**
     * Defines a FontWeight value W900.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    W900
    | ...

    protected func getValue(): String {
        match (this) {
            case Normal => "normal"
            case Bold => "bold"
            case Bolder => "bolder"
            case Lighter => "lighter"
            case Medium => "medium"
            case Regular => "regular"
            case W100 => "100"
            case W200 => "200"
            case W300 => "300"
            case W400 => "400"
            case W500 => "500"
            case W600 => "600"
            case W700 => "700"
            case W800 => "800"
            case W900 => "900"
            case _ => "400"
        }
    }

    protected func getValueInt(): UInt32 {
        match (this) {
            case Bold => 0
            case Bolder => 1
            case Lighter => 2
            case Medium => 3
            case Regular => 4
            case W100 => 5
            case W200 => 6
            case W300 => 7
            case W400 => 8
            case W500 => 9
            case W600 => 10
            case W700 => 11
            case W800 => 12
            case W900 => 13
            case _ => 8
        }
    }

    protected static func parseValue(value: Int32): FontWeight {
        match (value) {
            case 0 => W100
            case 1 => W200
            case 2 => W300
            case 3 => W400
            case 4 => W500
            case 5 => W600
            case 6 => W700
            case 7 => W800
            case 8 => W900
            case 9 => Bold
            case 10 => Normal
            case 11 => Bolder
            case 12 => Lighter
            case 13 => Medium
            case 14 => Regular
            case _ => Normal
        }
    }
}

/**
 * Declare the location of the bar chart.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BarPosition {
    /**
     * Start edge of the window, which is the left edge for left-to-right
     * scripts and the right edge for right-to-left scripts.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start |
    /**
     * End edge of the window, which is the right edge for left-to-right scripts
     * and the left edge for right-to-left scripts.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End |
    ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case End => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the graphic format of the bar chart.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BarMode {
    /**
     * The width of each tab is determined by equally dividing the number of tabs by the bar width
     * (or bar height in the vertical layout).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Fixed
    |
    /**
     * The width of each tab is determined by the actual layout. The tabs are scrollable in the following case:
     * In horizontal layout, the total width exceeds the tab bar width; in vertical layout,
     * the total height exceeds the tab bar height.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Scrollable
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Fixed => 0
            case Scrollable => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Define the type of shadow.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ShadowType {
    /**
     * Define a color type of shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Color |
    /**
     * Blur.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Blur |
    ...

    protected func getValue(): UInt32 {
        match (this) {
            case Color => 0
            case Blur => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Type of text modifier.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextDecorationType {
    /**
     * Show none style
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Underline the words.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Underline
    |
    /**
     * Text is in all uppercase.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Overline
    |
    /**
     * A modifier line that passes through the text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LineThrough
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Underline => 1
            case Overline => 2
            case LineThrough => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): TextDecorationType {
        match (value) {
            case 0 => None
            case 1 => Underline
            case 2 => Overline
            case 3 => LineThrough
            case _ => None
        }
    }
}

/**
 * Alignment of text.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextAlign {
    /**
     * Effective only for the starting edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Center sheet.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Effective only for the end edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * Justify the text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Justify
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case Center => 1
            case End => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): TextAlign {
        match (value) {
            case 0 => Start
            case 1 => Center
            case 2 => End
            case _ => Start
        }
    }
}

/**
 * Declare how text overflows.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextOverflow {
    /**
     * When the text overflows its dimensions, the text will be cropped and displayed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Clip
    |
    /**
     * If the text overflows its dimensions, the text that cannot be displayed shall be replaced by ellipsis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ellipsis
    |
    /**
     * Sheet will not aovid keyboard.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * When the text overflows its dimensions, the text will scroll for displaying.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Marquee
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Clip => 0
            case Ellipsis => 1
            case None => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum of word break.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum WordBreak {
    /**
     * By default, CJK text can be wrapped between any 2 characters, and non-CJK text can only be wrapped in spaces.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Non-CJK text be wrapped at any character.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BreakAll
    |
    /**
     * Non-CJK text can be wrapped at any character
     * and if a complete word can be preserved in space breaks, the word must be kept on the line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BreakWord
    |
    /**
     * For supported languages, line breaks can be performed by syllables.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Hyphenation
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case BreakAll => 1
            case BreakWord => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): WordBreak {
        match (value) {
            case 0 => Normal
            case 1 => BreakAll
            case 2 => BreakWord
            case _ => Normal
        }
    }
}

/**
 * ImageRepeat enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageRepeat {
    /**
     * Do not draw the picture again.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NoRepeat
    |
    /**
     * Repeat the drawing only on the horizontal axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    X
    |
    /**
     * Repeat the drawing only on the vertical axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Y
    |
    /**
     * Draw the picture repeatedly on both axes.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    XY
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case NoRepeat => 0
            case X => 1
            case Y => 2
            case XY => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * ImageSize enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageSize {
    /**
     * Keep the aspect ratio to zoom out or zoom in so that the image is completely displayed within the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Contain
    |
    /**
     * Keep the aspect ratio to zoom out or zoom in so that both sides of the image are greater than or equal to the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Cover
    |
    /**
     * Defines menu automatically haptic feedback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    |
    /**
     * Zoom in or out without maintaining the aspect ratio so that the image fills the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Fill
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Contain => 0
            case Cover => 1
            case Auto => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * enum Shadow style
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ShadowStyle {
    /**
     * Defines the super small default shadow style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterDefaultXS
    |
    /**
     * Defines the small default shadow style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterDefaultSM
    |
    /**
     * Medium shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterDefaultMD
    |
    /**
     * Large shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterDefaultLG
    |
    /**
     * Floating medium shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterFloatingSM
    |
    /**
     * Floating medium shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OuterFloatingMD
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case OuterDefaultXS => 0
            case OuterDefaultSM => 1
            case OuterDefaultMD => 2
            case OuterDefaultLG => 3
            case OuterFloatingSM => 4
            case OuterFloatingMD => 5
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Letter type in text.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextCase {
    /**
     * The default is normal.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Bilinear Interpolation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LowerCase
    |
    /**
     * The text is all uppercase.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    UpperCase
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case LowerCase => 1
            case UpperCase => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Border Style
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BorderStyle {
    /**
     * Shows as a solid line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Solid
    |
    /**
     * Shows as a series of short square dashed lines.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Dashed
    |
    /**
     * Dotted border. The radius of a dot is half of outlineWidth.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Dotted
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Solid => 0
            case Dashed => 1
            case Dotted => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Image display mode.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageFit {
    /**
     * Zoom in or out without maintaining the aspect ratio so that the image fills the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Fill
    |
    /**
     * Keep the aspect ratio to zoom out or zoom in so that the image is completely displayed within the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Contain
    |
    /**
     * Keep the aspect ratio to zoom out or zoom in so that both sides of the image are greater than or equal to the display boundary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Cover
    |
    /**
     * Modal modal automatically.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    |
    /**
     * None mode. Source and target staty in the original level in the hierarchy during geometry transition.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Keep the aspect ratio displayed, and the image zooms out or remains unchanged.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ScaleDown
    |
    /**
     * Top Start.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    TopStart
    |
    /**
     * The top is centered horizontally.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Top
    |
    /**
     * Top tail end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    TopEnd
    |
    /**
     * The starting end is centered longitudinally.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Start
    |
    /**
     * Center horizontal and vertical.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Center
    |
    /**
     * The tail end is centered longitudinally.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    End
    |
    /**
     * Bottom starting end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    BottomStart
    |
    /**
     * The bottom is centered horizontally.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Bottom
    |
    /**
     * Bottom end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    BottomEnd
    |
    /**
     * Matrix of Image.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Matrix
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Fill => 0
            case Contain => 1
            case Cover => 2
            case Auto => 3
            case None => 5
            case ScaleDown => 6
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): ImageFit {
        match (value) {
            case 0 => Fill
            case 1 => Contain
            case 2 => Cover
            case 3 => Auto
            case 5 => None
            case 6 => ScaleDown
            case _ => Auto
        }
    }
}

/**
 * Sets the horizontal layout of elements.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Direction {
    /**
     * Elements are laid out from left to right.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ltr
    |
    /**
     * Elements are laid out from right to left.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Rtl
    |
    /**
     * Automatically resize preview based on the layout area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Ltr => 0
            case Rtl => 1
            case Auto => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enumerates the scrolling directions.
 * Defines the allowed scroll directions for scrollable components.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ScrollDirection {
    /**
     * Longitudinal arrangement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Vertical
    |
    /**
     * Horizontal arrangement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Horizontal
    |
    /**
     * Scrolling is disabled.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Free scrolling is supported.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Free
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Vertical => 0
            case Horizontal => 1
            case None => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Content scroll direction.
 * Specifies the orientation of scroll bars in scrollable components.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ScrollBarDirection {
    /**
     * Vertical scrolling is supported.
     * The scroll bar is oriented vertically, indicating content that can be scrolled up and down.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Vertical
    |
    /**
     * Horizontal scrolling is supported.
     * The scroll bar is oriented horizontally, indicating content that can be scrolled left and right.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Horizontal
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Vertical => 0
            case Horizontal => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * State triggered by the event.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SliderChangeMode {
    /**
     * The user touches or clicks the thumb.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Begin
    |
    /**
     * The user is dragging the slider.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Moving
    |
    /**
     * The user stops dragging the slider by lifting their finger or releasing the mouse device.
     * NOTE:
     * The trigger occurs when an invalid value is restored to the default value, that is, when the value is set to
     * less than min or greater than max.
     *
     * Triggered when the user completes their interaction with the slider, releasing the thumb control.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * The user moves the thumb by touching or clicking the track
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Click
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Begin => 0
            case Moving => 1
            case End => 2
            case Click => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func setValue(value: Int32): SliderChangeMode {
        match (value) {
            case 0 => SliderChangeMode.Begin
            case 1 => SliderChangeMode.Moving
            case 2 => SliderChangeMode.End
            case _ => SliderChangeMode.Click
        }
    }
}

/**
 * Style of the slider thumb and track.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SliderStyle {
    /**
     * The thumb is on the track.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OutSet
    |
    /**
     * The thumb is in the track.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    InSet
    |
    /**
     * There is no thumb.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case OutSet => 0
            case InSet => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Cubic interpolation offers the highest interpolation quality, but may impact image rendering speed.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageInterpolation {
    /**
     * Not a special node or other media types.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Cubic interpolation offers the highest interpolation quality, but may impact image rendering speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    High
    |
    /**
     * MipMap Interpolation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Medium
    |
    /**
     * Bilinear Interpolation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Low
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case High => 1
            case Medium => 2
            case Low => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Used to set the status of the scroll bar.
 * Controls the visibility behavior of scroll bars in scrollable components.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BarState {
    /**
     * Not displayed
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Off
    |
    /**
     * On-demand display (displayed when you touch it and disappears after 2 seconds).
     * The scroll bar is hidden by default, but appears when the user interacts with the scrollable area
     * and automatically disappears after a short timeout period.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    |
    /**
     * Resident display
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    On
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Off => 0
            case Auto => 1
            case On => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Controls the display or hide of the current component.
 * Defines the visibility states of UI components, affecting both rendering and layout behavior.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Visibility {
    /**
     * Show
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Visible
    |
    /**
     * Hide, but participate in layout for placeholder.
     * The component is visually hidden but still occupies space in the layout as a placeholder.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Hidden
    |
    /**
     * The edge of the viewport is in the position of none.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Visible => 0
            case Hidden => 1
            case None => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * LineCapStyle enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum LineCapStyle {
    /**
     * The two ends of the dividing line are parallel lines
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Butt
    |
    /**
     * Connect path segments using sharp corners.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Round
    |
    /**
     * Extends half a circle at the end of the path with a width equal to half the dividing line width and a height equal to the dividing line width.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Square
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Butt => 0
            case Round => 1
            case Square => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Type of progress bar
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ProgressType {
    /**
     * Linear progress bar style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Linear
    |
    /**
     * Ring progress bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ring
    |
    /**
     * Eclipse progress bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Eclipse
    |
    /**
     * ScaleRing progress bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ScaleRing
    |
    /**
     * Capsule progress bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Capsule
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Linear => 0
            case Ring => 1
            case Eclipse => 2
            case ScaleRing => 3
            case Capsule => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Defines the drag preview mode.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageRenderMode {
    /**
     * Render according to the original image, including colors.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Original
    |
    /**
     * Render the image as a template image, ignoring the color information of the image.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Template
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Original => 0
            case Template => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Route jump.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum NavigationType {
    /**
     * Create a new page to cover the current. The old page is remained and kept in the stack.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Push
    |
    /**
     * Replace page.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Replace
    |
    /**
     * Mouse Back Button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Back
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Push => 1
            case Replace => 2
            case Back => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the size of the swiper on the spindle.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SwiperDisplayMode {
    /**
     * The source image's slices are stretched to fill the border box.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Stretch
    |
    /**
     * The rotation chart is self linear.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    AutoLinear
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Stretch => 0
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the animation playback mode. By default, the animation starts to play again after the playback is complete.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Curve {
    /**
     * Indicates that the speed of the animation is the same from start to finish.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Linear
    |
    /**
     * Indicates that the animation starts at a low speed, then accelerates, and then slows down before it ends, CubicBezier(0.25, 0.1, 0.25, 1.0).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ease
    |
    /**
     * Indicates that the animation starts at a low speed, CubicBezier(0.42, 0.0, 1.0, 1.0).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EaseIn
    |
    /**
     * Indicates that the animation ends at a low speed, CubicBezier(0.0, 0.0, 0.78, 1.0).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EaseOut
    |
    /**
     * Indicates that the animation starts and ends at a slow speed, CubicBezier(0.42, 0.0, 0.78, 1.0)
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EaseInOut
    |
    /**
     * Slow-in, fast-out
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FastOutSlowIn
    |
    /**
     * Linear Out Slow In
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LinearOutSlowIn
    |
    /**
     * Fast Out Linear In.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FastOutLinearIn
    |
    /**
     * Extreme Deceleration.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ExtremeDeceleration
    |
    /**
     * Sharp.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Sharp
    |
    /**
     * Rhythm.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Rhythm
    |
    /**
     * Smooth.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Smooth
    |
    /**
     * Damping curve, CubicBezier(0.2, 0.0, 0.2, 1.0).
     * Animation curve that mimics physical damping behavior.
     * Provides a natural spring-like motion that overshoots slightly before settling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Friction
    | ...

    protected func getValue(): String {
        match (this) {
            case Linear => "linear"
            case Ease => "ease"
            case EaseIn => "ease-in"
            case EaseOut => "ease-out"
            case EaseInOut => "ease-in-out"
            case FastOutSlowIn => "fast-out-slow-in"
            case LinearOutSlowIn => "linear-out-slow-in"
            case FastOutLinearIn => "fast-out-linear-in"
            case ExtremeDeceleration => "extreme-deceleration"
            case Sharp => "sharp"
            case Rhythm => "rhythm"
            case Smooth => "smooth"
            case Friction => "friction"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sliding effect
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum EdgeEffect {
    /**
     * Elastic physical action, sliding to the edge can continue to slide for a distance based on the initial speed or touch event, and spring back when released.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Spring
    |
    /**
     * Fade.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Fade
    |
    /**
     * The edge of the viewport is in the position of none.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Spring => 0
            case Fade => 1
            case None => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Edge.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Edge {
    /**
     * The top is centered horizontally.
     * Refers to the top edge of a component or container, typically used for positioning elements at the top center.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Align the head of the cross axis direction.
     * Refers to the start edge in the cross axis direction, which is left in LTR layouts and right in RTL layouts.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * The bottom is centered horizontally.
     * Refers to the bottom edge of a component or container, typically used for positioning elements at the bottom center.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Align the head of the cross axis direction.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * Center horizontal and vertical.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Center
    |
    /**
     * Cross axis direction text baseline alignment.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Baseline
    |
    /**
     * Middle
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Middle
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Top => 0
            case Bottom => 2
            case Start => 4
            case End => 6
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func setValue(value: Int32): Edge {
        match (value) {
            case 0 => Edge.Top
            case 2 => Edge.Bottom
            case 4 => Edge.Start
            case 6 => Edge.End
            case _ => Edge.Top
        }
    }
    
    protected static func parseFromScrollEdge(value: Int32): Edge {
        match (value) {
            case 0 => Edge.Top
            case 1 => Edge.Start
            case 2 => Edge.Bottom
            case 3 => Edge.End
            case _ => Edge.Top
        }
    }
}

/**
 * Placement enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Placement {
    /**
     * Left placement.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Right placement.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Top placement.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Bottom placement.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * TopLeft placement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopLeft
    |
    /**
     * TopRight placement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopRight
    |
    /**
     * BottomLeft placement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomLeft
    |
    /**
     * BottomRight placement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomRight
    |
    /**
     * Top Left
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LeftTop
    |
    /**
     * Left Bottom
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LeftBottom
    |
    /**
     * Right Top
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RightTop
    |
    /**
     * Right Bottom
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RightBottom
    |
    /**
     * None placement
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Left => 0
            case Right => 1
            case Top => 2
            case Bottom => 3
            case TopLeft => 4
            case TopRight => 5
            case BottomLeft => 6
            case BottomRight => 7
            case LeftTop => 8
            case LeftBottom => 9
            case RightTop => 10
            case RightBottom => 11
            case None => 12
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Line Join Style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum LineJoinStyle {
    /**
     * Connect path segments using bevels.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Miter
    |
    /**
     * Connect path segments using sharp corners.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Round
    |
    /**
     * Connect path segments using fillets.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bevel
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Miter => 0
            case Round => 1
            case Bevel => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * the position of Corresponding enum in Native:
 * Path: /frameworks/core/components/common/layout/constants.h
 * Identifier: TextAlign
 */
/**
 * Describes the alignment mode for drawing text.
 */
@Derive[Equatable]
protected enum CanvasTextAlign {
    /**
     * (Default) The text is left-aligned.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * The text is right-aligned.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * The text is centered.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Where the text snap line begins (Left alignment refers to the local from left to right,
     * and right alignment refers to the local from right to left)
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Where text aligns lines end (Left alignment refers to the local from left to right,
     * and right alignment refers to the local from right to left)
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Left => 0
            case Right => 1
            case Center => 2
            case Start => 4
            case End => 5
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * the position of Corresponding enum in Native:
 * Path: /frameworks/core/components/common/properties/text_style.h
 * Identifier: TextBaseline
 */
/**
 * Text baseline.
 */
@Derive[Equatable]
protected enum CanvasTextBaseline {
    /**
     * (Default) The text baseline is the standard letter baseline.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Alphabetic
    |
    /**
     * The text baseline is the ideographic baseline; If the character itself exceeds the alphabetic
     *    baseline, the ideographic baseline is at the bottom of the character itself.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ideographic
    |
    /**
     * The text baseline is at the top of the text block.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * The text baseline is at the bottom of the text block. The difference between the ideographic baseline
     *    and the ideographic baseline is that the ideographic baseline does not need to consider downlink letters.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * The text baseline is in the middle of the text block.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Middle
    |
    /**
     * The text baseline is a hanging baseline.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Hanging
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Alphabetic => 0
            case Ideographic => 1
            case Top => 2
            case Bottom => 3
            case Middle => 4
            case Hanging => 5
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * the position of Corresponding enum in Native:
 * Path: /frameworks/core/components/common/properties/paint_state.h
 * Identifier: CompositeOperation
 */
/**
 * Type of composition operation applied when drawing a new shape.
 */
@Derive[Equatable]
protected enum GlobalCompositeOperation {
    /**
     * (Default) Draws a new drawing on top of an existing canvas context.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SourceOver
    |
    /**
     * The new drawing is drawn only where it overlaps the content of the existing canvas.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SourceAtop
    |
    /**
     * The new drawing is drawn only where the new drawing overlaps the target canvas.
     * Everything else is transparent.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SourceIn
    |
    /**
     * Draws a new drawing where it does not overlap with the existing canvas content.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SourceOut
    |
    /**
     * Draws a new graphic behind the existing canvas content.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DestinationOver
    |
    /**
     * The existing canvas retains only the part that overlaps with the new drawing,
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DestinationAtop
    |
    /**
     * Existing canvas content remains where the new drawing overlaps the existing canvas content.
     * Everything else is transparent.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DestinationIn
    |
    /**
     * Existing content remains where the new drawing does not overlap.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DestinationOut
    |
    /**
     * The color of two overlapping shapes is determined by adding the color values.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Lighter
    |
    /**
     * Only new graphics are displayed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Copy
    |
    /**
     * In the image, those overlaps and other places outside of the normal drawing are transparent.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Xor
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case SourceOver => 0
            case SourceAtop => 1
            case SourceIn => 2
            case SourceOut => 3
            case DestinationOver => 4
            case DestinationAtop => 5
            case DestinationIn => 6
            case DestinationOut => 7
            case Lighter => 8
            case Copy => 9
            case Xor => 10
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Smoothness level of the current image.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageSmoothingQuality {
    /**
     * Bilinear Interpolation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Low
    |
    /**
     * MipMap Interpolation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Medium
    |
    /**
     * Cubic interpolation offers the highest interpolation quality, but may impact image rendering speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    High
    | ...

    protected func getValue(): String {
        match (this) {
            case Low => "low"
            case Medium => "medium"
            case High => "high"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Creating an Object
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum GestureMask {
    /**
     * High-priority response to the current gesture.When the current gesture fails to be recognized, other gesture responses are triggered.For gestures with the same priority, responses are performed based on the recognition sequence.
     * Standard gesture recognition mode where gestures are processed in priority order.
     * If a high-priority gesture is not recognized, lower-priority gestures are given a chance to be recognized.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Ignore internal gestures and recognize the current gesture first.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    IgnoreInternal
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case IgnoreInternal => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Only vertical scrolling is supported.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SwipeDirection {
    /**
     * Only horizontal scrolling is supported.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Horizontal
    |
    /**
     * Only vertical scrolling is supported.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Vertical
    |
    /**
     * All checkboxes are selected
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    All
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case Horizontal => 1
            case Vertical => 2
            case All => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Creating an Object.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum PanDirection {
    /**
     * No transition animation for the modal.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Pan gesture recognizes movement to the left.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Pan gesture recognizes movement to the right.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Pan gesture recognizes horizontal movement (both left and right).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Horizontal
    |
    /**
     * The key is released
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Up
    |
    /**
     * Triggered when the mouse is pressed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Down
    |
    /**
     * Pan gesture recognizes vertical movement (both up and down).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Vertical
    |
    /**
     * Pan gesture recognizes movement in all directions (horizontal and vertical).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    All
    |
    /**
     * Computed direction based on a numeric value.
     * Supports logical AND and logical OR operations with other PanDirection values.
     *
     * @param { UInt32 } value - The computed direction value.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Computed(UInt32)
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case None => 0
            case Left => 1
            case Right => 2
            case Horizontal => 3
            case Up => 4
            case Down => 8
            case Vertical => 12
            case All => 15
            case Computed(value) => value
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    /**
     * Perform a logical OR(|) operation on PanDirection.
     * Combines two PanDirection values to create a new direction that includes both.
     *
     * @param { PanDirection } right - The PanDirection to perform OR operation with.
     * @returns { PanDirection }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public operator func |(right: PanDirection): PanDirection {
        Computed(this.getValue() | right.getValue())
    }

    /**
     * Perform a logical AND(&) operation on PanDirection.
     * Creates a new direction that represents the intersection of two PanDirection values.
     *
     * @param { PanDirection } right - The PanDirection to perform AND operation with.
     * @returns { PanDirection }
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public operator func &(right: PanDirection): PanDirection {
        Computed(this.getValue() & right.getValue())
    }
}

/**
 * Creating an Object.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum GestureMode {
    /**
     * Sequential gesture recognition is performed in sequence according to the gesture registration sequence.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Sequence
    |
    /**
     * Simultaneous recognition. Registration gestures participate in recognition. Everything can be triggered.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Parallel
    |
    /**
     * Mutually exclusive recognition. Only one gesture is successfully recognized.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Exclusive
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Sequence => 0
            case Parallel => 1
            case Exclusive => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Axis enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Axis {
    /**
     * Components are arranged from top to bottom along the vertical axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Vertical
    |
    /**
     * Components are arranged from left to right along the horizontal axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Horizontal
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Vertical => 0
            case Horizontal => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * ResponseType for contextMenu
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ResponseType {
    /**
     * Right click.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RightClick
    |
    /**
     * Long press.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LongPress
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case RightClick => 0
            case LongPress => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Indicates the share option.
 * Defines the scope and availability of content sharing functionality for components.
 * Controls how and where users can share or copy content from interactive elements.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum CopyOptions {
    /**
     * Not allow share.
     * Content sharing is completely disabled for the component.
     * Users cannot copy or share content through standard sharing mechanisms.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Share in app.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    InApp
    |
    /**
     * Share in local device.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LocalDevice
    |
    /**
     * Share in cross Device
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    CrossDevice
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case InApp => 1
            case LocalDevice => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Function Called by Touch
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TouchType {
    /**
     * Triggered when the finger is pressed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Down
    |
    /**
     * Triggered when the finger is raised.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Up
    |
    /**
     * Triggered when the mouse is Moved.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Move
    |
    /**
     * Triggers when the touch event cancels.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Cancel
    |
    /**
     * Unknown device type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Unknown
    |
    /**
     * Triggers when the touch event turns to hover enter in accessibility processing.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    HoverEnter
    |
    /**
     * Triggers when the touch event turns to hover move in accessibility processing.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    HoverMove
    |
    /**
     * Triggers when the touch event turns to hover exit in accessibility processing.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    HoverExit
    |
    /**
     * Triggers when the touch event turns to hover cancel in accessibility processing.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    HoverCancel
    | ...

    protected func getValue(): UInt8 {
        match (this) {
            case Down => 0
            case Up => 1
            case Move => 2
            case Cancel => 3
            case Unknown => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: UInt8): TouchType {
        match (value) {
            case 0 => Down
            case 1 => Up
            case 2 => Move
            case 3 => Cancel
            case _ => Unknown
        }
    }
}

enum DragComponent {
    DragCommon
    | DragText
    | DragImage
    | DragList
    | DragGrid
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case DragCommon => 0
            case DragText => 1
            case DragImage => 2
            case DragList => 3
            case DragGrid => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the sidebar style of showing
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SideBarContainerType {
    /**
     * The sidebar invisible
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Embed
    |
    /**
     * The sheet is displayed at the top of the window corresponding to the current **UIContext** instance,
     * above all pages. It is displayed at the same level as dialog boxes.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Overlay
    |
    /**
     * Defines menu automatically haptic feedback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Embed => 0
            case Overlay => 1
            case Auto => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the sidebar position.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SideBarPosition {
    /**
     * Effective only for the starting edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Effective only for the end edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case End => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Defines the event source type.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SourceType {
    /**
     * Unknown device type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Unknown
    |
    /**
     * The mouse type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Mouse
    |
    /**
     * The touch screen type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TouchScreen
    |
    /**
     * The key type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Key
    |
    /**
     * The joystick type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Joystick
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Unknown => 0
            case Mouse => 1
            case TouchScreen => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): SourceType {
        match (value) {
            case 1 => Mouse
            case 2 => TouchScreen
            case _ => Unknown
        }
    }

}

/**
 * Function Called by Mouse.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum MouseButton {
    /**
     * No mouse button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Mouse left button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Mouse right button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Mouse Middle Button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Middle
    |
    /**
     * Mouse back button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Back
    |
    /**
     * Mouse Forward Button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Forward
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Left => 1
            case Right => 2
            case Middle => 4
            case Back => 8
            case Forward => 16
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): MouseButton {
        match (value) {
            case 1 => Left
            case 2 => Right
            case 4 => Middle
            case 8 => Back
            case 16 => Forward
            case _ => None
        }
    }

}

/**
 * Function Called by Mouse.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum MouseAction {
    /**
     * No mouse action.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Triggered when the mouse is pressed
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Press
    |
    /**
     * Triggered when the mouse is released.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Release
    |
    /**
     * Triggered when the mouse is moved.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Move
    |
    /**
     * Triggered when the mouse is Hovered.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Hover
    |
    /**
     * Triggered when mouse enters the window.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    EnterWindow
    |
    /**
     * Triggered when mouse leaves the window.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    LeaveWindow
    |
    /**
     * Triggered when the mouse event is canceled.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Cancel
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Press => 1
            case Release => 2
            case Move => 3
            case Hover => 6
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): MouseAction {
        match (value) {
            case 1 => Press
            case 2 => Release
            case 3 => Move
            case 6 => Hover
            case _ => None
        }
    }
}

/**
 * Type of the input device that triggers the current key, such as the keyboard or handle.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum KeySource {
    /**
     * The input device type is unknown.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Unknown
    |
    /**
     * Set Device Type to Keyboard.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Keyboard
    |
    /**
     * Set Device Type to Joystic.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Joystick
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Unknown => 0
            case Keyboard => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): KeySource {
        match (value) {
            case 4 => Keyboard
            case _ => Unknown
        }
    }
}

/**
 * Type of a key.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum KeyType {
    /**
     * Unknown device type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Unknown
    |
    /**
     * Key is pressed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Down
    |
    /**
     * Key is released.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Up
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Unknown => -1
            case Down => 0
            case Up => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): KeyType {
        match (value) {
            case 0 => Down
            case 1 => Up
            case _ => Unknown
        }
    }

}

/**
 * Modifier key for hot key.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ModifierKey {
    /**
     * ctrl.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ctrl
    |
    /**
     * shift.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Shift
    |
    /**
     * alt.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Alt
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Ctrl => 0
            case Shift => 1
            case Alt => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * CheckboxGroup SelectStatus.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FunctionKey {
    /**
     * Escape key. Typically used to cancel or exit current operation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Esc
    |
    /**
     * F1 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F1
    |
    /**
     * F2 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F2
    |
    /**
     * F3 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F3
    |
    /**
     * F4 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F4
    |
    /**
     * F5 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F5
    |
    /**
     * F6 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F6
    |
    /**
     * F7 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F7
    |
    /**
     * F8 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F8
    |
    /**
     * F9 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F9
    |
    /**
     * F10 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F10
    |
    /**
     * F11 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F11
    |
    /**
     * F12 key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    F12
    |
    /**
     * Tab key. Used for moving focus between UI elements or inserting tab characters.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Tab
    |
    /**
     * Up arrow key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    DpadUp
    |
    /**
     * Down arrow key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    DpadDown
    |
    /**
     * Left arrow key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    DpadLeft
    |
    /**
     * Right arrow key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    DpadRight
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Esc => 0
            case F1 => 1
            case F2 => 2
            case F3 => 3
            case F4 => 4
            case F5 => 5
            case F6 => 6
            case F7 => 7
            case F8 => 8
            case F9 => 9
            case F10 => 10
            case F11 => 11
            case F12 => 12
            case Tab => 13
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * DataPanelType enum
 * This enum defines the types of data panels available for displaying data.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum DataPanelType {
    /**
     * The circle shape.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Circle
    |
    /**
     * Line Type
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Line
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Circle => 0
            case Line => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * ItemState
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ItemState {
    /**
     * Normal state. The item is in its default, active state.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Disabled State
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Disabled
    |
    /**
     * Waiting State
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Waiting
    |
    /**
     * Skip State
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Skip
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case Normal => 0
            case Disabled => 1
            case Waiting => 2
            case Skip => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The refresh status of the drop-down refresh.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum RefreshStatus {
    /**
     * The refresh status of the drop-down refresh.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Inactive
    |
    /**
     * Drop down, but the drop-down distance is less than the refresh distance.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Drag
    |
    /**
     * Over-drag state. The pull-down exceeds the refresh distance threshold.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OverDrag
    |
    /**
     * After the pull-down, it rebounds to the refresh distance and enters the refresh state
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Refresh
    |
    /**
     * Done state. Refresh is complete, and the component is returning to its initial state.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Done
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Inactive => 0
            case Drag => 1
            case OverDrag => 2
            case Refresh => 3
            case Done => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): RefreshStatus {
        match (value) {
            case 0 => Inactive
            case 1 => Drag
            case 2 => OverDrag
            case 3 => Refresh
            case 4 => Done
            case _ => Inactive
        }
    }
}

/**
 * Seek mode for media playback.
 * This enum defines how seeking operations should be performed.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SeekMode {
    /**
     * Sync to keyframes before the time point.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PreviousKeyframe
    |
    /**
     * Sync to keyframes after the time point.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NextKeyframe
    |
    /**
     * Sync to closest keyframes.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ClosestKeyframe
    |
    /**
     * Seek to frames closest the time point.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Accurate
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case PreviousKeyframe => 0
            case NextKeyframe => 1
            case ClosestKeyframe => 2
            case Accurate => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Playback speed options.
 * This enum defines the available playback speed multipliers.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum PlaybackSpeed {
    /**
     * 0.75x speed playback. Slower than normal speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpeedForward075X
    |
    /**
     * 1.00x speed playback. Normal playback speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpeedForward100X
    |
    /**
     * 1.25x speed playback. Faster than normal speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpeedForward125X
    |
    /**
     * 1.75x speed playback. Significantly faster than normal speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpeedForward175X
    |
    /**
     * 2.00x speed playback. Twice the normal playback speed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SpeedForward200X
    |
    /**
     * 0.50x speed playback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    SpeedForward050X
    |
    /**
     * 1.50x speed playback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    SpeedForward150X
    |
    /**
     * 3.00x speed playback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    SpeedForward300X
    |
    /**
     * 0.25x speed playback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    SpeedForward025X
    |
    /**
     * 0.125x speed playback.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    SpeedForward0125X
    | ...

    protected func getValue(): Float64 {
        match (this) {
            case SpeedForward075X => 0.75
            case SpeedForward100X => 1.00
            case SpeedForward125X => 1.25
            case SpeedForward175X => 1.75
            case SpeedForward200X => 2.00
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * All checkboxes are selected.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SelectStatus {
    /**
     * All checkboxes in the group are selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    All
    |
    /**
     * Part of the checkbox is selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Part
    |
    /**
     * None of the checkboxes in the group are selected.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case All => 0
            case Part => 1
            case None => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): SelectStatus {
        match (value) {
            case 0 => All
            case 1 => Part
            case 2 => None
            case _ => None
        }
    }
}

/**
 * Animation status.
 * This enum defines the various states an animation can be in.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum AnimationStatus {
    /**
     * Initial state of the animation. The animation has not yet started.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Initial
    |
    /**
     * The animation is playing.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Running
    |
    /**
     * The animation is paused and can be resumed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Paused
    |
    /**
     * The animation is stopped and must be restarted from the beginning.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Stopped
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Initial => 0
            case Running => 1
            case Paused => 2
            case Stopped => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the state before and after the animation starts.
 * This enum defines how an animation behaves before and after its active duration.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FillMode {
    /**
     * No fill mode. The animation does not apply any styles before starting or after ending.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Retains the state at the end of the animation when the playback is complete.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Forwards
    |
    /**
     * Applies the start attribute value for the period specified by animation-delay before the animation is displayed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Backwards
    |
    /**
     * Both forward and backward fill modes are applied.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Both
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Forwards => 1
            case Backwards => 2
            case Both => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sliding effect
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SwipeEdgeEffect {
    /**
     * Spring effect. Provides an elastic physical action when sliding to the edge, allowing continued sliding based on initial speed or touch events, with a spring-back when released.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Spring
    |
    /**
     * No effect. Sliding to the edge has no visual effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Spring => 0
            case None => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * SharedTransitionEffectType enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SharedTransitionEffectType {
    /**
     * Static effect. The location of the destination page element remains unchanged, and you can configure the transparency animation. Currently,
     * only the static effect configured for redirecting to the target page takes effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Static
    |
    /**
     * Exchange effect. Move the source page element to the destination page element location and scale it appropriately.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Exchange
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Static => 0
            case Exchange => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare scroll status
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ScrollState {
    /**
     * Idle state. Triggered when the scroll state returns to idle, and when the controller's
     * non-animated methods are used to control the scroll.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Idle
    |
    /**
     * Scroll state. Triggered when the list is dragged with the finger,
     * when the scrollbar is dragged, or when the mouse scroll wheel is used.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Scroll
    |
    /**
     * Inertial scrolling state.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Fling
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Idle => 0
            case Scroll => 1
            case Fling => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): ScrollState {
        match (value) {
            case 0 => Idle
            case 1 => Scroll
            case 2 => Fling
            case _ => Idle
        }
    }
}

/**
 * Declare list item alignment status
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ListItemAlign {
    /**
     * Start alignment. The list items are packed toward the start edge of the List component along the cross axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Center alignment. The list items are centered in the List component along the cross axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * End alignment. The list items are packed toward the end edge of the List component along the cross axis.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case Center => 1
            case End => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare item group sticky style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum StickyStyle {
    /**
     * In the ListItemGroup component, the header is not pinned to the top,
     * and the footer is not pinned to the bottom.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * In the ListItemGroup component, the header is pinned to the top,
     * and the footer is not pinned to the bottom.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Header
    |
    /**
     * In the ListItemGroup component, the footer is pinned to the bottom,
     * and the header is not pinned to the top.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Footer
    |
    /**
     * In the <em>ListItemGroup</em> component, the header is pinned to the top,
     * and the footer is pinned to the bottom.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Both
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Header => 1
            case Footer => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Defines span type.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum RichEditorSpanType {
    /**
     * Text,corresponding textSpan type
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Text
    |
    /**
     * Image,corresponding imageSpan type
     *
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Image
    |
    /**
     * Mixed,corresponding mixed span type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Mixed
    |
    /**
     * Builder,corresponding builderSpan type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Builder
    |
    /**
     * When no other types are explicitly specified, this type will be matched.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Default
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Text => 0
            case Image => 1
            case Mixed => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The alignment of ImageSpan
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ImageSpanAlignment {
    /**
     * Indicating that the top of the ImageSpan should be aligned with the top of the surrounding text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Indicating that the center of the ImageSpan should be aligned with the center of the surrounding text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Indicating that the bottom of the ImageSpan should be aligned with the bottom of the surrounding text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Indicating that the bottom of the ImageSpan should be aligned with the baseline of the surrounding text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Baseline
    |
    /**
     * The ImageSpan's alignment is same with the text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    FollowParagraph
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Top => 0
            case Center => 1
            case Bottom => 2
            case Baseline => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): ImageSpanAlignment {
        match (value) {
            case 1 => Top
            case 2 => Center
            case 3 => Bottom
            case 4 => Baseline
            case _ => Baseline
        }
    }
}

/**
 * Defines delete text direction.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum RichEditorDeleteDirection {
    /**
     * Delete backward.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Backward
    |
    /**
     * Delete forward.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Forward
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Backward => 0
            case Forward => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): RichEditorDeleteDirection {
        match (value) {
            case 0 => Backward
            case 1 => Forward
            case _ => Backward
        }
    }
}

/**
 * The Web's behavior to load from HTTP or HTTPS. Defaults to MixedMode.None.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public enum MixedMode {
    /**
     * Loose Mode: HTTP and HTTPS hybrid content can be loaded. This means that all insecure content can be loaded.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    All
    |
    /**
     * Compatibility Modes: HTTP and HTTPS hybrid content can be loaded in compatibility mode. This means that some insecure content may be loaded.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    Compatible
    |
    /**
     * Strict Mode: HTTP and HTTPS hybrid content cannot be loaded.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case All => 0
            case None => 2
            case Compatible => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Play Mode
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum PlayMode {
    /**
     * The animation plays normally.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * The animation plays backwards.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Reverse
    |
    /**
     * The animation plays forward on odd numbers (1, 3, 7...) and backward on even numbers (2, 4, 6...).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Alternate
    |
    /**
     * The animation plays backwards on odd numbers (1, 3, 7...) and forwards on even numbers (2, 4, 6...).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    AlternateReverse
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case Reverse => 1
            case Alternate => 2
            case AlternateReverse => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * GradientDirection enumeration description.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum GradientDirection {
    /**
     * Gradient flows from the right edge to the left edge of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Gradient flows from the bottom edge to the top edge of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Gradient flows from the left edge to the right edge of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Gradient flows from the top edge to the bottom edge of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Gradient flows from the top-right corner to the bottom-left corner of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LeftTop
    |
    /**
     * Gradient flows from the top-left corner to the bottom-right corner of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LeftBottom
    |
    /**
     * Gradient flows from the bottom-left corner to the top-right corner of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RightTop
    |
    /**
     * Gradient flows from the top-left corner to the bottom-right corner of the component.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RightBottom
    |
    /**
     * No gradient is applied, resulting in a solid color fill.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Left => 0
            case Top => 1
            case Right => 2
            case Bottom => 3
            case LeftTop => 4
            case LeftBottom => 5
            case RightTop => 6
            case RightBottom => 7
            case None => 8
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum of RenderFit
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum RenderFit {
    /**
     * Without scaling the content area, the content area is drawn in the center of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Without scaling the content area, the content area is drawn in the top center of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Without scaling the content area, the content area is drawn in the bottom center of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Without scaling the content area, the content area is drawn in the left center of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Without scaling the content area, the content area is drawn in the right center of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Without scaling the content area, the content area is drawn in the top left of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopLeft
    |
    /**
     * Without scaling the content area, the content area is drawn in the top right of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopRight
    |
    /**
     * Without scaling the content area, the content area is drawn in the bottom left of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomLeft
    |
    /**
     * Without scaling the content area, the content area is drawn in the bottom right of the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomRight
    |
    /**
     * Scale the length and width of the content area to the node size to fill the node.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeFill
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is less than or equal to the corresponding side of the node, and the content after scaling
     * is centered.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeContain
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is less than or equal to the corresponding side of the node. If the height of the scaled content
     * is less than or equal to the height of the node, the scaled content area is displayed at the top; otherwise,
     * the width of the scaled content is less than or equal to the width of the node, the scaled content area is
     * displayed at the left.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeContainTopLeft
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is less than or equal to the corresponding side of the node. If the height of the scaled content
     * is less than or equal to the height of the node, the scaled content area is displayed at the bottom; otherwise,
     * the width of the scaled content is less than or equal to the width of the node, the scaled content area is
     * displayed at the right.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeContainBottomRight
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is greater than or equal to the corresponding side of the node, and the content after scaling
     * displays the center area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeCover
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is greater than or equal to the corresponding side of the node. If the height of the scaled content
     * is greater than or equal to the height of the node, the scaled content area displays the top area; otherwise,
     * the width of the scaled content is greater than or equal to the width of the node, the scaled content area
     * displays the left area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeCoverTopLeft
    |
    /**
     * Scale the length or width of the content to the length or width of the node, ensuring that one side is equal,
     * the other side is greater than or equal to the corresponding side of the node. If the height of the scaled content
     * is greater than or equal to the height of the node, the scaled content area displays the bottom area; otherwise,
     * the width of the scaled content is greater than or equal to the width of the node, the scaled content area
     * displays the right area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ResizeCoverBottomRight
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Center => 0
            case Top => 1
            case Bottom => 2
            case Left => 3
            case Right => 4
            case TopLeft => 5
            case TopRight => 6
            case BottomLeft => 7
            case BottomRight => 8
            case ResizeFill => 9
            case ResizeContain => 10
            case ResizeContainTopLeft => 11
            case ResizeContainBottomRight => 12
            case ResizeCover => 13
            case ResizeCoverTopLeft => 14
            case ResizeCoverBottomRight => 15
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The alignment of dialog,
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum DialogAlignment {
    /**
     * Vertical top alignment.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Align vertically to the center.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Vertical bottom alignment.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Use default animation.
     * Upward animation when entering and downward animation when exiting.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * Align the upper left corner.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopStart
    |
    /**
     * Align the upper right corner.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TopEnd
    |
    /**
     * Left center alignment.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    CenterStart
    |
    /**
     * Right center alignment.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    CenterEnd
    |
    /**
     * Align the lower left corner.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomStart
    |
    /**
     * Align the lower right corner.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BottomEnd
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Top => 0
            case Center => 1
            case Bottom => 2
            case Default => 3
            case TopStart => 4
            case TopEnd => 5
            case CenterStart => 6
            case CenterEnd => 7
            case BottomStart => 8
            case BottomEnd => 9
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Specifies the direction value of Barrier.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BarrierDirection {
    /**
     * Barrier will be positioned to the far left of all referenced components.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Barrier will be positioned to the far right of all referenced components.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    |
    /**
     * Barrier will be positioned to the top of all referenced components.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Barrier will be positioned to the bottom of all referenced components.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Left => 0
            case Right => 1
            case Top => 2
            case Bottom => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The types of expanded safe areas.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SafeAreaType {
    /**
     * Default non-safe area of the system, including the status bar and navigation bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    System
    |
    /**
     * Non-safe area of the device like Notch or punch hole.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Cutout
    |
    /**
     * Soft keyboard area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Keyboard
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case System => 1
            case Cutout => 1 << 1
            case Keyboard => 1 << 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enumerates the safe area edges.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SafeAreaEdge {
    /**
     * Top edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Top
    |
    /**
     * Bottom edge of the safe area.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Bottom
    |
    /**
     * Start edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * End edge.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): UInt32 {
        match (this) {
            case Top => 1
            case Bottom => 1 << 1
            case Start => 1 << 2
            case End => 1 << 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Common enum of color strategy
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ColoringStrategy {
    /**
     * Use the inverse color strategy. Gets the inverse of the background color. Only applies to foregroundColor.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Invert
    |
    /**
     * Use the primary color strategy. Get the color that dominate the background color. Only applies to shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Average
    |
    /**
     * Use the primary color strategy. Get the color that dominate the background color. Only applies to shadow.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Primary
    | ...

    protected func getValue(): String {
        match (this) {
            case Invert => "invert"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Nested scroll nested mode
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum NestedScrollMode {
    /**
     * Only Self response scrolling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SelfOnly
    |
    /**
     * Self priority response scrolling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SelfFirst
    |
    /**
     * Parent scrollable component priority response scrolling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ParentFirst
    |
    /**
     * Both self and parent scrollable component response scrolling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Parallel
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case SelfOnly => 0
            case SelfFirst => 1
            case ParentFirst => 2
            case Parallel => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * enum color mode
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ThemeColorMode {
    /**
     * Defines the mode which is follow up with system.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    System
    |
    /**
     * Defines the light mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Light
    |
    /**
     * Dark mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Dark
    | ...

    func getValue(): Int32 {
        match (this) {
            case System => 0
            case Light => 1
            case Dark => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Defines adaptive color
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum AdaptiveColor {
    /**
     * Adaptive color mode is not used.
     * The default color is used as the mask color. Using a mode other than **Default** can be more time-consuming.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * Adaptive color mode is used. The average color value of the color picking area is used as the mask color.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Average
    | ...

    func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Average => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum for Control Size.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ControlSize {
    /**
     * The component size is small.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Small
    |
    /**
     * The component size is normal.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Small => 0
            case Normal => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Decide whether the width of select menu fit the trigger or content
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum OptionWidthMode {
    /**
     * The sheet height automatically adapts to the content.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FitContent
    |
    /**
     * The menu width fit the trigger.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FitTrigger
    | ...

    protected func getValue(): String {
        match (this) {
            case FitContent => "fit_content"
            case FitTrigger => "fit_trigger"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The enum for arrow position in the select
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ArrowPosition {
    /**
     * The value of arrow position end
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * The value of arrow position start
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case End => 0
            case Start => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The type of alignment between select and menu.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum MenuAlignType {
    /**
     * The type of alignment between select and menu.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * The value of menu align type center.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * The value of menu align type end.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case Center => 1
            case End => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum type supplied to darkMode for setting the web dark mode.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.Web.Webview.Core"
]
public enum WebDarkMode {
    /**
     * Disable the web dark mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    Off
    |
    /**
     * Enable the web dark mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    On
    |
    /**
     * Make web dark mode follow the system.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.Web.Webview.Core"
    ]
    Auto
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Off => 0
            case On => 1
            case Auto => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Defines the event tool type.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum SourceTool {
    /**
     * Unknown type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Unknown
    |
    /**
     * The finger type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Finger
    |
    /**
     * The pen type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Pen
    |
    /**
     * The mouse type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Mouse
    |
    /**
     * The touchpad type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Touchpad
    |
    /**
     * The joystick type.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Joystick
    | ...

    protected static func parseValue(value: Int32): SourceTool {
        match (value) {
            case 0 => Unknown
            case 1 => Finger
            case 2 => Pen
            case 7 => Mouse
            case 9 => Touchpad
            case 10 => Joystick
            case _ => Unknown
        }
    }
}

/**
 * Do not draw the picture again.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum Repetition {
    /**
     * The source image's slices are tiled. Tiles beyond the border box will be clipped
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Repeat
    |
    /**
     * The source image's slices are tiled. Tiles beyond the border box will be clipped.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RepeatX
    |
    /**
     * The source image's slices are tiled. Tiles beyond the border box will be clipped.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RepeatY
    |
    /**
     * The no-repeat method of image repetition.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NoRepeat
    |
    /**
     * The clamp method of image repetition.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Clamp
    |
    /**
     * Flip the orignial image horizontally
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Mirror
    | ...

    protected func toStringInner(): String{
        match (this) {
            case Repeat => "repeat"
            case RepeatX => "repeat-x"
            case RepeatY => "repeat-y"
            case NoRepeat => "no-repeat"
            case Clamp => "clamp"
            case Mirror => "mirror"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The possible source of scroll event
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ScrollSource {
    /**
     * Drag events.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Drag
    |
    /**
     * Fling after the drag has ended with velocity.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Fling
    |
    /**
     * Over scroll with EdgeEffect.Spring.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EdgeEffect
    |
    /**
     * Other user input except drag, such as mouse wheel, key event.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    OtherUserInput
    |
    /**
     * Drag events of scroll bar.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ScrollBar
    |
    /**
     * Fling after the drag on scroll bar has ended with velocity.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ScrollBarFling
    |
    /**
     * Member methods of Scroller without animation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Scroller
    |
    /**
     * Member methods of Scroller with animation.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ScrollerAnimation
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Drag => 0
            case Fling => 1
            case EdgeEffect => 2
            case OtherUserInput => 3
            case ScrollBar => 4
            case ScrollBarFling => 5
            case Scroller => 6
            case ScrollerAnimation => 7
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): ScrollSource {
        match (value) {
            case 0 => Drag
            case 1 => Fling
            case 2 => EdgeEffect
            case 3 => OtherUserInput
            case 4 => ScrollBar
            case 5 => ScrollBarFling
            case 6 => Scroller
            case 7 => ScrollerAnimation
            case _ => Drag
        }
    }
}

/**
 * Declare the type of input content
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ContentType {
    /**
     * Password Vault, when enabled, can automatically save and fill in usernames.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    UserName
    |
    /**
     * Password Vault, when enabled, can automatically save and fill in passwords.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Password
    |
    /**
     * Password Vault, when enabled, can automatically generate a new password.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NewPassword
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in full street addresses.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FullStreetAddress
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in house numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    HouseNumber
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in districts and counties.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DistrictAddress
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in cities.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    CityAddress
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in provinces.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ProvinceAddress
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in countries.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    CountryAddress
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in full names.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PersonFullName
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in last names.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PersonLastName
    |
    /**
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in first names.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PersonFirstName
    |
    /**
     * Phone number content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in phone numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PhoneNumber
    |
    /**
     * Phone country code content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in country codes.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PhoneCountryCode
    |
    /**
     * Full phone number content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in phone numbers with country codes.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FullPhoneNumber
    |
    /**
     * Email address content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in email addresses.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EmailAddress
    |
    /**
     * Bank card number content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in bank card numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BankCardNumber
    |
    /**
     * ID card number content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in ID card numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    IdCardNumber
    |
    /**
     * Nickname content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in nicknames.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Nickname
    |
    /**
     * Detail info without street content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in address information without street addresses.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    DetailInfoWithoutStreet
    |
    /**
     * Format address content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in standard addresses.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    FormatAddress
    |
    /**
     * Passport number content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in passport numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    PassportNumber
    |
    /**
     * Passport validity content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in passport validity periods.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Validity
    |
    /**
     * Place of issue content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in the place of issue for passports.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    IssueAt
    |
    /**
     * Invoice organization content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in invoice titles.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Organization
    |
    /**
     * Invoice tax id content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in tax IDs.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    TaxId
    |
    /**
     * Address city and state content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in locations.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    AddressCityAndState
    |
    /**
     * Airline flight number content type.
     * Currently not supported for automatic saving and auto-filling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    FlightNumber
    |
    /**
     * License number for drivers content type.
     * Currently not supported for automatic saving and auto-filling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    LicenseNumber
    |
    /**
     * License file number for drivers content type.
     * Currently not supported for automatic saving and auto-filling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    LicenseFileNumber
    |
    /**
     * License plate for vehicles content type.
     * The scenario-based autofill feature, when enabled,
     * can automatically save and fill in license plate numbers.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    LicensePlate
    |
    /**
     * Engine number for vehicles content type.
     * Currently not supported for automatic saving and auto-filling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    EngineNumber
    |
    /**
     * License chassis number for vehicles content type.
     * Currently not supported for automatic saving and auto-filling.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    LicenseChassisNumber
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case UserName => 0
            case Password => 1
            case NewPassword => 2
            case FullStreetAddress => 3
            case HouseNumber => 4
            case DistrictAddress => 5
            case CityAddress => 6
            case ProvinceAddress => 7
            case CountryAddress => 8
            case PersonFullName => 9
            case PersonLastName => 10
            case PersonFirstName => 11
            case PhoneNumber => 12
            case PhoneCountryCode => 13
            case FullPhoneNumber => 14
            case EmailAddress => 15
            case BankCardNumber => 16
            case IdCardNumber => 17
            case Nickname => 23
            case DetailInfoWithoutStreet => 24
            case FormatAddress => 25
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Define the menu pop-up policy
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum MenuPolicy {
    /**
     * Default value. The default logic of whether to pop up a menu depends on the scene.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * The menu is always hidden.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Hide
    |
    /**
     * The menu is always displayed.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Show
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Hide => 1
            case Show => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Type of text decoration line style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextDecorationStyle {
    /**
     * Solid line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Solid
    |
    /**
     * Double lines.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Double
    |
    /**
     * Dotted lines.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Dotted
    |
    /**
     * Dashed line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Dashed
    |
    /**
     * Wavy line.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Wavy
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Solid => 0
            case Double => 1
            case Dotted => 2
            case Dashed => 3
            case Wavy => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum of line break strategy
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum LineBreakStrategy {
    /**
     * By default. Display as many characters as possible on each line until no more characters
     * can be displayed on that line, and do not automatically add hyphens under this strategy
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Greedy
    |
    /**
     * High quality folding. Optimize the layout of the entire text's line breaks and automatically
     * add hyphens if necessary.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    HighQuality
    |
    /**
     * Balanced folding. We will try our best to ensure that the width of each line in a paragraph
     * is the same, and if necessary, we will add conjunction
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Balanced
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Greedy => 0
            case HighQuality => 1
            case Balanced => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func parseValue(value: Int32): LineBreakStrategy {
        match (value) {
            case 0 => Greedy
            case 1 => HighQuality
            case 2 => Balanced
            case _ => Greedy
        }
    }
}

/**
 * Text content style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextContentStyle {
    /**
     * Text content default style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * Text input inline style.
     * NOTE:
     * The background height of the selected text is the same as the height of the text box.
     * This style is used in scenarios where editing and non-editing states are obvious,
     * for example, renaming in the file list view.
     * The showError attribute is not supported for this style.
     * This style does not allow for text dragging and dropping.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Inline
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Inline => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * common enum of the checkbox shape
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum CheckBoxShape {
    /**
     * Circle.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Circle
    |
    /**
     * Rounded Square.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    RoundedSquare
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Circle => 0
            case RoundedSquare => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum of text height adaptation
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextHeightAdaptivePolicy {
    /**
     * Priority is given to using the maxLines attribute to adapt the text height.
     * If the layout size using the maxLines attribute exceeds the layout constraint, try reducing the font size to
     * display more text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MaxLinesFirst
    |
    /**
     * Priority is given to using the minFontSize attribute to adapt the text height.
     * If the text can be layout in a single line using the minFontSize property, try increasing the font size and using
     * the maximum possible font size.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MinFontSizeFirst
    |
    /**
     * Priority is given to using the layout constraint to adapt the text height.
     * If the layout size exceeds the layout constraint, try reducing the font size. If the layout size still exceeds
     * the layout constraint after reducing the font size to minFontSize, remove the lines that exceed the layout
     * constraint.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    LayoutConstraintFirst
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case MaxLinesFirst => 0
            case MinFontSizeFirst => 1
            case LayoutConstraintFirst => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * ArrowPointPosition enumeration description
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum ArrowPointPosition {
    /**
     * Target start position
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * Target center position
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * Target end position
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    | ...

    protected func getValue(): String {
        match (this) {
            case Start => "Start"
            case Center => "Center"
            case End => "End"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Title height.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TitleHeight {
    /**
     * Title height when only main title is available.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MainOnly
    |
    /**
     * Title height when main title and subtitle are both available.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MainWithSub
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case MainOnly => 0
            case MainWithSub => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The Button Style of dialog,
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum DialogButtonStyle {
    /**
     * Default Style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * Highlight Style.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Highlight
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Highlight => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Default alignment.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum LengthMetricsUnit {
    /**
     * The default length metrics unit, in vp.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * The pixel length metrics unit.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Px
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Px => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Elements are laid out from right to left.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum CanvasDirection {
    /**
     * (Default) Inherit current Canvas component settings
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Inherit
    |
    /**
     * The text direction is left to right.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Ltr
    |
    /**
     * The text direction is from right to left.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Rtl
    | ...

    protected func getValue(): String {
        match (this) {
            case Inherit => "inherit"
            case Ltr => "ltr"
            case Rtl => "rtl"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Filling style algorithm, which determines whether a point is within or outside the path. The following
 * two configurations are supported:
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum CanvasFillRule {
    /**
     * odd and even round rule
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    EvenOdd
    |
    /**
     * There is no thumb.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NonZero
    | ...

    protected func getValue(): String {
        match (this) {
            case EvenOdd => "evenodd"
            case NonZero => "nonzero"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Image format.
 */
@Derive[Equatable]
protected enum ImageType {
    /**
     * Image format png.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Png
    |
    /**
     * Image format jpeg.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Jpeg
    |
    /**
     * Image format webp.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Webp
    | ...

    protected func getValue(): String {
        match (this) {
            case Png => "image/png"
            case Jpeg => "image/jpeg"
            case Webp => "image/webp"
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enum for FinishCallbackType.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum FinishCallbackType {
    /**
     * The callback is invoked when the entire animation is removed once it has finished.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Removed
    |
    /**
     * The callback is invoked when the animation logically enters the falling state,
     * though it may still be in its long tail state.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Logically
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Removed => 0
            case Logically => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * enum Blur style
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum BlurStyle {
    /**
     * Thin material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Thin
    |
    /**
     * Regular material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Regular
    |
    /**
     * Thick material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Thick
    |
    /**
     * Material that creates the minimum depth of field effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BackgroundThin
    |
    /**
     * Material that creates a medium shallow depth of field effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BackgroundRegular
    |
    /**
     * Material that creates a high shallow depth of field effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BackgroundThick
    |
    /**
     * Material that creates the maximum depth of field effect.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BackgroundUltraThick
    |
    /**
     * None material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Component ultra-thin material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ComponentUltraThin
    |
    /**
     * Component thin material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ComponentThin
    |
    /**
     * Component regular material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ComponentRegular
    |
    /**
     * Defines the thick component material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ComponentThick
    |
    /**
     * Defines the ultra thick component material.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ComponentUltraThick
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Thin => 1
            case Regular => 2
            case Thick => 3
            case BackgroundThin => 4
            case BackgroundRegular => 5
            case BackgroundThick => 6
            case BackgroundUltraThick => 7
            case ComponentUltraThin => 8
            case ComponentThin => 9
            case ComponentRegular => 10
            case ComponentThick => 11
            case ComponentUltraThick => 12
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Dismiss reason type.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum DismissReason {
    /**
     * Touching the Back button, swiping left or right on the screen, or pressing the Esc key.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PressBack
    |
    /**
     * Touching the mask.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    TouchOutside
    |
    /**
     * Touching the Close button.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    CloseButton
    |
    /**
     * Slide down
     * NOTE:
     * This API is effective only in sheet transition.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    SlideDown
    |
    /**
     * Slide down
     * Default means slide right, after mirroring it means slide left.
     * Choosing to slide left or slide right is not supported.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    Slide
    | ...

    func toValue(): Int32 {
        match (this) {
            case PressBack => 0
            case TouchOutside => 1
            case CloseButton => 2
            case SlideDown => 3
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }

    protected static func toEnum(value: Int32): DismissReason {
        if (value == 0) {
            return DismissReason.PressBack
        } else if (value == 1) {
            return DismissReason.TouchOutside
        } else if (value == 2) {
            return DismissReason.CloseButton
        } else if (value == 3) {
            return DismissReason.SlideDown
        } else {
            return DismissReason.PressBack
        }
    }
}

/**
 * Text input style.
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextInputStyle {
    /**
     * Text input default style.
     * NOTE:
     * The caret width is fixed at 1.5.vp,
     * and the caret height is subject to the background height and font size of the selected text.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * Text input inline style.
     * The background height of the selected text is the same as the height of the text box.
     * This style is used in scenarios where editing and non-editing states are obvious,
     * for example, renaming in the file list view.
     * The showError attribute is not supported for this style.
     * This style does not allow for text dragging and dropping.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Inline
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Inline => 1
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Declare the type of input box
 */
@Derive[Equatable]
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TextAreaType {
    /**
     * Basic input mode.
     * The value can contain digits, letters, underscores (_), spaces, and special characters.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Normal
    |
    /**
     * Pure digital input mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Number
    |
    /**
     * Phone number entry mode.
     * In this mode, the following are allowed: digits, spaces, plus signs (+), hyphens (-), asterisks (*), and number signs (#).
     * the length is not limited.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    PhoneNumber
    |
    /**
     * E-mail address input mode.
     * This mode accepts only digits, letters, underscores (_), dots (.),
     * and the following special characters: ! # $ % & ' * + - / = ? ^ ` { | } ~ @ (which can only appear once).
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Email
    |
    /**
     * Number decimal entry mode.
     * The value can contain digits and one decimal point.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    NumberDecimal
    |
    /**
     * URL entry mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Url
    |
    /**
     * One time code mode.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    @!Hide[isChecked: true]
    OneTimeCode
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Normal => 0
            case Number => 2
            case PhoneNumber => 3
            case Email => 5
            case NumberDecimal => 12
            case Url => 13
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Event dispatch strategy.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum TouchTestStrategy {
    /**
     * Custom dispatch has no effect; the system dispatches events based on the hit status of the current node.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * The event is dispatched to a specified child node, and the system determines whether to dispatch events to other sibling nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    ForwardCompetition
    |
    /**
     * The event is dispatched to a specified child node, and the system will not dispatch events to other sibling nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Forward
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case ForwardCompetition => 1
            case Forward => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the response logic and node blocking rules for the hit test.
 * NOTE: When multiple nodes in a Stack component have overlapping touch areas, if the touch point hits a child component of the topmost node,
 * only the topmost node will undergo hit testing by default.
 * In this case, touch testing for lower-layer nodes can only be triggered by setting the hitTestBehavior of the topmost node to HitTestMode.Transparent.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum HitTestMode {
    /**
     * Default hit test mode. The node itself and its child nodes respond to the hit test, but block the hit test of sibling nodes.
     * It does not affect the hit test of ancestor nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Default
    |
    /**
     * The node itself responds to the hit test and blocks the hit test of child nodes, sibling nodes, and ancestor nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Block
    |
    /**
     * Both the node itself and its child nodes respond to the hit test and do not block the hit test of sibling nodes and ancestor nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Transparent
    |
    /**
     * The node itself does not respond to the hit test and does not block the hit test of child nodes, sibling nodes, and ancestor nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * The node itself and its child nodes respond to the hit test,
     * preventing all sibling nodes and parent nodes with lower priority from participating in the hit test.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BlockHierarchy
    |
    /**
     * The node itself does not respond to the hit test, and all its descendants (children, grandchildren, and more) also do not respond to the hit test.
     * It does not affect the hit test of ancestor nodes.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    BlockDescendants
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Default => 0
            case Block => 1
            case Transparent => 2
            case None => 3
            case BlockHierarchy => 4
            case BlockDescendants => 5
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Sets the hover effect of the component.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum HoverEffect {
    /**
     * Default hover effect.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Auto
    |
    /**
     * Zoom-in and zoom-out effect.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Scale
    |
    /**
     * Background fade-in and fade-out effect.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Highlight
    |
    /**
     * No effect.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case None => 0
            case Scale => 2
            case Highlight => 3
            case Auto => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * The position of ellipsis.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum EllipsisMode {
    /**
     * An ellipsis is used at the start of the line of text. This applies to single-line text scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Start
    |
    /**
     * An ellipsis is used at the center of the line of text. This applies to single-line text scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Center
    |
    /**
     * An ellipsis is used at the end of the line of text. This applies to single-line and multi-line text scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    End
    |
    /**
     * An ellipsis is used at the start of the line of text. This applies to single-line and multi-line text scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MultilineStart
    |
    /**
     * An ellipsis is used at the center of the line of text. This applies to single-line and multi-line text scenarios.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    MultilineCenter
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case Start => 0
            case Center => 1
            case End => 2
            case MultilineStart => 3
            case MultilineCenter => 4
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Describes the dynamic range of the image to be displayed.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum DynamicRangeMode {
    /**
     * Unrestricted dynamic range, which allows for the maximum brightening of an image.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    High
    |
    /**
     * Restricted dynamic range, which brightens an image within certain constraints.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Constraint
    |
    /**
     * Standard dynamic range, which does not brighten an image.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Standard
    | ...

    protected func getValue(): Int32 {
        match (this) {
            case High => 0
            case Constraint => 1
            case Standard => 2
            case _ => throw BusinessException(100001, "Internal error.")
        }
    }
}

/**
 * Enumerates how an input event is triggered.
 */
@Derive[Equatable]
@!APILevel[
    since: "26.1.0",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public enum InteractionHand {
    /**
     * Unspecified.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    None
    |
    /**
     * Left-hand interaction.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Left
    |
    /**
     * Right-hand interaction.
     */
    @!APILevel[
        since: "26.1.0",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    Right
    | ...
}
