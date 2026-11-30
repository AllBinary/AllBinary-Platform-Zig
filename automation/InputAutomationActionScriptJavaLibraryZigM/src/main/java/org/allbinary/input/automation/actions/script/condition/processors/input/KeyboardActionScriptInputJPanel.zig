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
const KeySingletonFactory = @import("org/allbinary/input/KeySingletonFactory.zig").KeySingletonFactory;
const InputRobot = @import("org/allbinary/input/automation/robot/InputRobot.zig").InputRobot;
const InputRobotFactory = @import("org/allbinary/input/automation/robot/InputRobotFactory.zig").InputRobotFactory;
const TempInputRobotNames = @import("org/allbinary/input/automation/robot/TempInputRobotNames.zig").TempInputRobotNames;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const Insets = @import("java/awt/Insets.zig").Insets;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const BorderFactory = @import("javax/swing/BorderFactory.zig").BorderFactory;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JRadioButton = @import("javax/swing/JRadioButton.zig").JRadioButton;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
// const SwingConstants = @import("javax/swing/SwingConstants.zig").SwingConstants;
const DefaultComboBoxModel = JPanel.DefaultComboBoxModel;
const ComboBoxModel = JPanel.ComboBoxModel;
const KeyCharDefaultComboBoxModelFactory = @import("org/allbinary/input/automation/actions/script/condition/processors/input/KeyCharDefaultComboBoxModelFactory.zig").KeyCharDefaultComboBoxModelFactory;
const KeyNameDefaultComboBoxModelFactory = @import("org/allbinary/input/automation/actions/script/condition/processors/input/KeyNameDefaultComboBoxModelFactory.zig").KeyNameDefaultComboBoxModelFactory;
const KeyboardActionScriptInputInterface = @import("org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputInterface.zig").KeyboardActionScriptInputInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const KeyboardActionScriptInputJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    keyActionScriptInputInterface: ?*KeyboardActionScriptInputInterface = null,
    addKeyJLabel: ?*JLabel = null,
    delayBetweenJLabel: ?*JLabel = null,
    delayJTextField: ?*JTextField = null,
    holdTimeJLabel: ?*JLabel = null,
    inputAutomationTypeJComboBox: ?*JComboBox = null,
    inputTypeJLabel: ?*JLabel = null,
    jLabel1: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    keyActionJButton: ?*JButton = null,
    keyActionJDialog: ?*JDialog = null,
    keyIntegerJComboBox: ?*JComboBox = null,
    keyNameJComboBox: ?*JComboBox = null,
    normalJRadioButton: ?*JRadioButton = null,
    okJButton: ?*JButton = null,
    pressJRadioButton: ?*JRadioButton = null,
    releaseJRadioButton: ?*JRadioButton = null,
    sequenceJRadioButton: ?*JRadioButton = null,
    simultaneousJRadioButton: ?*JRadioButton = null,
    testJLabel: ?*JLabel = null,
    textJTextField: ?*JTextField = null,
    timeJTextField: ?*JTextField = null,
    titleJLabel: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.addKeyJLabel = null;
        this.delayBetweenJLabel = null;
        this.delayJTextField = null;
        this.holdTimeJLabel = null;
        this.inputAutomationTypeJComboBox = null;
        this.inputTypeJLabel = null;
        this.jLabel1 = null;
        this.jPanel1 = null;
        this.keyActionJButton = null;
        this.keyActionJDialog = null;
        this.keyIntegerJComboBox = null;
        this.keyNameJComboBox = null;
        this.normalJRadioButton = null;
        this.okJButton = null;
        this.pressJRadioButton = null;
        this.releaseJRadioButton = null;
        this.sequenceJRadioButton = null;
        this.simultaneousJRadioButton = null;
        this.testJLabel = null;
        this.textJTextField = null;
        this.timeJTextField = null;
        this.titleJLabel = null;
    }
    

    pub fn create1(keyActionScriptInputInterface: ?*KeyboardActionScriptInputInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(keyActionScriptInputInterface);
        return this;
    }

    pub fn jinit1(this: *Self, keyActionScriptInputInterface: ?*KeyboardActionScriptInputInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        this.keyActionScriptInputInterface = keyActionScriptInputInterface;
        const defaultComboBoxModel: ?*DefaultComboBoxModel = DefaultComboBoxModel.create();
        _ = Inheritance.call(defaultComboBoxModel.?, "addElement", .{ (jclinit_N66500: { Inheritance.clinit(TempInputRobotNames); break :jclinit_N66500 Inheritance.Declaring(TempInputRobotNames, "DX_NAME").DX_NAME; }) });
        _ = Inheritance.call(defaultComboBoxModel.?, "addElement", .{ (jclinit_N66539: { Inheritance.clinit(InputRobot); break :jclinit_N66539 Inheritance.Declaring(InputRobot, "NAME").NAME; }) });
        _ = Inheritance.call(this.inputAutomationTypeJComboBox.?, "setModel", .{ defaultComboBoxModel });
        _ = Inheritance.call(this.keyNameJComboBox.?, "setModel", .{ KeyNameDefaultComboBoxModelFactory.getInstance() });
        _ = Inheritance.call(this.keyIntegerJComboBox.?, "setModel", .{ KeyCharDefaultComboBoxModelFactory.getInstance() });
        if (Inheritance.receiver(this.keyActionScriptInputInterface.?, "isNormal").isNormal()) {
            _ = Inheritance.call(this.normalJRadioButton.?, "setSelected", .{ true });
            _ = Inheritance.call(this.pressJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(this.releaseJRadioButton.?, "setSelected", .{ false });
        } else if (Inheritance.receiver(this.keyActionScriptInputInterface.?, "isPress").isPress()) {
            _ = Inheritance.call(this.normalJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(this.pressJRadioButton.?, "setSelected", .{ true });
            _ = Inheritance.call(this.releaseJRadioButton.?, "setSelected", .{ false });
        } else if (Inheritance.receiver(this.keyActionScriptInputInterface.?, "isRelease").isRelease()) {
            _ = Inheritance.call(this.normalJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(this.pressJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(this.releaseJRadioButton.?, "setSelected", .{ true });
        }
        _ = this.set();
        Inheritance.bindOverrides(this);
    }
    

    pub fn set(self: *Self) void {
        const inputTypeComboBoxModel: ?*ComboBoxModel = Inheritance.upcast(?*ComboBoxModel, self.inputAutomationTypeJComboBox.?.getModel());
        _ = Inheritance.call(inputTypeComboBoxModel.?, "setSelectedItem", .{ Inheritance.receiverOf(Inheritance.receiver(self.keyActionScriptInputInterface.?, "getInputRobotInterface").getInputRobotInterface().?, "getName").getName() });
        _ = Inheritance.call(self.textJTextField.?, "setText", .{ Inheritance.receiver(self.keyActionScriptInputInterface.?, "getText").getText() });
        _ = Inheritance.call(self.delayJTextField.?, "setText", .{ String.valueOf(Inheritance.receiver(self.keyActionScriptInputInterface.?, "getDelayBetweenKeys").getDelayBetweenKeys()) });
        _ = Inheritance.call(self.timeJTextField.?, "setText", .{ String.valueOf(Inheritance.receiver(self.keyActionScriptInputInterface.?, "getTime").getTime()) });
        _ = Inheritance.receiver(self.keyActionScriptInputInterface.?, "log").log();
    }
    

    // throws Exception
    pub fn updateInputType(self: *Self) void {
        const comboBoxModel: ?*ComboBoxModel = Inheritance.upcast(?*ComboBoxModel, self.inputAutomationTypeJComboBox.?.getModel());
        const selectedItem: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, comboBoxModel.?.getSelectedItem()));
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ selectedItem })) {
            _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setInputRobotInterface", .{ Inheritance.call(InputRobotFactory.getInstance().?, "get", .{ selectedItem }) });
        }
    }
    

    pub fn getSelectedKey(self: *Self) ?*Integer {
        const comboBoxModel: ?*ComboBoxModel = Inheritance.upcast(?*ComboBoxModel, self.keyNameJComboBox.?.getModel());
        const selectedItem: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, comboBoxModel.?.getSelectedItem()));
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ selectedItem })) {
            return Inheritance.upcast(?*Integer, Inheritance.upcast(?*Integer, Inheritance.cast(?*Integer, Inheritance.call(KeySingletonFactory.getHashtable().?, "get", .{ selectedItem }))));
        }
        return null;
    }
    

    pub fn updateKeys(self: *Self) void {
        const text: ?*String = Inheritance.upcast(?*String, self.textJTextField.?.getText());
        _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setText", .{ text });
    }
    

    // throws Exception
    pub fn update(self: *Self) void {
        _ = self.updateInputType();
        _ = self.updateKeys();
        _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setTime", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ self.timeJTextField.?.getText() }).?, "intValue").intValue() });
        _ = Inheritance.receiver(self.keyActionScriptInputInterface.?, "log").log();
    }
    

    pub fn getKeyActionJDialog(self: *Self) ?*JDialog {
        return Inheritance.upcast(?*JDialog, self.keyActionJDialog);
    }
    

    pub fn setKeyActionJDialog(self: *Self, keyActionJDialog: ?*JDialog) void {
        self.keyActionJDialog = keyActionJDialog;
    }
    

    pub fn initComponents(self: *Self) void {
        self.keyActionJDialog = JDialog.create();
        self.titleJLabel = JLabel.create();
        self.addKeyJLabel = JLabel.create();
        self.keyNameJComboBox = JComboBox.create();
        self.timeJTextField = JTextField.create();
        self.holdTimeJLabel = JLabel.create();
        self.inputAutomationTypeJComboBox = JComboBox.create();
        self.inputTypeJLabel = JLabel.create();
        self.delayJTextField = JTextField.create();
        self.delayBetweenJLabel = JLabel.create();
        self.testJLabel = JLabel.create();
        self.textJTextField = JTextField.create();
        self.pressJRadioButton = JRadioButton.create();
        self.releaseJRadioButton = JRadioButton.create();
        self.normalJRadioButton = JRadioButton.create();
        self.simultaneousJRadioButton = JRadioButton.create();
        self.sequenceJRadioButton = JRadioButton.create();
        self.jPanel1 = JPanel.create();
        self.okJButton = JButton.create();
        self.keyIntegerJComboBox = JComboBox.create();
        self.keyActionJButton = JButton.create();
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.keyActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 255, 280 }) });
        _ = Inheritance.call(self.titleJLabel.?, "setHorizontalAlignment", .{ (jclinit_N69078: { Inheritance.clinit(SwingConstants); break :jclinit_N69078 Inheritance.Declaring(SwingConstants, "CENTER").CENTER; }) });
        _ = Inheritance.call(self.titleJLabel.?, "setText", .{ String.literal("Keyboard Input Options") });
        _ = Inheritance.call(self.addKeyJLabel.?, "setText", .{ String.literal("Add Key:") });
        _ = Inheritance.call(self.keyNameJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.timeJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.holdTimeJLabel.?, "setText", .{ String.literal("Hold Time (ms):") });
        _ = Inheritance.call(self.inputTypeJLabel.?, "setText", .{ String.literal("Input Type:") });
        _ = Inheritance.call(self.delayJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.delayBetweenJLabel.?, "setText", .{ String.literal("Delay Between Keys (ms):") });
        _ = Inheritance.call(self.testJLabel.?, "setText", .{ String.literal("Text:") });
        _ = Inheritance.call(self.textJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.pressJRadioButton.?, "setText", .{ String.literal("Press") });
        _ = Inheritance.call(self.pressJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.pressJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.pressJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.releaseJRadioButton.?, "setText", .{ String.literal("Release") });
        _ = Inheritance.call(self.releaseJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.releaseJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.releaseJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.normalJRadioButton.?, "setSelected", .{ true });
        _ = Inheritance.call(self.normalJRadioButton.?, "setText", .{ String.literal("Normal") });
        _ = Inheritance.call(self.normalJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.normalJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.normalJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.simultaneousJRadioButton.?, "setSelected", .{ true });
        _ = Inheritance.call(self.simultaneousJRadioButton.?, "setText", .{ String.literal("Simultaneous") });
        _ = Inheritance.call(self.simultaneousJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.simultaneousJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.simultaneousJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.sequenceJRadioButton.?, "setText", .{ String.literal("Sequence") });
        _ = Inheritance.call(self.sequenceJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.sequenceJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.sequenceJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.okJButton.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.okJButton.?, "setHorizontalTextPosition", .{ (jclinit_N70934: { Inheritance.clinit(SwingConstants); break :jclinit_N70934 Inheritance.Declaring(SwingConstants, "CENTER").CENTER; }) });
        _ = Inheritance.call(self.okJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous7.create(self)) });
        _ = Inheritance.call(self.jPanel1.?, "add", .{ self.okJButton });
        _ = Inheritance.call(self.keyIntegerJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        const keyActionJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.keyActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.keyActionJDialog.?.getContentPane().?, "setLayout", .{ keyActionJDialogLayout });
        _ = Inheritance.call(keyActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71376: { Inheritance.clinit(GroupLayout); break :jclinit_N71376 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(keyActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71503: { Inheritance.clinit(GroupLayout); break :jclinit_N71503 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71601: { Inheritance.clinit(GroupLayout); break :jclinit_N71601 GroupLayout.Alignment; }).LEADING, false }).?, "addComponent", .{ self.addKeyJLabel, (jclinit_N71634: { Inheritance.clinit(GroupLayout); break :jclinit_N71634 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71650: { Inheritance.clinit(GroupLayout); break :jclinit_N71650 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.inputTypeJLabel, (jclinit_N71694: { Inheritance.clinit(GroupLayout); break :jclinit_N71694 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71710: { Inheritance.clinit(GroupLayout); break :jclinit_N71710 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }).?, "addPreferredGap", .{ (jclinit_N71755: { Inheritance.clinit(LayoutStyle); break :jclinit_N71755 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71821: { Inheritance.clinit(GroupLayout); break :jclinit_N71821 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, 0, 148, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.textJTextField, (jclinit_N71893: { Inheritance.clinit(GroupLayout); break :jclinit_N71893 GroupLayout.Alignment; }).LEADING, (jclinit_N71910: { Inheritance.clinit(GroupLayout); break :jclinit_N71910 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 148, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.keyNameJComboBox, 0, 101, @as(i16, std.math.maxInt(i16)) }).?, "addPreferredGap", .{ (jclinit_N72032: { Inheritance.clinit(LayoutStyle); break :jclinit_N72032 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.keyIntegerJComboBox, (jclinit_N72061: { Inheritance.clinit(GroupLayout); break :jclinit_N72061 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 41, (jclinit_N72081: { Inheritance.clinit(GroupLayout); break :jclinit_N72081 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }) }).?, "addComponent", .{ self.testJLabel, (jclinit_N72115: { Inheritance.clinit(GroupLayout); break :jclinit_N72115 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 60, (jclinit_N72135: { Inheritance.clinit(GroupLayout); break :jclinit_N72135 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.normalJRadioButton }).?, "addPreferredGap", .{ (jclinit_N72234: { Inheritance.clinit(LayoutStyle); break :jclinit_N72234 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.pressJRadioButton }).?, "addPreferredGap", .{ (jclinit_N72274: { Inheritance.clinit(LayoutStyle); break :jclinit_N72274 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.releaseJRadioButton }).?, "addPreferredGap", .{ (jclinit_N72314: { Inheritance.clinit(LayoutStyle); break :jclinit_N72314 LayoutStyle.ComponentPlacement; }).RELATED, 48, (jclinit_N72335: { Inheritance.clinit(GroupLayout); break :jclinit_N72335 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ (jclinit_N72364: { Inheritance.clinit(GroupLayout); break :jclinit_N72364 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.holdTimeJLabel }).?, "addGap", .{ 22, 22, 22 }).?, "addComponent", .{ self.timeJTextField, (jclinit_N72456: { Inheritance.clinit(GroupLayout); break :jclinit_N72456 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 113, @as(i16, std.math.maxInt(i16)) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.delayBetweenJLabel }).?, "addPreferredGap", .{ (jclinit_N72556: { Inheritance.clinit(LayoutStyle); break :jclinit_N72556 LayoutStyle.ComponentPlacement; }).RELATED, 15, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.delayJTextField, (jclinit_N72605: { Inheritance.clinit(GroupLayout); break :jclinit_N72605 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 68, (jclinit_N72625: { Inheritance.clinit(GroupLayout); break :jclinit_N72625 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.simultaneousJRadioButton }).?, "addPreferredGap", .{ (jclinit_N72705: { Inheritance.clinit(LayoutStyle); break :jclinit_N72705 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.sequenceJRadioButton }) }) }).?, "addContainerGap").addContainerGap() }).?, "addComponent", .{ self.titleJLabel, (jclinit_N72760: { Inheritance.clinit(GroupLayout); break :jclinit_N72760 GroupLayout.Alignment; }).TRAILING, (jclinit_N72777: { Inheritance.clinit(GroupLayout); break :jclinit_N72777 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 229, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jPanel1, (jclinit_N72825: { Inheritance.clinit(GroupLayout); break :jclinit_N72825 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 229, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(keyActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72917: { Inheritance.clinit(GroupLayout); break :jclinit_N72917 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.titleJLabel }).?, "addPreferredGap", .{ (jclinit_N73101: { Inheritance.clinit(LayoutStyle); break :jclinit_N73101 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73160: { Inheritance.clinit(GroupLayout); break :jclinit_N73160 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.inputTypeJLabel }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, (jclinit_N73201: { Inheritance.clinit(GroupLayout); break :jclinit_N73201 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73217: { Inheritance.clinit(GroupLayout); break :jclinit_N73217 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73233: { Inheritance.clinit(GroupLayout); break :jclinit_N73233 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73262: { Inheritance.clinit(LayoutStyle); break :jclinit_N73262 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73328: { Inheritance.clinit(GroupLayout); break :jclinit_N73328 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.addKeyJLabel }).?, "addComponent", .{ self.keyIntegerJComboBox, (jclinit_N73369: { Inheritance.clinit(GroupLayout); break :jclinit_N73369 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73385: { Inheritance.clinit(GroupLayout); break :jclinit_N73385 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73401: { Inheritance.clinit(GroupLayout); break :jclinit_N73401 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.keyNameJComboBox, (jclinit_N73429: { Inheritance.clinit(GroupLayout); break :jclinit_N73429 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73445: { Inheritance.clinit(GroupLayout); break :jclinit_N73445 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73461: { Inheritance.clinit(GroupLayout); break :jclinit_N73461 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73490: { Inheritance.clinit(LayoutStyle); break :jclinit_N73490 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73549: { Inheritance.clinit(GroupLayout); break :jclinit_N73549 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.testJLabel }).?, "addComponent", .{ self.textJTextField, (jclinit_N73590: { Inheritance.clinit(GroupLayout); break :jclinit_N73590 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73606: { Inheritance.clinit(GroupLayout); break :jclinit_N73606 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73622: { Inheritance.clinit(GroupLayout); break :jclinit_N73622 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73651: { Inheritance.clinit(LayoutStyle); break :jclinit_N73651 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73717: { Inheritance.clinit(GroupLayout); break :jclinit_N73717 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.pressJRadioButton }).?, "addComponent", .{ self.normalJRadioButton }).?, "addComponent", .{ self.releaseJRadioButton }) }).?, "addPreferredGap", .{ (jclinit_N73783: { Inheritance.clinit(LayoutStyle); break :jclinit_N73783 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73842: { Inheritance.clinit(GroupLayout); break :jclinit_N73842 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.holdTimeJLabel }).?, "addComponent", .{ self.timeJTextField, (jclinit_N73883: { Inheritance.clinit(GroupLayout); break :jclinit_N73883 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73899: { Inheritance.clinit(GroupLayout); break :jclinit_N73899 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73915: { Inheritance.clinit(GroupLayout); break :jclinit_N73915 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73944: { Inheritance.clinit(LayoutStyle); break :jclinit_N73944 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N74003: { Inheritance.clinit(GroupLayout); break :jclinit_N74003 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.delayBetweenJLabel }).?, "addComponent", .{ self.delayJTextField, (jclinit_N74044: { Inheritance.clinit(GroupLayout); break :jclinit_N74044 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N74060: { Inheritance.clinit(GroupLayout); break :jclinit_N74060 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N74076: { Inheritance.clinit(GroupLayout); break :jclinit_N74076 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N74105: { Inheritance.clinit(LayoutStyle); break :jclinit_N74105 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(keyActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N74164: { Inheritance.clinit(GroupLayout); break :jclinit_N74164 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.simultaneousJRadioButton }).?, "addComponent", .{ self.sequenceJRadioButton }) }).?, "addPreferredGap", .{ (jclinit_N74218: { Inheritance.clinit(LayoutStyle); break :jclinit_N74218 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jPanel1, (jclinit_N74247: { Inheritance.clinit(GroupLayout); break :jclinit_N74247 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N74263: { Inheritance.clinit(GroupLayout); break :jclinit_N74263 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N74279: { Inheritance.clinit(GroupLayout); break :jclinit_N74279 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 100, 0 }) });
        _ = Inheritance.call(self.keyActionJButton.?, "setText", .{ String.literal("Edit") });
        _ = Inheritance.call(self.keyActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous9.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Key:") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74632: { Inheritance.clinit(GroupLayout); break :jclinit_N74632 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N74711: { Inheritance.clinit(LayoutStyle); break :jclinit_N74711 LayoutStyle.ComponentPlacement; }).RELATED, 49, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.keyActionJButton }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74818: { Inheritance.clinit(GroupLayout); break :jclinit_N74818 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74877: { Inheritance.clinit(GroupLayout); break :jclinit_N74877 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.keyActionJButton }) }) });
    }
    

    pub fn prependText(self: *Self, integer: ?*Integer) void {
        if (!Object.isNull(integer)) {
            const newKey: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("&#"), String.valueOf(integer.?)), String.literal(";")));
            _ = Inheritance.call(self.textJTextField.?, "setText", .{ String.plus(newKey, self.textJTextField.?.getText()) });
        }
    }
    

    pub fn keyIntegerJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.keyIntegerJComboBox.?.getSelectedIndex();
        _ = Inheritance.call(self.keyNameJComboBox.?, "setSelectedIndex", .{ self.keyIntegerJComboBox.?.getSelectedIndex() });
    }
    

    pub fn sequenceJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        if (self.sequenceJRadioButton.?.isSelected()) {
            _ = Inheritance.call(self.delayJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ONE").* });
            _ = Inheritance.call(self.simultaneousJRadioButton.?, "setSelected", .{ false });
        }
    }
    

    pub fn simultaneousJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        if (self.simultaneousJRadioButton.?.isSelected()) {
            _ = Inheritance.call(self.delayJTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
            _ = Inheritance.call(self.sequenceJRadioButton.?, "setSelected", .{ false });
        }
    }
    

    pub fn keyNameJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const integer: ?*Integer = Inheritance.upcast(?*Integer, self.getSelectedKey());
        _ = Inheritance.call(self, "prependText", .{ integer });
        _ = Inheritance.call(self.keyIntegerJComboBox.?, "setSelectedIndex", .{ self.keyNameJComboBox.?.getSelectedIndex() });
    }
    

    pub fn okJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = self.update();
            _ = Inheritance.call(self.getKeyActionJDialog().?, "setVisible", .{ false });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("okButtonActionPerformed"), e });
    }
    

    pub fn keyActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.getKeyActionJDialog().?, "setVisible", .{ true });
    }
    

    pub fn normalJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        if (self.normalJRadioButton.?.isSelected()) {
            _ = Inheritance.receiver(self.keyActionScriptInputInterface.?, "setNormal").setNormal();
            _ = Inheritance.call(self.pressJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(self.releaseJRadioButton.?, "setSelected", .{ false });
        }
    }
    

    pub fn releaseJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        if (self.releaseJRadioButton.?.isSelected()) {
            _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setRelease", .{ true });
            _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setPress", .{ false });
            _ = Inheritance.call(self.pressJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(self.normalJRadioButton.?, "setSelected", .{ false });
        }
    }
    

    pub fn pressJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        if (self.pressJRadioButton.?.isSelected()) {
            _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setPress", .{ true });
            _ = Inheritance.call(self.keyActionScriptInputInterface.?, "setRelease", .{ false });
            _ = Inheritance.call(self.releaseJRadioButton.?, "setSelected", .{ false });
            _ = Inheritance.call(self.normalJRadioButton.?, "setSelected", .{ false });
        }
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$1";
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
                _ = Inheritance.call(self, "keyNameJComboBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$2";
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
                _ = Inheritance.call(self, "pressJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$3";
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
                _ = Inheritance.call(self, "releaseJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$4";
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
                _ = Inheritance.call(self, "normalJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$5";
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
                _ = Inheritance.call(self, "simultaneousJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$6";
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
                _ = Inheritance.call(self, "sequenceJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$7";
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
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$8";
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
                _ = Inheritance.call(self, "keyIntegerJComboBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$9";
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
                _ = Inheritance.call(self, "keyActionJButtonActionPerformed", .{ evt });
            }
    };
};

