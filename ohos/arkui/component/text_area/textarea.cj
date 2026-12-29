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

package ohos.arkui.component.text_area

import ohos.arkui.component.common.{CommonMethodComponent, FontWeight, FontStyle, TextAlign, EnterKeyType, BorderStyle, EdgeWidths}
import ohos.arkui.component.text_field.{TextField}
import ohos.arkui.component.util.{transResourceStrToString}
import ohos.ffi.{RemoteDataLite, releaseFFIData}
import ohos.base.{ResourceStr, ResourceColor, Length, LengthProp, Color}
import ohos.resource.{AppResource, getResourceString}
import ohos.labels.{APILevel}

foreign {
    func FfiOHOSAceFrameworkTextAreaCreate(placeholder: CString, text: CString, controllerId: Int64): Unit

    func FfiOHOSAceFrameworkTextAreaControllerCtor(): Int64

    func FfiOHOSAceFrameworkTextAreaControllerCaretPosition(selfID: Int64, value: Int32): Unit

    func FfiOHOSAceFrameworkTextAreaControllerStopEditing(selfID: Int64): Unit

    func FfiOHOSAceFrameworkTextAreaControllerSetTextSelection(selfID: Int64, selectionStart: Int32,
        selectionEnd: Int32, options: Int32): Unit

    func FfiOHOSAceFrameworkTextAreaControllerGetTextContentLineCount(id: Int64): Int32
}

/**
 * Provides the method of switching the cursor position.
 * TextAreaController allows you to control the caret position in a TextArea component.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class TextAreaController <: RemoteDataLite {

    /**
     * TextAreaController constructor.
     * Creates a new instance of TextAreaController.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init() {
        super(unsafe {
            FfiOHOSAceFrameworkTextAreaControllerCtor()
        })
    }

    ~init() {
        releaseFFIData(myDataId)
    }

    /**
     * Called when the position of the insertion cursor is set.
     *
     * @param { ?Int32 } value  - Length from the start of the string to the position where the caret is located.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func caretPosition(value: ?Int32): Unit {
        unsafe {
            FfiOHOSAceFrameworkTextAreaControllerCaretPosition(this.getID(), value ?? 0)
        }
    }
}

/**
 * Defines TextArea Component.
 */
