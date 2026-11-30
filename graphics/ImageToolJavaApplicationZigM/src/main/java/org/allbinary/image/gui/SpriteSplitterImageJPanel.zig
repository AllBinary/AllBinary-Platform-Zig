// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
// const RenderedImage = @import("java/awt/image/RenderedImage.zig").RenderedImage;
const File = @import("java/io/File.zig").File;
const IOException = @import("java/io/IOException.zig").IOException;
// const ImageIO = @import("javax/imageio/ImageIO.zig").ImageIO;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ImageProcessedVisitor = @import("org/allbinary/media/image/ImageProcessedVisitor.zig").ImageProcessedVisitor;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
const SpriteSplitterUtil = @import("org/allbinary/media/image/SpriteSplitterUtil.zig").SpriteSplitterUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const DefaultComboBoxModel = @import("javax/swing/DefaultComboBoxModel.zig").DefaultComboBoxModel;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const Graphics = JPanel.Graphics;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SpriteSplitterImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    commonSeps: ?*CommonSeps = null,
    imageStrings: ?*ImageStrings = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    result: ?*BufferedImage = null,
    generateJButton: ?*JButton = null,
    heightReductionTextField: ?*JTextField = null,
    increaseHeightTextField: ?*JTextField = null,
    increaseWidthTextField: ?*JTextField = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jLabel4: ?*JLabel = null,
    jLabel5: ?*JLabel = null,
    jLabel6: ?*JLabel = null,
    jLabel7: ?*JLabel = null,
    jLabel8: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    jPanel2: ?*JPanel = null,
    spriteTypeJComboBox: ?*JComboBox = null,
    totalAnimationsJComboBox: ?*JComboBox = null,
    totalFramesJComboBox: ?*JComboBox = null,
    widthReductionTextField: ?*JTextField = null,
    writeOverOriginalJCheckBox: ?*JCheckBox = null,
    // Implements ImageProcessedVisitor

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.commonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        this.imageStrings = Inheritance.upcast(?*ImageStrings, ImageStrings.getInstance());
        
        this.result = null;
        this.generateJButton = null;
        this.heightReductionTextField = null;
        this.increaseHeightTextField = null;
        this.increaseWidthTextField = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.jLabel7 = null;
        this.jLabel8 = null;
        this.jPanel1 = null;
        this.jPanel2 = null;
        this.spriteTypeJComboBox = null;
        this.totalAnimationsJComboBox = null;
        this.totalFramesJComboBox = null;
        this.widthReductionTextField = null;
        this.writeOverOriginalJCheckBox = null;
    }
    

    pub fn create1(imageProcessorInput: ?*ImageProcessorInput) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(imageProcessorInput);
        return this;
    }

    pub fn jinit1(this: *Self, imageProcessorInput: ?*ImageProcessorInput) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{  });
        this.initFields();
        _ = this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous1.create(self)).start();
    }
    

    pub fn initComponents(self: *Self) void {
        self.writeOverOriginalJCheckBox = JCheckBox.create();
        self.widthReductionTextField = JTextField.create();
        self.jLabel5 = JLabel.create();
        self.jPanel1 = Inheritance.upcast(?*JPanel, Anonymous2.create(self));
        self.jLabel4 = JLabel.create();
        self.jLabel6 = JLabel.create();
        self.heightReductionTextField = JTextField.create();
        self.generateJButton = JButton.create();
        self.jPanel2 = JPanel.create();
        self.jLabel1 = JLabel.create();
        self.totalFramesJComboBox = JComboBox.create();
        const size: i32 = 70;
        const animationStringArray2: []?*String = array_N68097: { const array_N68097_array = allocator.alloc(?*String, @intCast(size - 1)) catch unreachable; @memset(array_N68097_array, null); break :array_N68097 array_N68097_array; };
        {
            var index: i32 = 1;
            while (index < size) : (index += 1) {
            animationStringArray2[@intCast(index - 1)] = Inheritance.upcast(@TypeOf(animationStringArray2[@intCast(index - 1)]), String.valueOf(index));
            }
        }
        _ = Inheritance.call(self.totalFramesJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ animationStringArray2 }) });
        self.jLabel2 = JLabel.create();
        self.totalAnimationsJComboBox = JComboBox.create();
        const animationStringArray: []?*String = array_N68428: { const array_N68428_array = allocator.alloc(?*String, @intCast(size - 1)) catch unreachable; @memset(array_N68428_array, null); break :array_N68428 array_N68428_array; };
        {
            var index: i32 = 1;
            while (index < size) : (index += 1) {
            animationStringArray[@intCast(index - 1)] = Inheritance.upcast(@TypeOf(animationStringArray[@intCast(index - 1)]), String.valueOf(index));
            }
        }
        _ = Inheritance.call(self.totalAnimationsJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ animationStringArray }) });
        self.jLabel3 = JLabel.create();
        self.spriteTypeJComboBox = JComboBox.create();
        _ = Inheritance.call(self.spriteTypeJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(SpriteSplitterUtil.getInstance().?, "DIRECTIONAL_ANIMATIONS").*), Inheritance.upcast(?*String, Inheritance.fieldPointer(SpriteSplitterUtil.getInstance().?, "HORIZONTAL_ANIMATIONS").*), Inheritance.upcast(?*String, Inheritance.fieldPointer(SpriteSplitterUtil.getInstance().?, "HORIZONTAL_SPRITE").*) })[0..] }) });
        self.jLabel7 = JLabel.create();
        self.increaseWidthTextField = JTextField.create();
        self.jLabel8 = JLabel.create();
        self.increaseHeightTextField = JTextField.create();
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setText", .{ String.literal("Write Over Original") });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.widthReductionTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.widthReductionTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel5.?, "setText", .{ String.literal("Less Width:") });
        _ = Inheritance.call(self.jLabel4.?, "setText", .{ String.literal("Results:") });
        const jPanel1Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N69506: { Inheritance.clinit(GroupLayout); break :jclinit_N69506 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel4 }).?, "addGap", .{ 0, 0, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N69653: { Inheritance.clinit(GroupLayout); break :jclinit_N69653 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel4 }).?, "addGap", .{ 0, 184, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(self.jLabel6.?, "setText", .{ String.literal("Less Height:") });
        _ = Inheritance.call(self.heightReductionTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.generateJButton.?, "setText", .{ String.literal("Generate") });
        _ = Inheritance.call(self.generateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Row Total:") });
        _ = Inheritance.call(self.totalFramesJComboBox.?, "setSelectedIndex", .{ 1 });
        _ = Inheritance.call(self.totalFramesJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Column Total :") });
        _ = Inheritance.call(self.totalAnimationsJComboBox.?, "setSelectedIndex", .{ 3 });
        _ = Inheritance.call(self.totalAnimationsJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous7.create(self)) });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Type:") });
        _ = Inheritance.call(self.spriteTypeJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        const jPanel2Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel2 });
        _ = Inheritance.call(self.jPanel2.?, "setLayout", .{ jPanel2Layout });
        _ = Inheritance.call(jPanel2Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70583: { Inheritance.clinit(GroupLayout); break :jclinit_N70583 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N70611: { Inheritance.clinit(GroupLayout); break :jclinit_N70611 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(jPanel2Layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N70757: { Inheritance.clinit(LayoutStyle); break :jclinit_N70757 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.totalFramesJComboBox, (jclinit_N70786: { Inheritance.clinit(GroupLayout); break :jclinit_N70786 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 48, (jclinit_N70806: { Inheritance.clinit(GroupLayout); break :jclinit_N70806 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N70833: { Inheritance.clinit(LayoutStyle); break :jclinit_N70833 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel2 }).?, "addPreferredGap", .{ (jclinit_N70873: { Inheritance.clinit(LayoutStyle); break :jclinit_N70873 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.totalAnimationsJComboBox, (jclinit_N70902: { Inheritance.clinit(GroupLayout); break :jclinit_N70902 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 39, (jclinit_N70922: { Inheritance.clinit(GroupLayout); break :jclinit_N70922 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N70949: { Inheritance.clinit(LayoutStyle); break :jclinit_N70949 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel3 }).?, "addPreferredGap", .{ (jclinit_N70989: { Inheritance.clinit(LayoutStyle); break :jclinit_N70989 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.spriteTypeJComboBox, (jclinit_N71018: { Inheritance.clinit(GroupLayout); break :jclinit_N71018 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 172, (jclinit_N71038: { Inheritance.clinit(GroupLayout); break :jclinit_N71038 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addContainerGap", .{ (jclinit_N71058: { Inheritance.clinit(GroupLayout); break :jclinit_N71058 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel2Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N71148: { Inheritance.clinit(GroupLayout); break :jclinit_N71148 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "addContainerGap", .{ (jclinit_N71201: { Inheritance.clinit(GroupLayout); break :jclinit_N71201 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N71303: { Inheritance.clinit(GroupLayout); break :jclinit_N71303 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.totalFramesJComboBox, (jclinit_N71344: { Inheritance.clinit(GroupLayout); break :jclinit_N71344 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N71360: { Inheritance.clinit(GroupLayout); break :jclinit_N71360 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71376: { Inheritance.clinit(GroupLayout); break :jclinit_N71376 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.totalAnimationsJComboBox, (jclinit_N71416: { Inheritance.clinit(GroupLayout); break :jclinit_N71416 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N71432: { Inheritance.clinit(GroupLayout); break :jclinit_N71432 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71448: { Inheritance.clinit(GroupLayout); break :jclinit_N71448 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.spriteTypeJComboBox, (jclinit_N71488: { Inheritance.clinit(GroupLayout); break :jclinit_N71488 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N71504: { Inheritance.clinit(GroupLayout); break :jclinit_N71504 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71520: { Inheritance.clinit(GroupLayout); break :jclinit_N71520 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }) });
        _ = Inheritance.call(self.jLabel7.?, "setText", .{ String.literal("More Width:") });
        _ = Inheritance.call(self.increaseWidthTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.increaseWidthTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous9.create(self)) });
        _ = Inheritance.call(self.jLabel8.?, "setText", .{ String.literal("More Height:") });
        _ = Inheritance.call(self.increaseHeightTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71943: { Inheritance.clinit(GroupLayout); break :jclinit_N71943 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jPanel2, (jclinit_N72004: { Inheritance.clinit(GroupLayout); break :jclinit_N72004 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 415, @as(i16, std.math.maxInt(i16)) }).?, "addGap", .{ 78, 78, 78 }) }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72140: { Inheritance.clinit(GroupLayout); break :jclinit_N72140 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jPanel1, (jclinit_N72169: { Inheritance.clinit(GroupLayout); break :jclinit_N72169 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72185: { Inheritance.clinit(GroupLayout); break :jclinit_N72185 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72291: { Inheritance.clinit(GroupLayout); break :jclinit_N72291 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.writeOverOriginalJCheckBox }).?, "addPreferredGap", .{ (jclinit_N72370: { Inheritance.clinit(LayoutStyle); break :jclinit_N72370 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.generateJButton }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel5 }).?, "addPreferredGap", .{ (jclinit_N72547: { Inheritance.clinit(LayoutStyle); break :jclinit_N72547 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.widthReductionTextField, (jclinit_N72576: { Inheritance.clinit(GroupLayout); break :jclinit_N72576 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 41, (jclinit_N72596: { Inheritance.clinit(GroupLayout); break :jclinit_N72596 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N72623: { Inheritance.clinit(LayoutStyle); break :jclinit_N72623 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel6 }).?, "addPreferredGap", .{ (jclinit_N72663: { Inheritance.clinit(LayoutStyle); break :jclinit_N72663 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.heightReductionTextField, (jclinit_N72692: { Inheritance.clinit(GroupLayout); break :jclinit_N72692 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 46, (jclinit_N72712: { Inheritance.clinit(GroupLayout); break :jclinit_N72712 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N72739: { Inheritance.clinit(LayoutStyle); break :jclinit_N72739 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel7 }).?, "addPreferredGap", .{ (jclinit_N72779: { Inheritance.clinit(LayoutStyle); break :jclinit_N72779 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.increaseWidthTextField, (jclinit_N72808: { Inheritance.clinit(GroupLayout); break :jclinit_N72808 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 41, (jclinit_N72828: { Inheritance.clinit(GroupLayout); break :jclinit_N72828 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N72855: { Inheritance.clinit(LayoutStyle); break :jclinit_N72855 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel8 }).?, "addPreferredGap", .{ (jclinit_N72895: { Inheritance.clinit(LayoutStyle); break :jclinit_N72895 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.increaseHeightTextField, (jclinit_N72924: { Inheritance.clinit(GroupLayout); break :jclinit_N72924 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 46, (jclinit_N72944: { Inheritance.clinit(GroupLayout); break :jclinit_N72944 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addGap", .{ 0, 0, @as(i16, std.math.maxInt(i16)) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73055: { Inheritance.clinit(GroupLayout); break :jclinit_N73055 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jPanel2, (jclinit_N73151: { Inheritance.clinit(GroupLayout); break :jclinit_N73151 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73167: { Inheritance.clinit(GroupLayout); break :jclinit_N73167 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73183: { Inheritance.clinit(GroupLayout); break :jclinit_N73183 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N73210: { Inheritance.clinit(LayoutStyle); break :jclinit_N73210 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73269: { Inheritance.clinit(GroupLayout); break :jclinit_N73269 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73342: { Inheritance.clinit(GroupLayout); break :jclinit_N73342 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel7 }).?, "addComponent", .{ self.increaseWidthTextField, (jclinit_N73383: { Inheritance.clinit(GroupLayout); break :jclinit_N73383 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 22, (jclinit_N73403: { Inheritance.clinit(GroupLayout); break :jclinit_N73403 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel8 }).?, "addComponent", .{ self.increaseHeightTextField, (jclinit_N73443: { Inheritance.clinit(GroupLayout); break :jclinit_N73443 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73459: { Inheritance.clinit(GroupLayout); break :jclinit_N73459 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73475: { Inheritance.clinit(GroupLayout); break :jclinit_N73475 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73549: { Inheritance.clinit(GroupLayout); break :jclinit_N73549 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel5 }).?, "addComponent", .{ self.widthReductionTextField, (jclinit_N73590: { Inheritance.clinit(GroupLayout); break :jclinit_N73590 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 22, (jclinit_N73610: { Inheritance.clinit(GroupLayout); break :jclinit_N73610 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel6 }).?, "addComponent", .{ self.heightReductionTextField, (jclinit_N73650: { Inheritance.clinit(GroupLayout); break :jclinit_N73650 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73666: { Inheritance.clinit(GroupLayout); break :jclinit_N73666 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73682: { Inheritance.clinit(GroupLayout); break :jclinit_N73682 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addPreferredGap", .{ (jclinit_N73713: { Inheritance.clinit(LayoutStyle); break :jclinit_N73713 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73772: { Inheritance.clinit(GroupLayout); break :jclinit_N73772 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.writeOverOriginalJCheckBox }).?, "addComponent", .{ self.generateJButton }) }).?, "addPreferredGap", .{ (jclinit_N73826: { Inheritance.clinit(LayoutStyle); break :jclinit_N73826 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jPanel1, (jclinit_N73855: { Inheritance.clinit(GroupLayout); break :jclinit_N73855 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73871: { Inheritance.clinit(GroupLayout); break :jclinit_N73871 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn writeOverOriginalJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn generateJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.process();
    }
    

    pub fn spriteTypeJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const spriteSplitterUtil: ?*SpriteSplitterUtil = Inheritance.upcast(?*SpriteSplitterUtil, SpriteSplitterUtil.getInstance());
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ Inheritance.fieldPointer(spriteSplitterUtil.?, "ANIMATIONS_LABELS").*[@intCast(self.spriteTypeJComboBox.?.getSelectedIndex())] });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ Inheritance.fieldPointer(spriteSplitterUtil.?, "ANIMATIONS_LABELS").*[@intCast(self.spriteTypeJComboBox.?.getSelectedIndex() + 1)] });
    }
    

    pub fn totalAnimationsJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn totalFramesJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn widthReductionTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn increaseWidthTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn getImageProcessorInput(self: *Self) ?*ImageProcessorInput {
        return Inheritance.upcast(?*ImageProcessorInput, self.imageProcessorInput);
    }
    

    pub fn setImageProcessorInput(self: *Self, imageProcessorInput: ?*ImageProcessorInput) void {
        self.imageProcessorInput = imageProcessorInput;
    }
    

    // throws IOException
    pub fn visit(self: *Self, generatedBufferedImage: ?*BufferedImage, name: ?*String, index: i32) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "VISIT").*, self, Inheritance.fieldPointer(self.commonStrings.?, "VISIT").* });
        self.result = generatedBufferedImage;
        _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
        var file: ?*File = Inheritance.upcast(?*File, self.imageProcessorInput.?.getFiles()[@intCast(index)]);
        if (!self.writeOverOriginalJCheckBox.?.isSelected()) {
            var filePath: ?*String = Inheritance.upcast(?*String, file.?.getAbsolutePath());
            const extensionIndex: i32 = Inheritance.call(filePath.?, "indexOf", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* });
            filePath = Inheritance.upcast(@TypeOf(filePath), Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ filePath.?.substring2(0, extensionIndex) }).?, "append", .{ Inheritance.fieldPointer(self.commonSeps.?, "UNDERSCORE").* }).?, "append", .{ name }).?, "append", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* }))));
            file = Inheritance.callStatic(File, "create1", .{ filePath });
        }
        const isWritten: bool = Inheritance.callStatic(ImageIO, "write", .{ Inheritance.cast(?*RenderedImage, self.result), Inheritance.fieldPointer(self.imageStrings.?, "PNG").*, file });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("File: ") }).?, "append", .{ Inheritance.call(StringUtil.getInstance().?, "toString", .{ file }) }).?, "append", .{ String.literal(" Wrote: ") }).?, "appendboolean", .{ isWritten }))), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
    }

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$1";
        base: Thread = undefined,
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
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
                { // try
                    const spriteSplitterUtil: ?*SpriteSplitterUtil = Inheritance.upcast(?*SpriteSplitterUtil, SpriteSplitterUtil.getInstance());
                    const spriteType: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, self.spriteTypeJComboBox.?.getSelectedItem()));
                    const totalFrames: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.totalFramesJComboBox.?.getSelectedItem()) }));
                    const totalAnimations: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.totalAnimationsJComboBox.?.getSelectedItem()) }));
                    const widthReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.widthReductionTextField.?.getText() });
                    const heightReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.heightReductionTextField.?.getText() });
                    const increaseWidth: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.increaseWidthTextField.?.getText() });
                    const increaseHeight: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.increaseHeightTextField.?.getText() });
                    _ = Inheritance.call(spriteSplitterUtil.?, "process", .{ self.getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, self });
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new JPanel() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$2";
        base: JPanel = undefined,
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
            

            pub fn paint(jself: *Self1, graphics: ?*Graphics) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                if (!Object.isNull(self.result)) {
                    _ = Inheritance.call(graphics.?, "drawImage", .{ self.result, 0, 0, Inheritance.call(self.result.?, "getWidth", .{ null }), Inheritance.call(self.result.?, "getHeight", .{ null }), null });
                }
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$3";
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
                _ = Inheritance.call(self, "writeOverOriginalJCheckBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$4";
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
                _ = Inheritance.call(self, "widthReductionTextFieldActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$5";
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
                _ = Inheritance.call(self, "generateJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$6";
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
                _ = Inheritance.call(self, "totalFramesJComboBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$7";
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
                _ = Inheritance.call(self, "totalAnimationsJComboBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$8";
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
                _ = Inheritance.call(self, "spriteTypeJComboBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.SpriteSplitterImageJPanel$9";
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
                _ = Inheritance.call(self, "increaseWidthTextFieldActionPerformed", .{ evt });
            }
    };
};

