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
// package org.allbinary.image.gui

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ImageAnalysisResults = @import("org/allbinary/media/image/analysis/ImageAnalysisResults.zig").ImageAnalysisResults;
const ImageColorRangeResults = @import("org/allbinary/media/image/analysis/ImageColorRangeResults.zig").ImageColorRangeResults;
const ImageColorResults = @import("org/allbinary/media/image/analysis/ImageColorResults.zig").ImageColorResults;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
// const DefaultComboBoxModel = @import("javax/swing/DefaultComboBoxModel.zig").DefaultComboBoxModel;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const Long = @import("java/lang/Long.zig").Long;
const Short = @import("java/lang/Short.zig").Short;
const Float = @import("java/lang/Float.zig").Float;

pub const ImageAnalysisResultsJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.ImageAnalysisResultsJPanel";
    base: JPanel = undefined,
    avgBlueJTextField: ?*JTextField = null,
    avgGreenJTextField: ?*JTextField = null,
    avgRedJTextField: ?*JTextField = null,
    jComboBox1: ?*JComboBox = null,
    jLabel1: ?*JLabel = null,
    jLabel10: ?*JLabel = null,
    jLabel11: ?*JLabel = null,
    jLabel12: ?*JLabel = null,
    jLabel13: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jLabel4: ?*JLabel = null,
    jLabel5: ?*JLabel = null,
    jLabel6: ?*JLabel = null,
    jLabel7: ?*JLabel = null,
    jLabel8: ?*JLabel = null,
    jLabel9: ?*JLabel = null,
    matchingPixelsJTextField: ?*JTextField = null,
    maxBlueJTextField: ?*JTextField = null,
    maxGreenJTextField: ?*JTextField = null,
    maxRedJTextField: ?*JTextField = null,
    minBlueJTextField: ?*JTextField = null,
    minGreenJTextField: ?*JTextField = null,
    minRedJTextField: ?*JTextField = null,
    percentMatchingJTextField: ?*JTextField = null,
    totalPixelsJTextField: ?*JTextField = null,

    fn initFields(this: *Self) void {
        this.avgBlueJTextField = null;
        this.avgGreenJTextField = null;
        this.avgRedJTextField = null;
        this.jComboBox1 = null;
        this.jLabel1 = null;
        this.jLabel10 = null;
        this.jLabel11 = null;
        this.jLabel12 = null;
        this.jLabel13 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.jLabel7 = null;
        this.jLabel8 = null;
        this.jLabel9 = null;
        this.matchingPixelsJTextField = null;
        this.maxBlueJTextField = null;
        this.maxGreenJTextField = null;
        this.maxRedJTextField = null;
        this.minBlueJTextField = null;
        this.minGreenJTextField = null;
        this.minRedJTextField = null;
        this.percentMatchingJTextField = null;
        this.totalPixelsJTextField = null;
    }
    

    pub fn create1(imageAnalysisResultsArray: []?*ImageAnalysisResults) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(imageAnalysisResultsArray);
        return this;
    }

    pub fn jinit1(this: *Self, imageAnalysisResultsArray: []?*ImageAnalysisResults) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = this.initComponents();
        const imageAnalysisResults: ?*ImageAnalysisResults = Inheritance.upcast(?*ImageAnalysisResults, imageAnalysisResultsArray[@intCast(0)]);
        _ = Inheritance.call(this, "updateImageColorRangeResults", .{ imageAnalysisResults });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.jLabel1 = JLabel.create();
        self.jLabel2 = JLabel.create();
        self.jLabel3 = JLabel.create();
        self.percentMatchingJTextField = JTextField.create();
        self.totalPixelsJTextField = JTextField.create();
        self.matchingPixelsJTextField = JTextField.create();
        self.jComboBox1 = JComboBox.create();
        self.jLabel4 = JLabel.create();
        self.jLabel5 = JLabel.create();
        self.jLabel6 = JLabel.create();
        self.jLabel7 = JLabel.create();
        self.avgRedJTextField = JTextField.create();
        self.avgGreenJTextField = JTextField.create();
        self.avgBlueJTextField = JTextField.create();
        self.minGreenJTextField = JTextField.create();
        self.jLabel8 = JLabel.create();
        self.jLabel9 = JLabel.create();
        self.jLabel10 = JLabel.create();
        self.minRedJTextField = JTextField.create();
        self.minBlueJTextField = JTextField.create();
        self.jLabel11 = JLabel.create();
        self.jLabel12 = JLabel.create();
        self.jLabel13 = JLabel.create();
        self.maxRedJTextField = JTextField.create();
        self.maxGreenJTextField = JTextField.create();
        self.maxBlueJTextField = JTextField.create();
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Matching Pixels:") });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Total Pixels:") });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Percent Matching:") });
        _ = Inheritance.call(self.percentMatchingJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.totalPixelsJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.matchingPixelsJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.jComboBox1.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ONE").*) })[0..] }) });
        _ = Inheritance.call(self.jComboBox1.?, "setEnabled", .{ false });
        _ = Inheritance.call(self.jLabel4.?, "setText", .{ String.literal("Image:") });
        _ = Inheritance.call(self.jLabel5.?, "setText", .{ String.literal("Average Red:") });
        _ = Inheritance.call(self.jLabel6.?, "setText", .{ String.literal("Average Green:") });
        _ = Inheritance.call(self.jLabel7.?, "setText", .{ String.literal("Average Blue:") });
        _ = Inheritance.call(self.avgRedJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.avgGreenJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.avgBlueJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.minGreenJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.jLabel8.?, "setText", .{ String.literal("Min Red:") });
        _ = Inheritance.call(self.jLabel9.?, "setText", .{ String.literal("Min Green:") });
        _ = Inheritance.call(self.jLabel10.?, "setText", .{ String.literal("Min Blue:") });
        _ = Inheritance.call(self.minRedJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.minBlueJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.jLabel11.?, "setText", .{ String.literal("Max Red:") });
        _ = Inheritance.call(self.jLabel12.?, "setText", .{ String.literal("Max Green:") });
        _ = Inheritance.call(self.jLabel13.?, "setText", .{ String.literal("Max Blue:") });
        _ = Inheritance.call(self.maxRedJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.maxGreenJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.maxBlueJTextField.?, "setEditable", .{ false });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67845: { Inheritance.clinit(GroupLayout); break :jclinit_N67845 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68021: { Inheritance.clinit(GroupLayout); break :jclinit_N68021 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.jLabel5 }).?, "addComponent", .{ self.jLabel6 }).?, "addComponent", .{ self.jLabel7 }).?, "addComponent", .{ self.jLabel4 }) }).?, "addPreferredGap", .{ (jclinit_N68135: { Inheritance.clinit(LayoutStyle); break :jclinit_N68135 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68229: { Inheritance.clinit(GroupLayout); break :jclinit_N68229 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jComboBox1, (jclinit_N68258: { Inheritance.clinit(GroupLayout); break :jclinit_N68258 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 81, (jclinit_N68278: { Inheritance.clinit(GroupLayout); break :jclinit_N68278 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.avgBlueJTextField, (jclinit_N68306: { Inheritance.clinit(GroupLayout); break :jclinit_N68306 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.avgGreenJTextField, (jclinit_N68354: { Inheritance.clinit(GroupLayout); break :jclinit_N68354 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.avgRedJTextField, (jclinit_N68402: { Inheritance.clinit(GroupLayout); break :jclinit_N68402 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.totalPixelsJTextField, (jclinit_N68450: { Inheritance.clinit(GroupLayout); break :jclinit_N68450 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.percentMatchingJTextField, (jclinit_N68498: { Inheritance.clinit(GroupLayout); break :jclinit_N68498 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.matchingPixelsJTextField, (jclinit_N68546: { Inheritance.clinit(GroupLayout); break :jclinit_N68546 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 81, @as(i16, std.math.maxInt(i16)) }) }).?, "addPreferredGap", .{ (jclinit_N68595: { Inheritance.clinit(LayoutStyle); break :jclinit_N68595 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68682: { Inheritance.clinit(GroupLayout); break :jclinit_N68682 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel12 }).?, "addComponent", .{ self.jLabel13 }).?, "addComponent", .{ self.jLabel8 }).?, "addComponent", .{ self.jLabel9 }).?, "addComponent", .{ self.jLabel10 }).?, "addComponent", .{ self.jLabel11 }) }).?, "addPreferredGap", .{ (jclinit_N68784: { Inheritance.clinit(LayoutStyle); break :jclinit_N68784 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68871: { Inheritance.clinit(GroupLayout); break :jclinit_N68871 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.minRedJTextField, (jclinit_N68900: { Inheritance.clinit(GroupLayout); break :jclinit_N68900 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N68920: { Inheritance.clinit(GroupLayout); break :jclinit_N68920 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.maxGreenJTextField, (jclinit_N68948: { Inheritance.clinit(GroupLayout); break :jclinit_N68948 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N68968: { Inheritance.clinit(GroupLayout); break :jclinit_N68968 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.minGreenJTextField, (jclinit_N68996: { Inheritance.clinit(GroupLayout); break :jclinit_N68996 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N69016: { Inheritance.clinit(GroupLayout); break :jclinit_N69016 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.minBlueJTextField, (jclinit_N69044: { Inheritance.clinit(GroupLayout); break :jclinit_N69044 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N69064: { Inheritance.clinit(GroupLayout); break :jclinit_N69064 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.maxRedJTextField, (jclinit_N69092: { Inheritance.clinit(GroupLayout); break :jclinit_N69092 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N69112: { Inheritance.clinit(GroupLayout); break :jclinit_N69112 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.maxBlueJTextField, (jclinit_N69140: { Inheritance.clinit(GroupLayout); break :jclinit_N69140 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 82, (jclinit_N69160: { Inheritance.clinit(GroupLayout); break :jclinit_N69160 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addContainerGap", .{ 18, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69260: { Inheritance.clinit(GroupLayout); break :jclinit_N69260 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69428: { Inheritance.clinit(GroupLayout); break :jclinit_N69428 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel4 }).?, "addComponent", .{ self.jComboBox1, (jclinit_N69469: { Inheritance.clinit(GroupLayout); break :jclinit_N69469 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N69485: { Inheritance.clinit(GroupLayout); break :jclinit_N69485 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N69501: { Inheritance.clinit(GroupLayout); break :jclinit_N69501 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N69530: { Inheritance.clinit(LayoutStyle); break :jclinit_N69530 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69603: { Inheritance.clinit(GroupLayout); break :jclinit_N69603 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.matchingPixelsJTextField, (jclinit_N69644: { Inheritance.clinit(GroupLayout); break :jclinit_N69644 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N69660: { Inheritance.clinit(GroupLayout); break :jclinit_N69660 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N69676: { Inheritance.clinit(GroupLayout); break :jclinit_N69676 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel8 }).?, "addComponent", .{ self.minRedJTextField, (jclinit_N69716: { Inheritance.clinit(GroupLayout); break :jclinit_N69716 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N69732: { Inheritance.clinit(GroupLayout); break :jclinit_N69732 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N69748: { Inheritance.clinit(GroupLayout); break :jclinit_N69748 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N69777: { Inheritance.clinit(LayoutStyle); break :jclinit_N69777 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69850: { Inheritance.clinit(GroupLayout); break :jclinit_N69850 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.totalPixelsJTextField, (jclinit_N69891: { Inheritance.clinit(GroupLayout); break :jclinit_N69891 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N69907: { Inheritance.clinit(GroupLayout); break :jclinit_N69907 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N69923: { Inheritance.clinit(GroupLayout); break :jclinit_N69923 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel9 }).?, "addComponent", .{ self.minGreenJTextField, (jclinit_N69963: { Inheritance.clinit(GroupLayout); break :jclinit_N69963 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N69979: { Inheritance.clinit(GroupLayout); break :jclinit_N69979 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N69995: { Inheritance.clinit(GroupLayout); break :jclinit_N69995 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N70024: { Inheritance.clinit(LayoutStyle); break :jclinit_N70024 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70097: { Inheritance.clinit(GroupLayout); break :jclinit_N70097 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.percentMatchingJTextField, (jclinit_N70138: { Inheritance.clinit(GroupLayout); break :jclinit_N70138 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70154: { Inheritance.clinit(GroupLayout); break :jclinit_N70154 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70170: { Inheritance.clinit(GroupLayout); break :jclinit_N70170 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel10 }).?, "addComponent", .{ self.minBlueJTextField, (jclinit_N70210: { Inheritance.clinit(GroupLayout); break :jclinit_N70210 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70226: { Inheritance.clinit(GroupLayout); break :jclinit_N70226 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70242: { Inheritance.clinit(GroupLayout); break :jclinit_N70242 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N70271: { Inheritance.clinit(LayoutStyle); break :jclinit_N70271 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70344: { Inheritance.clinit(GroupLayout); break :jclinit_N70344 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel5 }).?, "addComponent", .{ self.avgRedJTextField, (jclinit_N70385: { Inheritance.clinit(GroupLayout); break :jclinit_N70385 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70401: { Inheritance.clinit(GroupLayout); break :jclinit_N70401 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70417: { Inheritance.clinit(GroupLayout); break :jclinit_N70417 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel11 }).?, "addComponent", .{ self.maxRedJTextField, (jclinit_N70457: { Inheritance.clinit(GroupLayout); break :jclinit_N70457 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70473: { Inheritance.clinit(GroupLayout); break :jclinit_N70473 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70489: { Inheritance.clinit(GroupLayout); break :jclinit_N70489 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N70518: { Inheritance.clinit(LayoutStyle); break :jclinit_N70518 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70591: { Inheritance.clinit(GroupLayout); break :jclinit_N70591 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel6 }).?, "addComponent", .{ self.avgGreenJTextField, (jclinit_N70632: { Inheritance.clinit(GroupLayout); break :jclinit_N70632 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70648: { Inheritance.clinit(GroupLayout); break :jclinit_N70648 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70664: { Inheritance.clinit(GroupLayout); break :jclinit_N70664 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.maxGreenJTextField, (jclinit_N70692: { Inheritance.clinit(GroupLayout); break :jclinit_N70692 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70708: { Inheritance.clinit(GroupLayout); break :jclinit_N70708 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70724: { Inheritance.clinit(GroupLayout); break :jclinit_N70724 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel12 }) }).?, "addPreferredGap", .{ (jclinit_N70765: { Inheritance.clinit(LayoutStyle); break :jclinit_N70765 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70838: { Inheritance.clinit(GroupLayout); break :jclinit_N70838 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel7 }).?, "addComponent", .{ self.avgBlueJTextField, (jclinit_N70879: { Inheritance.clinit(GroupLayout); break :jclinit_N70879 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70895: { Inheritance.clinit(GroupLayout); break :jclinit_N70895 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70911: { Inheritance.clinit(GroupLayout); break :jclinit_N70911 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel13 }).?, "addComponent", .{ self.maxBlueJTextField, (jclinit_N70951: { Inheritance.clinit(GroupLayout); break :jclinit_N70951 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70967: { Inheritance.clinit(GroupLayout); break :jclinit_N70967 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70983: { Inheritance.clinit(GroupLayout); break :jclinit_N70983 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }) });
    }
    

    pub fn updateImageColorRangeResults(self: *Self, imageAnalysisResults: ?*ImageAnalysisResults) void {
        const imageColorRangeResults: ?*ImageColorRangeResults = Inheritance.upcast(?*ImageColorRangeResults, imageAnalysisResults.?.getImageColorRangeResults());
        _ = Inheritance.call(self.matchingPixelsJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ imageColorRangeResults.?.getMatchingPixelsChecked() })) });
        _ = Inheritance.call(self.totalPixelsJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ imageColorRangeResults.?.getTotalPixelsChecked() })) });
        _ = Inheritance.call(self.percentMatchingJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Float, "create1", .{ imageColorRangeResults.?.getPercent() })) });
        const imageColorResults: ?*ImageColorResults = Inheritance.upcast(?*ImageColorResults, imageAnalysisResults.?.getImageColorResults());
        _ = Inheritance.call(self.avgRedJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Float, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorAverage().?, "getAvgRed").getAvgRed() })) });
        _ = Inheritance.call(self.avgGreenJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Float, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorAverage().?, "getAvgGreen").getAvgGreen() })) });
        _ = Inheritance.call(self.avgBlueJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Float, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorAverage().?, "getAvgBlue").getAvgBlue() })) });
        _ = Inheritance.call(self.minRedJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMinRed").getMinRed() })) });
        _ = Inheritance.call(self.minGreenJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMinGreen").getMinGreen() })) });
        _ = Inheritance.call(self.minBlueJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMinBlue").getMinBlue() })) });
        _ = Inheritance.call(self.maxRedJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMaxRed").getMaxRed() })) });
        _ = Inheritance.call(self.maxGreenJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMaxGreen").getMaxGreen() })) });
        _ = Inheritance.call(self.maxBlueJTextField.?, "setText", .{ String.valueOf(Inheritance.callStatic(Long, "create1", .{ Inheritance.receiverOf(imageColorResults.?.getColorRange().?, "getMaxBlue").getMaxBlue() })) });
    }
};

