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
// package org.allbinary.input.automation.actions.script.condition

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const ColorRangeInterface = @import("org/allbinary/media/image/analysis/ColorRangeInterface.zig").ColorRangeInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const ColorAtActionScriptConditionInterface = @import("org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionInterface.zig").ColorAtActionScriptConditionInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;

pub const ColorAtActionScriptConditionJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    colorAtActionScriptConditionInterface: ?*ColorAtActionScriptConditionInterface = null,
    blueJLabel: ?*JLabel = null,
    colorAtActionJButton: ?*JButton = null,
    colorAtActionJDialog: ?*JDialog = null,
    colorAtXJTextField: ?*JTextField = null,
    colorAtYJTextField: ?*JTextField = null,
    colorRangeJLabel: ?*JLabel = null,
    greenJLabel: ?*JLabel = null,
    jLabel1: ?*JLabel = null,
    locationJLabel: ?*JLabel = null,
    maxBlueJTextField: ?*JTextField = null,
    maxGreenJTextField: ?*JTextField = null,
    maxJLabel: ?*JLabel = null,
    maxRedJTextField: ?*JTextField = null,
    minBlueJTextField: ?*JTextField = null,
    minGreenJTextField: ?*JTextField = null,
    minJLabel: ?*JLabel = null,
    minRedJTextField: ?*JTextField = null,
    okJButton: ?*JButton = null,
    redJLabel: ?*JLabel = null,
    titleJLabel: ?*JLabel = null,
    xJLabel: ?*JLabel = null,
    yJLabel: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.blueJLabel = null;
        this.colorAtActionJButton = null;
        this.colorAtActionJDialog = null;
        this.colorAtXJTextField = null;
        this.colorAtYJTextField = null;
        this.colorRangeJLabel = null;
        this.greenJLabel = null;
        this.jLabel1 = null;
        this.locationJLabel = null;
        this.maxBlueJTextField = null;
        this.maxGreenJTextField = null;
        this.maxJLabel = null;
        this.maxRedJTextField = null;
        this.minBlueJTextField = null;
        this.minGreenJTextField = null;
        this.minJLabel = null;
        this.minRedJTextField = null;
        this.okJButton = null;
        this.redJLabel = null;
        this.titleJLabel = null;
        this.xJLabel = null;
        this.yJLabel = null;
    }
    

    pub fn create1(colorAtActionScriptConditionInterface: ?*ColorAtActionScriptConditionInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(colorAtActionScriptConditionInterface);
        return this;
    }

    pub fn jinit1(this: *Self, colorAtActionScriptConditionInterface: ?*ColorAtActionScriptConditionInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface;
        _ = this.set();
        Inheritance.bindOverrides(this);
    }
    

    pub fn set(self: *Self) void {
        const colorRangeInterface: ?*ColorRangeInterface = Inheritance.upcast(?*ColorRangeInterface, self.colorAtActionScriptConditionInterface.?.getColorRangeInterface());
        _ = Inheritance.call(self.getMinRedJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMinRed()) });
        _ = Inheritance.call(self.getMaxRedJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMaxRed()) });
        _ = Inheritance.call(self.getMinGreenJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMinGreen()) });
        _ = Inheritance.call(self.getMaxGreenJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMaxGreen()) });
        _ = Inheritance.call(self.getMinBlueJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMinBlue()) });
        _ = Inheritance.call(self.getMaxBlueJTextField().?, "setText", .{ String.valueOf(colorRangeInterface.?.getMaxBlue()) });
        _ = Inheritance.call(self.getColorAtXJTextField().?, "setText", .{ String.valueOf(Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "x").*) });
        _ = Inheritance.call(self.getColorAtYJTextField().?, "setText", .{ String.valueOf(Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "y").*) });
        _ = self.colorAtActionScriptConditionInterface.?.log();
    }
    

    pub fn update(self: *Self) void {
        const colorRangeInterface: ?*ColorRangeInterface = Inheritance.upcast(?*ColorRangeInterface, self.colorAtActionScriptConditionInterface.?.getColorRangeInterface());
        _ = Inheritance.call(colorRangeInterface.?, "setMinRed", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMinRedJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxRed", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMaxRedJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMinGreen", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMinGreenJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxGreen", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMaxGreenJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMinBlue", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMinBlueJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxBlue", .{ Inheritance.receiverOf(Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.receiverOf(self.getMaxBlueJTextField().?, "getText").getText() }).?, "intValue").intValue() });
        const xString: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(self.getColorAtXJTextField().?, "getText").getText());
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ xString }) and Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ xString })) {
            Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "x").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "x").*), (std.fmt.parseInt(i32, xString.?.bytes, 10) catch @panic("java.lang.NumberFormatException")));
        }
        const yString: ?*String = Inheritance.upcast(?*String, Inheritance.receiverOf(self.getColorAtYJTextField().?, "getText").getText());
        if (!Inheritance.call(StringValidationUtil.getInstance().?, "isEmpty", .{ yString }) and Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ yString })) {
            Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "y").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.colorAtActionScriptConditionInterface.?.getPoint().?, "y").*), (std.fmt.parseInt(i32, xString.?.bytes, 10) catch @panic("java.lang.NumberFormatException")));
        }
        _ = self.colorAtActionScriptConditionInterface.?.log();
    }
    

    pub fn getColorAtXJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.colorAtXJTextField);
    }
    

    pub fn setColorAtXJTextField(self: *Self, colorAtXJTextField: ?*JTextField) void {
        self.colorAtXJTextField = colorAtXJTextField;
    }
    

    pub fn getColorAtYJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.colorAtYJTextField);
    }
    

    pub fn setColorAtYJTextField(self: *Self, colorAtYJTextField: ?*JTextField) void {
        self.colorAtYJTextField = colorAtYJTextField;
    }
    

    pub fn getMaxBlueJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxBlueJTextField);
    }
    

    pub fn setMaxBlueJTextField(self: *Self, maxBlueJTextField: ?*JTextField) void {
        self.maxBlueJTextField = maxBlueJTextField;
    }
    

    pub fn getMaxGreenJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxGreenJTextField);
    }
    

    pub fn setMaxGreenJTextField(self: *Self, maxGreenJTextField: ?*JTextField) void {
        self.maxGreenJTextField = maxGreenJTextField;
    }
    

    pub fn getMaxRedJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxRedJTextField);
    }
    

    pub fn setMaxRedJTextField(self: *Self, maxRedJTextField: ?*JTextField) void {
        self.maxRedJTextField = maxRedJTextField;
    }
    

    pub fn getMinBlueJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minBlueJTextField);
    }
    

    pub fn setMinBlueJTextField(self: *Self, minBlueJTextField: ?*JTextField) void {
        self.minBlueJTextField = minBlueJTextField;
    }
    

    pub fn getMinGreenJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minGreenJTextField);
    }
    

    pub fn setMinGreenJTextField(self: *Self, minGreenJTextField: ?*JTextField) void {
        self.minGreenJTextField = minGreenJTextField;
    }
    

    pub fn getMinRedJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minRedJTextField);
    }
    

    pub fn setMinRedJTextField(self: *Self, minRedJTextField: ?*JTextField) void {
        self.minRedJTextField = minRedJTextField;
    }
    

    pub fn getYJLabel(self: *Self) ?*JLabel {
        return Inheritance.upcast(?*JLabel, self.yJLabel);
    }
    

    pub fn setYJLabel(self: *Self, yJLabel: ?*JLabel) void {
        self.yJLabel = yJLabel;
    }
    

    pub fn getColorAtActionJDialog(self: *Self) ?*JDialog {
        return Inheritance.upcast(?*JDialog, self.colorAtActionJDialog);
    }
    

    pub fn setColorAtActionJDialog(self: *Self, colorAtActionJDialog: ?*JDialog) void {
        self.colorAtActionJDialog = colorAtActionJDialog;
    }
    

    pub fn initComponents(self: *Self) void {
        self.colorAtActionJDialog = JDialog.create();
        self.titleJLabel = JLabel.create();
        self.locationJLabel = JLabel.create();
        self.colorAtXJTextField = JTextField.create();
        self.xJLabel = JLabel.create();
        self.yJLabel = JLabel.create();
        self.colorAtYJTextField = JTextField.create();
        self.colorRangeJLabel = JLabel.create();
        self.redJLabel = JLabel.create();
        self.minJLabel = JLabel.create();
        self.maxJLabel = JLabel.create();
        self.greenJLabel = JLabel.create();
        self.blueJLabel = JLabel.create();
        self.minRedJTextField = JTextField.create();
        self.maxRedJTextField = JTextField.create();
        self.maxGreenJTextField = JTextField.create();
        self.minBlueJTextField = JTextField.create();
        self.maxBlueJTextField = JTextField.create();
        self.okJButton = JButton.create();
        self.minGreenJTextField = JTextField.create();
        self.colorAtActionJButton = JButton.create();
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.colorAtActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 350, 250 }) });
        _ = Inheritance.call(self.titleJLabel.?, "setText", .{ String.literal("              Color At Action Options            ") });
        _ = Inheritance.call(self.locationJLabel.?, "setText", .{ String.literal("Location:") });
        _ = Inheritance.call(self.xJLabel.?, "setText", .{ String.literal("X:") });
        _ = Inheritance.call(self.yJLabel.?, "setText", .{ String.literal("Y:") });
        _ = Inheritance.call(self.colorRangeJLabel.?, "setText", .{ String.literal("Color Range") });
        _ = Inheritance.call(self.redJLabel.?, "setText", .{ String.literal("Red:") });
        _ = Inheritance.call(self.minJLabel.?, "setText", .{ String.literal("Minimum") });
        _ = Inheritance.call(self.maxJLabel.?, "setText", .{ String.literal("Maximum") });
        _ = Inheritance.call(self.greenJLabel.?, "setText", .{ String.literal("Green:") });
        _ = Inheritance.call(self.blueJLabel.?, "setText", .{ String.literal("Blue:") });
        _ = Inheritance.call(self.okJButton.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.okJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        const colorAtActionJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.colorAtActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.colorAtActionJDialog.?.getContentPane().?, "setLayout", .{ colorAtActionJDialogLayout });
        _ = Inheritance.call(colorAtActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70295: { Inheritance.clinit(GroupLayout); break :jclinit_N70295 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.receiverOf(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70387: { Inheritance.clinit(GroupLayout); break :jclinit_N70387 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70506: { Inheritance.clinit(GroupLayout); break :jclinit_N70506 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.okJButton }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70616: { Inheritance.clinit(GroupLayout); break :jclinit_N70616 GroupLayout.Alignment; }).LEADING, false }).?, "addGroup", .{ Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N70725: { Inheritance.clinit(GroupLayout); break :jclinit_N70725 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.blueJLabel }).?, "addComponent", .{ self.greenJLabel }).?, "addComponent", .{ self.redJLabel }).?, "addComponent", .{ self.colorRangeJLabel }) }).?, "addGap", .{ 29, 29, 29 }) }).?, "addGroup", .{ (jclinit_N70821: { Inheritance.clinit(GroupLayout); break :jclinit_N70821 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.locationJLabel }).?, "addPreferredGap", .{ (jclinit_N70903: { Inheritance.clinit(LayoutStyle); break :jclinit_N70903 LayoutStyle.ComponentPlacement; }).RELATED, (jclinit_N70920: { Inheritance.clinit(GroupLayout); break :jclinit_N70920 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.xJLabel }).?, "addGap", .{ 18, 18, 18 }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71047: { Inheritance.clinit(GroupLayout); break :jclinit_N71047 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.minBlueJTextField, (jclinit_N71076: { Inheritance.clinit(GroupLayout); break :jclinit_N71076 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 40, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.minGreenJTextField, (jclinit_N71124: { Inheritance.clinit(GroupLayout); break :jclinit_N71124 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 40, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.minJLabel, (jclinit_N71179: { Inheritance.clinit(GroupLayout); break :jclinit_N71179 GroupLayout.Alignment; }).TRAILING, (jclinit_N71196: { Inheritance.clinit(GroupLayout); break :jclinit_N71196 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71212: { Inheritance.clinit(GroupLayout); break :jclinit_N71212 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.minRedJTextField, (jclinit_N71256: { Inheritance.clinit(GroupLayout); break :jclinit_N71256 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 40, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.colorAtXJTextField, (jclinit_N71304: { Inheritance.clinit(GroupLayout); break :jclinit_N71304 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 40, @as(i16, std.math.maxInt(i16)) }) }).?, "addGap", .{ 16, 16, 16 }) }) }).?, "addGap", .{ 6, 6, 6 }).?, "addComponent", .{ self.yJLabel }).?, "addGap", .{ 24, 24, 24 }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71455: { Inheritance.clinit(GroupLayout); break :jclinit_N71455 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.maxJLabel, (jclinit_N71491: { Inheritance.clinit(GroupLayout); break :jclinit_N71491 GroupLayout.Alignment; }).LEADING, (jclinit_N71508: { Inheritance.clinit(GroupLayout); break :jclinit_N71508 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71524: { Inheritance.clinit(GroupLayout); break :jclinit_N71524 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ (jclinit_N71567: { Inheritance.clinit(GroupLayout); break :jclinit_N71567 GroupLayout.Alignment; }).LEADING, Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 1, 1, 1 }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N71677: { Inheritance.clinit(GroupLayout); break :jclinit_N71677 GroupLayout.Alignment; }).LEADING, false }).?, "addComponent", .{ self.maxBlueJTextField, (jclinit_N71717: { Inheritance.clinit(GroupLayout); break :jclinit_N71717 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.maxRedJTextField, (jclinit_N71753: { Inheritance.clinit(GroupLayout); break :jclinit_N71753 GroupLayout.Alignment; }).TRAILING, (jclinit_N71770: { Inheritance.clinit(GroupLayout); break :jclinit_N71770 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 43, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.maxGreenJTextField, (jclinit_N71825: { Inheritance.clinit(GroupLayout); break :jclinit_N71825 GroupLayout.Alignment; }).TRAILING, (jclinit_N71842: { Inheritance.clinit(GroupLayout); break :jclinit_N71842 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 43, (jclinit_N71862: { Inheritance.clinit(GroupLayout); break :jclinit_N71862 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addComponent", .{ self.colorAtYJTextField, (jclinit_N71901: { Inheritance.clinit(GroupLayout); break :jclinit_N71901 GroupLayout.Alignment; }).LEADING, (jclinit_N71918: { Inheritance.clinit(GroupLayout); break :jclinit_N71918 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 44, @as(i16, std.math.maxInt(i16)) }) }).?, "addGap", .{ 22, 22, 22 }) }).?, "addGroup", .{ (jclinit_N71985: { Inheritance.clinit(GroupLayout); break :jclinit_N71985 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addComponent", .{ self.titleJLabel }).?, "addGap", .{ 33, 33, 33 }) }) }) }) });
        _ = Inheritance.call(colorAtActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72120: { Inheritance.clinit(GroupLayout); break :jclinit_N72120 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.titleJLabel }).?, "addPreferredGap", .{ (jclinit_N72214: { Inheritance.clinit(LayoutStyle); break :jclinit_N72214 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72273: { Inheritance.clinit(GroupLayout); break :jclinit_N72273 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 15, 15, 15 }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72464: { Inheritance.clinit(GroupLayout); break :jclinit_N72464 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.xJLabel }).?, "addComponent", .{ self.locationJLabel }).?, "addComponent", .{ self.colorAtXJTextField, (jclinit_N72517: { Inheritance.clinit(GroupLayout); break :jclinit_N72517 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72533: { Inheritance.clinit(GroupLayout); break :jclinit_N72533 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72549: { Inheritance.clinit(GroupLayout); break :jclinit_N72549 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.yJLabel }) }).?, "addPreferredGap", .{ (jclinit_N72590: { Inheritance.clinit(LayoutStyle); break :jclinit_N72590 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72649: { Inheritance.clinit(GroupLayout); break :jclinit_N72649 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.minJLabel }).?, "addComponent", .{ self.colorRangeJLabel }) }).?, "addPreferredGap", .{ (jclinit_N72703: { Inheritance.clinit(LayoutStyle); break :jclinit_N72703 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72762: { Inheritance.clinit(GroupLayout); break :jclinit_N72762 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.minRedJTextField, (jclinit_N72791: { Inheritance.clinit(GroupLayout); break :jclinit_N72791 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72807: { Inheritance.clinit(GroupLayout); break :jclinit_N72807 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72823: { Inheritance.clinit(GroupLayout); break :jclinit_N72823 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.redJLabel }) }).?, "addPreferredGap", .{ (jclinit_N72864: { Inheritance.clinit(LayoutStyle); break :jclinit_N72864 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N72923: { Inheritance.clinit(GroupLayout); break :jclinit_N72923 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.greenJLabel }).?, "addComponent", .{ self.minGreenJTextField, (jclinit_N72964: { Inheritance.clinit(GroupLayout); break :jclinit_N72964 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72980: { Inheritance.clinit(GroupLayout); break :jclinit_N72980 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72996: { Inheritance.clinit(GroupLayout); break :jclinit_N72996 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73025: { Inheritance.clinit(LayoutStyle); break :jclinit_N73025 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N73084: { Inheritance.clinit(GroupLayout); break :jclinit_N73084 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.blueJLabel }).?, "addComponent", .{ self.minBlueJTextField, (jclinit_N73125: { Inheritance.clinit(GroupLayout); break :jclinit_N73125 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73141: { Inheritance.clinit(GroupLayout); break :jclinit_N73141 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73157: { Inheritance.clinit(GroupLayout); break :jclinit_N73157 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N73186: { Inheritance.clinit(LayoutStyle); break :jclinit_N73186 LayoutStyle.ComponentPlacement; }).RELATED, 17, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.okJButton }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(colorAtActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 14, 14, 14 }).?, "addComponent", .{ self.colorAtYJTextField, (jclinit_N73353: { Inheritance.clinit(GroupLayout); break :jclinit_N73353 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73369: { Inheritance.clinit(GroupLayout); break :jclinit_N73369 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73385: { Inheritance.clinit(GroupLayout); break :jclinit_N73385 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N73412: { Inheritance.clinit(LayoutStyle); break :jclinit_N73412 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.maxJLabel }).?, "addPreferredGap", .{ (jclinit_N73452: { Inheritance.clinit(LayoutStyle); break :jclinit_N73452 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.maxRedJTextField, (jclinit_N73481: { Inheritance.clinit(GroupLayout); break :jclinit_N73481 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73497: { Inheritance.clinit(GroupLayout); break :jclinit_N73497 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73513: { Inheritance.clinit(GroupLayout); break :jclinit_N73513 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N73540: { Inheritance.clinit(LayoutStyle); break :jclinit_N73540 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.maxGreenJTextField, (jclinit_N73569: { Inheritance.clinit(GroupLayout); break :jclinit_N73569 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73585: { Inheritance.clinit(GroupLayout); break :jclinit_N73585 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73601: { Inheritance.clinit(GroupLayout); break :jclinit_N73601 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N73628: { Inheritance.clinit(LayoutStyle); break :jclinit_N73628 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.maxBlueJTextField, (jclinit_N73657: { Inheritance.clinit(GroupLayout); break :jclinit_N73657 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73673: { Inheritance.clinit(GroupLayout); break :jclinit_N73673 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73689: { Inheritance.clinit(GroupLayout); break :jclinit_N73689 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 100, 0 }) });
        _ = Inheritance.call(self.colorAtActionJButton.?, "setText", .{ String.literal("Edit") });
        _ = Inheritance.call(self.colorAtActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Color At:") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74046: { Inheritance.clinit(GroupLayout); break :jclinit_N74046 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N74125: { Inheritance.clinit(LayoutStyle); break :jclinit_N74125 LayoutStyle.ComponentPlacement; }).RELATED, 15, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.colorAtActionJButton }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74232: { Inheritance.clinit(GroupLayout); break :jclinit_N74232 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74291: { Inheritance.clinit(GroupLayout); break :jclinit_N74291 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.colorAtActionJButton }) }) });
    }
    

    pub fn okJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.update();
        _ = Inheritance.call(self.getColorAtActionJDialog().?, "setVisible", .{ false });
    }
    

    pub fn colorAtActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.getColorAtActionJDialog().?, "setVisible", .{ true });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel$1";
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
        pub const java_name = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel$2";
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
                _ = Inheritance.call(self, "colorAtActionJButtonActionPerformed", .{ evt });
            }
    };
};