@!APILevel[
    since: "22",
    syscap: "SystemCapability.ArkUI.ArkUI.Full"
]
public class TextArea <: CommonMethodComponent<TextArea> & TextAreaAttribute {
    /**
     * The TextArea constructor.
     *
     * @param { ?ResourceStr } placeholder - The place holder text string. Text displayed when there is no input.
     * @param { ?ResourceStr } text - Sets the current value of TextArea.
     * @param { ?TextAreaController } controller - Called when the position of the insertion cursor is set.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public init(placeholder!: ?ResourceStr = None, text!: ?ResourceStr = None,
        controller!: ?TextAreaController = None) {
        let tmpPlaceholder = placeholder ?? ""
        let tmpText = text ?? ""
        let tmpController = controller ?? TextAreaController()

        var placeHolder = match (tmpPlaceholder) {
            case res: AppResource => getResourceString(res)
            case _ => (tmpPlaceholder as String) ?? ""
        }
        var textStr = match (tmpText) {
            case res: AppResource => getResourceString(res)
            case _ => (tmpText as String) ?? ""
        }
        unsafe {
            try (placeholderCString = LibC.mallocCString(placeHolder).asResource(), textCString = LibC
                .mallocCString(textStr)
                .asResource()) {
                FfiOHOSAceFrameworkTextAreaCreate(placeholderCString.value, textCString.value, tmpController.getID())
            }
        }
    }

    /**
     * Called when the insertion cursor color is set. NOTE: this API can be used to set the text handle color, which is the same as the caret color
     *
     * @param { ?ResourceColor } value - Default value is 0X007DFF.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func caretColor(value: ?ResourceColor): This {
        TextField.caretColor(value ?? 0xFF007DFF)
        this
    }

    /**
     * Called when the font property of the placeholder is set. The 'HarmonyOS Sans' font and registered custom fonts are supported
     *
     * @param { ?Length } size - Font size of the placeholder text.
     * @param { ?FontWeight } [weight] - Font weight of the placeholder text.
     * @param { ?String } [family] - Font family of the placeholder text.
     * @param { ?FontStyle } [style] - Font style of the placeholder text.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func placeholderFont(size!: ?Length, weight!: ?FontWeight = None, family!: ?String = None,
        style!: ?FontStyle = None): This {
        TextField.placeholderFont(size: size ?? 16.0.fp, weight: weight ?? FontWeight.W400, family: family ?? "", style: style ?? FontStyle.Normal)
        this
    }

    /**
     * Called when the alignment of the contents of a multiline text box is set.
     * NOTE: To set vertical alignment for the text, use the align attribute.
     * The align attribute alone does not control the horizontal position of the text.
     * In other words, Alignment.TopStart, Alignment.Top, and Alignment.TopEnd produce the same effect, top-aligning the text;
     * Alignment.Start, Alignment.Center, and Alignment.End produce the same effect, centered-aligning the text vertically;
     * Alignment.BottomStart, Alignment.Bottom, and Alignment.BottomEnd produce the same effect, bottom-aligning the text.
     * When textAlign is set to TextAlign.JUSTIFY, the text in the last line is horizontally aligned with the start edge.
     *
     * @param { ?TextAlign } value - Default value is TextAlign.Start.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func textAlign(value: ?TextAlign): This {
        TextField.textAlign(value ?? TextAlign.Start)
        this
    }

    /**
     * Sets the font size
     *
     * @param { ?Length } value - Font size.The default font size is 16 fp.
     *     If fontSize is of the number type, the unit fp is used.
     *     The value cannot be a percentage.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func fontSize(value: ?Length): This {
        TextField.fontSize(value)
        this
    }

    /**
     * Sets the font color
     *
     * @param { ?ResourceColor } value - Color of the text. The default value is 0xe6182431.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func fontColor(value: ?ResourceColor): This {
        TextField.fontColor(value)
        this
    }

    /**
     * Called when the font weight is set
     *
     * @param { ?FontWeight } value - Weight of the font.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func fontWeight(value: ?FontWeight): This {
        TextField.fontWeight(value ?? FontWeight.Normal)
        this
    }

    /**
     * Sets the font style
     *
     * @param { ?FontStyle } value - Font style.Default value: FontStyle.Normal
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func fontStyle(value: ?FontStyle): This {
        TextField.fontStyle(value ?? FontStyle.Normal)
        this
    }

    /**
     * Called when the font list of text is set. NOTE: The 'HarmonyOS Sans' font and registered custom fonts are supported for applications. Only the 'HarmonyOS Sans' font is supported for widgets
     *
     * @param { ?ResourceStr } value - Default value is 'HarmonyOS Sans'.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func fontFamily(value: ?ResourceStr): This {
        TextField.fontFamily(transResourceStrToString(value ?? "HarmonyOS Sans"))
        this
    }

    /**
     * Set enter key type of soft keyboard
     *
     * @param { ?EnterKeyType } value - the enter key type of soft keyboard
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func enterKeyType(value: ?EnterKeyType): This {
        TextField.enterKeyType(value ?? EnterKeyType.NewLine)
        this
    }

    /**
     * Called when the inputFilter of text is set.
     *
     * NOTE:
     * Only inputs that comply with the regular expression can be displayed.
     * Other inputs are filtered out.
     * The specified regular expression can match single characters, but not strings.
     *
     * @param { ?ResourceStr } value - Regular expression pattern for input filtering.
     * @param { ?(String) -> Unit } [error] - Callback function executed when input doesn't match the pattern.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func inputFilter(value!: ?ResourceStr, error!: ?(String) -> Unit = None): This {
        let errorCallBack = if (let Some(v) <- error) {
            v
        } else {
            { _: String => }
        }
        TextField.inputFilter(value: transResourceStrToString(value ?? ""), error: errorCallBack)
        this
    }

    /**
     * Define the max length content of the text area.
     * NOTE: By default, there is no maximum number of characters.
     * When the maximum number of characters is reached,
     * no more characters can be entered, and the border turns red.
     *
     * @param { ?UInt32 } value - Maximum number of characters allowed.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func maxLength(value: ?UInt32): This {
        TextField.maxLength(value)
        this
    }

    /**
     * Called when the color of the placeholder is set
     *
     * @param { ?ResourceColor } value - Default value follows the theme.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func placeholderColor(value: ?ResourceColor): This {
        TextField.placeholderColor(value)
        this
    }

    /**
     * Called when submitted.
     *
     * @param { ?(EnterKeyType) -> Unit } callback - If it is EnterKeyType.NewLine and the text box is in inline input style, onSubmit is not triggered.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onSubmit(callback: ?(EnterKeyType) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onSubmit(tmpCallback)
        this
    }

    /**
     * Called when the input changes.
     * NOTE: In this callback, if cursor operations are performed,
     * you need to adjust the cursor logic based on the previewText parameter
     * to make sure it works seamlessly under the preview display scenario.
     *
     * @param { ?(String) -> Unit }  callback - Callback function executed when the text content changes.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onChange(callback: ?(String) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onChange(tmpCallback)
        this
    }

    /**
     * Called when using the Clipboard menu.
     *
     * @param { ?(String) -> Unit } callback - Callback function executed when copy operation is performed.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onCopy(callback: ?(String) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onCopy(tmpCallback)
        this
    }

    /**
     * Called when using the Clipboard menu.
     *
     * @param { ?(String) -> Unit } callback - Callback function executed when cut operation is performed.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onCut(callback: ?(String) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onCut(tmpCallback)
        this
    }

    /**
     * Called when using the Clipboard menu.
     *
     * @param { ?(String) -> Unit } callback - Executed when a paste operation is performed. { string } value - The text content to be pasted. { PasteEvent } event - The user-defined paste event
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onPaste(callback: ?(String) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onPaste(tmpCallback)
        this
    }

    /**
     * Called when judging whether the text editing change finished.
     * The text box is in the editing state when it has the caret placed in it, and is in the non-editing state otherwise.
     *
     * @param { ?(Bool) -> Unit} callback - Triggered when the text area status changes. If the value of isEditing is true, text area is in progress.
     * @returns { This } returns the instance of the TextArea.
     */
    @!APILevel[
        since: "22",
        syscap: "SystemCapability.ArkUI.ArkUI.Full"
    ]
    public func onEditChange(callback: ?(Bool) -> Unit): This {
        let tmpCallback = callback ?? { _ => }
        TextField.onEditChange(tmpCallback)
        this
    }

