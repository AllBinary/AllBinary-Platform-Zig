//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const InputEvent = @import("java/awt/event/InputEvent.zig").InputEvent;
const InputRobot = @import("org/allbinary/input/automation/robot/InputRobot.zig").InputRobot;
const InputRobotFactory = @import("org/allbinary/input/automation/robot/InputRobotFactory.zig").InputRobotFactory;
const TempInputRobotNames = @import("org/allbinary/input/automation/robot/TempInputRobotNames.zig").TempInputRobotNames;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const Insets = @import("java/awt/Insets.zig").Insets;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const BorderFactory = @import("javax/swing/BorderFactory.zig").BorderFactory;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const DefaultComboBoxModel = JPanel.DefaultComboBoxModel;
const ComboBoxModel = JPanel.ComboBoxModel;
const MouseActionScriptInputInterface = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputInterface.zig").MouseActionScriptInputInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MouseActionScriptInputJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    mouseActionScriptInputInterface: ?*MouseActionScriptInputInterface = null,
    button1JCheckBox: ?*JCheckBox = null,
    button2JCheckBox: ?*JCheckBox = null,
    inputAutomationTypeJComboBox: ?*JComboBox = null,
    inputTypeJLabel: ?*JLabel = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jLabel4: ?*JLabel = null,
    jLabel5: ?*JLabel = null,
    jLabel6: ?*JLabel = null,
    mouseActionJButton: ?*JButton = null,
    mouseActionJDialog: ?*JDialog = null,
    mouseDelayJTextField: ?*JTextField = null,
    mouseXJTextField: ?*JTextField = null,
    mouseYJTextField: ?*JTextField = null,
    okJButton: ?*JButton = null,
    titleJLabel: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.button1JCheckBox = null;
        this.button2JCheckBox = null;
        this.inputAutomationTypeJComboBox = null;
        this.inputTypeJLabel = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.mouseActionJButton = null;
        this.mouseActionJDialog = null;
        this.mouseDelayJTextField = null;
        this.mouseXJTextField = null;
        this.mouseYJTextField = null;
        this.okJButton = null;
        this.titleJLabel = null;
    }
    

    pub fn create1(mouseActionScriptInputInterface: ?*MouseActionScriptInputInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(mouseActionScriptInputInterface);
        return this;
    }

    pub fn jinit1(this: *Self, mouseActionScriptInputInterface: ?*MouseActionScriptInputInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(CommonLabels.getInstance().?, "START").* + mouseActionScriptInputInterface, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        this.mouseActionScriptInputInterface = mouseActionScriptInputInterface;
        const defaultComboBoxModel: ?*DefaultComboBoxModel = DefaultComboBoxModel.create();
        _ = Inheritance.call(defaultComboBoxModel.?, "addElement", .{ (jclinit_N66530: { Inheritance.clinit(TempInputRobotNames); break :jclinit_N66530 Inheritance.Declaring(TempInputRobotNames, "LOW_NAME").LOW_NAME; }) });
        _ = Inheritance.call(defaultComboBoxModel.?, "addElement", .{ (jclinit_N66569: { Inheritance.clinit(TempInputRobotNames); break :jclinit_N66569 Inheritance.Declaring(TempInputRobotNames, "SYS_NAME").SYS_NAME; }) });
        _ = Inheritance.call(defaultComboBoxModel.?, "addElement", .{ (jclinit_N66608: { Inheritance.clinit(InputRobot); break :jclinit_N66608 Inheritance.Declaring(InputRobot, "NAME").NAME; }) });
        _ = Inheritance.call(this.inputAutomationTypeJComboBox.?, "setModel", .{ defaultComboBoxModel });
        _ = this.set();
        Inheritance.bindOverrides(this);
    }
    

    pub fn set(self: *Self) void {
        const inputTypeComboBoxModel: ?*ComboBoxModel = Inheritance.upcast(?*ComboBoxModel, self.inputAutomationTypeJComboBox.?.getModel());
        _ = Inheritance.call(inputTypeComboBoxModel.?, "setSelectedItem", .{ Inheritance.receiverOf(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getInputRobotInterface").getInputRobotInterface().?, "getName").getName() });
        if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N66880: { Inheritance.clinit(InputEvent); break :jclinit_N66880 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; })) != 0) {
            _ = Inheritance.call(self.button1JCheckBox.?, "setSelected", .{ true });
        } else {
            _ = Inheritance.call(self.button1JCheckBox.?, "setSelected", .{ false });
        }
        if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N67011: { Inheritance.clinit(InputEvent); break :jclinit_N67011 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; })) != 0) {
            _ = Inheritance.call(self.button2JCheckBox.?, "setSelected", .{ true });
        } else {
            _ = Inheritance.call(self.button2JCheckBox.?, "setSelected", .{ false });
        }
        _ = Inheritance.call(self.mouseDelayJTextField.?, "setText", .{ String.valueOf(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getTime").getTime()) });
        _ = Inheritance.call(self.mouseXJTextField.?, "setText", .{ String.valueOf(Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "x").*) });
        _ = Inheritance.call(self.mouseYJTextField.?, "setText", .{ String.valueOf(Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "y").*) });
        _ = Inheritance.receiver(self.mouseActionScriptInputInterface.?, "log").log();
    }
    

    // throws Exception
    pub fn updateInputType(self: *Self) void {
        const comboBoxModel: ?*ComboBoxModel = Inheritance.upcast(?*ComboBoxModel, self.inputAutomationTypeJComboBox.?.getModel());
        const selectedItem: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, comboBoxModel.?.getSelectedItem()));
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ selectedItem })) {
            _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setInputRobotInterface", .{ Inheritance.call(InputRobotFactory.getInstance().?, "get", .{ selectedItem }) });
        }
    }
    

    // throws Exception
    pub fn update(self: *Self) void {
        _ = self.updateInputType();
        _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setTime", .{ Inheritance.callStatic(Integer, "valueOf", .{ self.mouseDelayJTextField.?.getText() }) });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Button State: "), Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks()), self, String.literal("update") });
        if (self.button1JCheckBox.?.isSelected()) {
            if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N68026: { Inheritance.clinit(InputEvent); break :jclinit_N68026 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; })) == 0) {
                _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setButtonClicks", .{ Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() | (jclinit_N68100: { Inheritance.clinit(InputEvent); break :jclinit_N68100 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; }) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Button 1 Selected: "), Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks()), self, String.literal("update") });
            }
        } else {
            if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N67828: { Inheritance.clinit(InputEvent); break :jclinit_N67828 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; })) != 0) {
                _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setButtonClicks", .{ Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() ^ (jclinit_N67902: { Inheritance.clinit(InputEvent); break :jclinit_N67902 Inheritance.Declaring(InputEvent, "BUTTON1_MASK").BUTTON1_MASK; }) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Button 1 Deselected: "), Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks()), self, String.literal("update") });
            }
        }
        if (self.button2JCheckBox.?.isSelected()) {
            if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N68445: { Inheritance.clinit(InputEvent); break :jclinit_N68445 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; })) == 0) {
                _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setButtonClicks", .{ Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() | (jclinit_N68519: { Inheritance.clinit(InputEvent); break :jclinit_N68519 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; }) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Button 2 Selected: "), Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks()), self, String.literal("update") });
            }
        } else {
            if ((Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() & (jclinit_N68247: { Inheritance.clinit(InputEvent); break :jclinit_N68247 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; })) != 0) {
                _ = Inheritance.call(self.mouseActionScriptInputInterface.?, "setButtonClicks", .{ Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks() ^ (jclinit_N68321: { Inheritance.clinit(InputEvent); break :jclinit_N68321 Inheritance.Declaring(InputEvent, "BUTTON2_MASK").BUTTON2_MASK; }) });
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Button 2 Deselected: "), Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getButtonClicks").getButtonClicks()), self, String.literal("update") });
            }
        }
        const mouseXString: ?*String = Inheritance.upcast(?*String, self.mouseXJTextField.?.getText());
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ mouseXString }) and Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ mouseXString })) {
            Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "x").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "x").*), (std.fmt.parseInt(i32, mouseXString.?.bytes, 10) catch @panic("java.lang.NumberFormatException")));
        }
        const mouseYString: ?*String = Inheritance.upcast(?*String, self.mouseYJTextField.?.getText());
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ mouseYString }) and Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ mouseYString })) {
            Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(Inheritance.receiver(self.mouseActionScriptInputInterface.?, "getPoint").getPoint().?, "y").*), (std.fmt.parseInt(i32, mouseYString.?.bytes, 10) catch @panic("java.lang.NumberFormatException")));
        }
        _ = Inheritance.receiver(self.mouseActionScriptInputInterface.?, "log").log();
    }
    

    pub fn getMouseActionJDialog(self: *Self) ?*JDialog {
        return Inheritance.upcast(?*JDialog, self.mouseActionJDialog);
    }
    

    pub fn setMouseActionJDialog(self: *Self, mouseActionJDialog: ?*JDialog) void {
        self.mouseActionJDialog = mouseActionJDialog;
    }
    

    pub fn initComponents(self: *Self) void {
        self.mouseActionJDialog = JDialog.create();
        self.titleJLabel = JLabel.create();
        self.okJButton = JButton.create();
        self.jLabel2 = JLabel.create();
        self.jLabel3 = JLabel.create();
        self.button1JCheckBox = JCheckBox.create();
        self.button2JCheckBox = JCheckBox.create();
        self.jLabel4 = JLabel.create();
        self.mouseXJTextField = JTextField.create();
        self.jLabel5 = JLabel.create();
        self.mouseYJTextField = JTextField.create();
        self.inputTypeJLabel = JLabel.create();
        self.inputAutomationTypeJComboBox = JComboBox.create();
        self.jLabel6 = JLabel.create();
        self.mouseDelayJTextField = JTextField.create();
        self.mouseActionJButton = JButton.create();
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.mouseActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 275, 185 }) });
        _ = Inheritance.call(self.titleJLabel.?, "setText", .{ String.literal("Mouse Input Options") });
        _ = Inheritance.call(self.okJButton.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.okJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Buttons:") });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Move To:") });
        _ = Inheritance.call(self.button1JCheckBox.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ONE").* });
        _ = Inheritance.call(self.button1JCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.button1JCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.button2JCheckBox.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "TWO").* });
        _ = Inheritance.call(self.button2JCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.button2JCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.button2JCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.jLabel4.?, "setText", .{ String.literal("x:") });
        _ = Inheritance.call(self.mouseXJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.jLabel5.?, "setText", .{ String.literal("y:") });
        _ = Inheritance.call(self.mouseYJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.inputTypeJLabel.?, "setText", .{ String.literal("Input Type:") });
        _ = Inheritance.call(self.jLabel6.?, "setText", .{ String.literal("Delay:") });
        _ = Inheritance.call(self.mouseDelayJTextField.?, "setText", .{ String.literal("100") });
        const mouseActionJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.mouseActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.mouseActionJDialog.?.getContentPane().?, "setLayout", .{ mouseActionJDialogLayout });
        _ = Inheritance.call(mouseActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70854: { Inheritance.clinit(GroupLayout); break :jclinit_N70854 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(mouseActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70953: { Inheritance.clinit(GroupLayout); break :jclinit_N70953 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.inputTypeJLabel }).?, "addGroup", .{ (jclinit_N70993: { Inheritance.clinit(GroupLayout); break :jclinit_N70993 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71080: { Inheritance.clinit(GroupLayout); break :jclinit_N71080 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N71108: { Inheritance.clinit(GroupLayout); break :jclinit_N71108 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel2 }).?, "addGap", .{ 25, 25, 25 }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71257: { Inheritance.clinit(GroupLayout); break :jclinit_N71257 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.jLabel6 }) }).?, "addPreferredGap", .{ (jclinit_N71311: { Inheritance.clinit(LayoutStyle); break :jclinit_N71311 LayoutStyle.ComponentPlacement; }).RELATED }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71395: { Inheritance.clinit(GroupLayout); break :jclinit_N71395 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.mouseDelayJTextField, (jclinit_N71431: { Inheritance.clinit(GroupLayout); break :jclinit_N71431 GroupLayout.Alignment; }).TRAILING, (jclinit_N71448: { Inheritance.clinit(GroupLayout); break :jclinit_N71448 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 154, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.titleJLabel }).?, "addGap", .{ 45, 45, 45 }) }).?, "addGroup", .{ (jclinit_N71557: { Inheritance.clinit(GroupLayout); break :jclinit_N71557 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addPreferredGap", .{ (jclinit_N71613: { Inheritance.clinit(LayoutStyle); break :jclinit_N71613 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, 0, 154, @as(i16, std.math.maxInt(i16)) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.button1JCheckBox }).?, "addPreferredGap", .{ (jclinit_N71730: { Inheritance.clinit(LayoutStyle); break :jclinit_N71730 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.button2JCheckBox }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71856: { Inheritance.clinit(GroupLayout); break :jclinit_N71856 GroupLayout.Alignment; }).TRAILING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addPreferredGap", .{ (jclinit_N71916: { Inheritance.clinit(LayoutStyle); break :jclinit_N71916 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.okJButton }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel4 }).?, "addPreferredGap", .{ (jclinit_N72009: { Inheritance.clinit(LayoutStyle); break :jclinit_N72009 LayoutStyle.ComponentPlacement; }).RELATED, 5, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.mouseXJTextField, (jclinit_N72058: { Inheritance.clinit(GroupLayout); break :jclinit_N72058 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 59, (jclinit_N72078: { Inheritance.clinit(GroupLayout); break :jclinit_N72078 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addPreferredGap", .{ (jclinit_N72109: { Inheritance.clinit(LayoutStyle); break :jclinit_N72109 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel5 }).?, "addPreferredGap", .{ (jclinit_N72149: { Inheritance.clinit(LayoutStyle); break :jclinit_N72149 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.mouseYJTextField, (jclinit_N72178: { Inheritance.clinit(GroupLayout); break :jclinit_N72178 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 62, @as(i16, std.math.maxInt(i16)) }) }) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(mouseActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72281: { Inheritance.clinit(GroupLayout); break :jclinit_N72281 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.titleJLabel }).?, "addPreferredGap", .{ (jclinit_N72423: { Inheritance.clinit(LayoutStyle); break :jclinit_N72423 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72482: { Inheritance.clinit(GroupLayout); break :jclinit_N72482 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.inputTypeJLabel }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, (jclinit_N72523: { Inheritance.clinit(GroupLayout); break :jclinit_N72523 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72539: { Inheritance.clinit(GroupLayout); break :jclinit_N72539 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72555: { Inheritance.clinit(GroupLayout); break :jclinit_N72555 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N72584: { Inheritance.clinit(LayoutStyle); break :jclinit_N72584 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72643: { Inheritance.clinit(GroupLayout); break :jclinit_N72643 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel2, (jclinit_N72672: { Inheritance.clinit(GroupLayout); break :jclinit_N72672 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 15, (jclinit_N72692: { Inheritance.clinit(GroupLayout); break :jclinit_N72692 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72750: { Inheritance.clinit(GroupLayout); break :jclinit_N72750 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.button1JCheckBox }).?, "addComponent", .{ self.button2JCheckBox }) }) }).?, "addPreferredGap", .{ (jclinit_N72806: { Inheritance.clinit(LayoutStyle); break :jclinit_N72806 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72865: { Inheritance.clinit(GroupLayout); break :jclinit_N72865 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel6 }).?, "addComponent", .{ self.mouseDelayJTextField, (jclinit_N72906: { Inheritance.clinit(GroupLayout); break :jclinit_N72906 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72922: { Inheritance.clinit(GroupLayout); break :jclinit_N72922 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72938: { Inheritance.clinit(GroupLayout); break :jclinit_N72938 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N72967: { Inheritance.clinit(LayoutStyle); break :jclinit_N72967 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(mouseActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73047: { Inheritance.clinit(GroupLayout); break :jclinit_N73047 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.jLabel4 }).?, "addComponent", .{ self.jLabel5 }).?, "addComponent", .{ self.mouseYJTextField, (jclinit_N73112: { Inheritance.clinit(GroupLayout); break :jclinit_N73112 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73128: { Inheritance.clinit(GroupLayout); break :jclinit_N73128 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73144: { Inheritance.clinit(GroupLayout); break :jclinit_N73144 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.mouseXJTextField, (jclinit_N73172: { Inheritance.clinit(GroupLayout); break :jclinit_N73172 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73188: { Inheritance.clinit(GroupLayout); break :jclinit_N73188 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73204: { Inheritance.clinit(GroupLayout); break :jclinit_N73204 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73233: { Inheritance.clinit(LayoutStyle); break :jclinit_N73233 LayoutStyle.ComponentPlacement; }).RELATED, (jclinit_N73250: { Inheritance.clinit(GroupLayout); break :jclinit_N73250 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.okJButton }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 100, 0 }) });
        _ = Inheritance.call(self.mouseActionJButton.?, "setText", .{ String.literal("Edit") });
        _ = Inheritance.call(self.mouseActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Mouse:") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73631: { Inheritance.clinit(GroupLayout); break :jclinit_N73631 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N73710: { Inheritance.clinit(LayoutStyle); break :jclinit_N73710 LayoutStyle.ComponentPlacement; }).RELATED, 36, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.mouseActionJButton }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73817: { Inheritance.clinit(GroupLayout); break :jclinit_N73817 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73876: { Inheritance.clinit(GroupLayout); break :jclinit_N73876 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.mouseActionJButton }) }) });
    }
    

    pub fn button2JCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn okJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = self.update();
            _ = Inheritance.call(self.getMouseActionJDialog().?, "setVisible", .{ false });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("okButtonActionPerformed"), e });
    }
    

    pub fn mouseActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.getMouseActionJDialog().?, "setVisible", .{ true });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$1";
        base: ActionListener = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn actionPerformed(jself: *Self1, evt: ?*ActionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "okJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$2";
        base: ActionListener = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn actionPerformed(jself: *Self1, evt: ?*ActionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "button2JCheckBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$3";
        base: ActionListener = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn actionPerformed(jself: *Self1, evt: ?*ActionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "mouseActionJButtonActionPerformed", .{ evt });
            }
    };
};