    protected override func widthInner(width: ?Length): This {
        TextField.width(width)
        this
    }

    protected override func heightInner(height: ?Length): This {
        TextField.height(height)
        this
    }

    protected override func paddingInner(value: ?Length): This {
        TextField.padding(value)
        this
    }

    /**
     * Sets the paddingInner of the TextArea.
     *
     * @params top: Sets the top of paddingInner.
     * @params right: Sets the right of paddingInner.
     * @params bottom: Sets the bottom of paddingInner.
     * @params left: Sets the left of paddingInner.
     * @returns TextArea instance.
     */
    protected override func paddingInner(top: ?Length, right: ?Length, bottom: ?Length, left: ?Length): This {
        TextField.padding(top: top, right: right, bottom: bottom, left: left)
        this
    }

    protected override func marginInner(top!: ?Length, right!: ?Length, bottom!: ?Length, left!: ?Length): This {
        TextField.margin(top: top, right: right, bottom: bottom, left: left)
        this
    }

    protected override func marginInner(value: ?Length): This {
        TextField.margin(value)
        this
    }

    /**
     * Sets the borderInner of the TextArea.
     *
     * @params width: Sets the width of borderInner.
     * @params color: Sets the color of borderInner.
     * @params radius: Sets the radius of borderInner.
     * @params style: Sets the style of borderInner.
     * @returns TextArea instance.
     */
    protected override func borderInner(
        width: ?Length,
        color: ?ResourceColor,
        radius: ?Length,
        style: ?BorderStyle
    ): This {
        TextField.border(width: width, color: color, radius: radius, style: style)
        this
    }

    protected override func borderWidthInner(width: ?Length): This {
        TextField.borderWidth(width)
        this
    }

    protected override func borderWidthInner(edgeWidths: ?EdgeWidths): This {
        TextField.borderWidth(edgeWidths)
        this
    }

    protected override func borderColorInner(color: ?ResourceColor): This {
        TextField.borderColor(color)
        this
    }

    protected override func borderRadiusInner(radius: ?Length): This {
        TextField.borderRadius(radius)
        this
    }

    protected override func borderRadiusInner(
        topLeft!: ?Length,
        topRight!: ?Length,
        bottomLeft!: ?Length,
        bottomRight!: ?Length
    ): This {
        TextField.borderRadius(topLeft: topLeft, topRight: topRight, bottomLeft: bottomLeft, bottomRight: bottomRight)
        this
    }

    protected override func borderStyleInner(style: ?BorderStyle): This {
        TextField.borderStyle(style)
        this
    }

    protected override func backgroundColorInner(value: ?ResourceColor): This {
        TextField.backgroundColor(value ?? Color.Transparent)
        this
    }
    // textInput does not need to implement pop function
    protected override func pop(): Unit {}
}
