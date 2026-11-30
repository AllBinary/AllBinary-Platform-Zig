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
const CanvasExpandUtil = @import("org/allbinary/media/image/CanvasExpandUtil.zig").CanvasExpandUtil;
const CanvasTrimUtil = @import("org/allbinary/media/image/CanvasTrimUtil.zig").CanvasTrimUtil;
const ImageProcessedVisitor = @import("org/allbinary/media/image/ImageProcessedVisitor.zig").ImageProcessedVisitor;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const Graphics = JPanel.Graphics;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const CanvasImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    commonSeps: ?*CommonSeps = null,
    imageStrings: ?*ImageStrings = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    result: ?*BufferedImage = null,
    generateJButton: ?*JButton = null,
    heightReductionTextField: ?*JTextField = null,
    heightReductionTextField1: ?*JTextField = null,
    jLabel4: ?*JLabel = null,
    jLabel5: ?*JLabel = null,
    jLabel6: ?*JLabel = null,
    jLabel7: ?*JLabel = null,
    jLabel8: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    jPanel2: ?*JPanel = null,
    widthReductionTextField: ?*JTextField = null,
    widthReductionTextField1: ?*JTextField = null,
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
        this.heightReductionTextField1 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.jLabel7 = null;
        this.jLabel8 = null;
        this.jPanel1 = null;
        this.jPanel2 = null;
        this.widthReductionTextField = null;
        this.widthReductionTextField1 = null;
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
        self.jPanel1 = Inheritance.upcast(?*JPanel, Anonymous2.create(self));
        self.generateJButton = JButton.create();
        self.jLabel4 = JLabel.create();
        self.jPanel2 = JPanel.create();
        self.jLabel5 = JLabel.create();
        self.widthReductionTextField = JTextField.create();
        self.jLabel6 = JLabel.create();
        self.heightReductionTextField = JTextField.create();
        self.widthReductionTextField1 = JTextField.create();
        self.jLabel7 = JLabel.create();
        self.jLabel8 = JLabel.create();
        self.heightReductionTextField1 = JTextField.create();
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setSelected", .{ true });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setText", .{ String.literal("Write Over Original") });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        const jPanel1Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N68390: { Inheritance.clinit(GroupLayout); break :jclinit_N68390 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 0, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N68491: { Inheritance.clinit(GroupLayout); break :jclinit_N68491 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 196, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.generateJButton.?, "setText", .{ String.literal("Generate") });
        _ = Inheritance.call(self.generateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel4.?, "setText", .{ String.literal("Results:") });
        _ = Inheritance.call(self.jLabel5.?, "setText", .{ String.literal("Right:") });
        _ = Inheritance.call(self.widthReductionTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.widthReductionTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.jLabel6.?, "setText", .{ String.literal("Bottom") });
        _ = Inheritance.call(self.heightReductionTextField.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.widthReductionTextField1.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        _ = Inheritance.call(self.widthReductionTextField1.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.jLabel7.?, "setText", .{ String.literal("Top") });
        _ = Inheritance.call(self.jLabel8.?, "setText", .{ String.literal("Left:") });
        _ = Inheritance.call(self.heightReductionTextField1.?, "setText", .{ Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "ZERO").* });
        const jPanel2Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel2 });
        _ = Inheritance.call(self.jPanel2.?, "setLayout", .{ jPanel2Layout });
        _ = Inheritance.call(jPanel2Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N69386: { Inheritance.clinit(GroupLayout); break :jclinit_N69386 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(jPanel2Layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jLabel8 }).?, "addPreferredGap", .{ (jclinit_N69564: { Inheritance.clinit(LayoutStyle); break :jclinit_N69564 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.widthReductionTextField1, (jclinit_N69593: { Inheritance.clinit(GroupLayout); break :jclinit_N69593 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 41, (jclinit_N69613: { Inheritance.clinit(GroupLayout); break :jclinit_N69613 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N69640: { Inheritance.clinit(LayoutStyle); break :jclinit_N69640 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel5 }).?, "addPreferredGap", .{ (jclinit_N69680: { Inheritance.clinit(LayoutStyle); break :jclinit_N69680 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.widthReductionTextField, (jclinit_N69709: { Inheritance.clinit(GroupLayout); break :jclinit_N69709 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 41, (jclinit_N69729: { Inheritance.clinit(GroupLayout); break :jclinit_N69729 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N69756: { Inheritance.clinit(LayoutStyle); break :jclinit_N69756 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel7 }).?, "addPreferredGap", .{ (jclinit_N69796: { Inheritance.clinit(LayoutStyle); break :jclinit_N69796 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.heightReductionTextField1, (jclinit_N69825: { Inheritance.clinit(GroupLayout); break :jclinit_N69825 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 46, (jclinit_N69845: { Inheritance.clinit(GroupLayout); break :jclinit_N69845 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N69872: { Inheritance.clinit(LayoutStyle); break :jclinit_N69872 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel6 }).?, "addPreferredGap", .{ (jclinit_N69912: { Inheritance.clinit(LayoutStyle); break :jclinit_N69912 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.heightReductionTextField, (jclinit_N69941: { Inheritance.clinit(GroupLayout); break :jclinit_N69941 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 46, (jclinit_N69961: { Inheritance.clinit(GroupLayout); break :jclinit_N69961 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addContainerGap", .{ 140, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel2Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70059: { Inheritance.clinit(GroupLayout); break :jclinit_N70059 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N70087: { Inheritance.clinit(GroupLayout); break :jclinit_N70087 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "addGap", .{ 0, 16, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70209: { Inheritance.clinit(GroupLayout); break :jclinit_N70209 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70268: { Inheritance.clinit(GroupLayout); break :jclinit_N70268 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel6 }).?, "addComponent", .{ self.heightReductionTextField, (jclinit_N70309: { Inheritance.clinit(GroupLayout); break :jclinit_N70309 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70325: { Inheritance.clinit(GroupLayout); break :jclinit_N70325 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70341: { Inheritance.clinit(GroupLayout); break :jclinit_N70341 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70415: { Inheritance.clinit(GroupLayout); break :jclinit_N70415 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel8 }).?, "addComponent", .{ self.widthReductionTextField1, (jclinit_N70456: { Inheritance.clinit(GroupLayout); break :jclinit_N70456 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 22, (jclinit_N70476: { Inheritance.clinit(GroupLayout); break :jclinit_N70476 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel7 }).?, "addComponent", .{ self.heightReductionTextField1, (jclinit_N70516: { Inheritance.clinit(GroupLayout); break :jclinit_N70516 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70532: { Inheritance.clinit(GroupLayout); break :jclinit_N70532 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70548: { Inheritance.clinit(GroupLayout); break :jclinit_N70548 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ (jclinit_N70608: { Inheritance.clinit(GroupLayout); break :jclinit_N70608 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel5 }).?, "addComponent", .{ self.widthReductionTextField, (jclinit_N70649: { Inheritance.clinit(GroupLayout); break :jclinit_N70649 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 22, (jclinit_N70669: { Inheritance.clinit(GroupLayout); break :jclinit_N70669 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }) }) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70825: { Inheritance.clinit(GroupLayout); break :jclinit_N70825 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jPanel2, (jclinit_N70886: { Inheritance.clinit(GroupLayout); break :jclinit_N70886 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70902: { Inheritance.clinit(GroupLayout); break :jclinit_N70902 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addGap", .{ 78, 78, 78 }) }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71026: { Inheritance.clinit(GroupLayout); break :jclinit_N71026 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jPanel1, (jclinit_N71088: { Inheritance.clinit(GroupLayout); break :jclinit_N71088 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71104: { Inheritance.clinit(GroupLayout); break :jclinit_N71104 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71212: { Inheritance.clinit(GroupLayout); break :jclinit_N71212 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel4 }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.writeOverOriginalJCheckBox }).?, "addPreferredGap", .{ (jclinit_N71303: { Inheritance.clinit(LayoutStyle); break :jclinit_N71303 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.generateJButton }) }) }).?, "addGap", .{ 0, 0, @as(i16, std.math.maxInt(i16)) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71427: { Inheritance.clinit(GroupLayout); break :jclinit_N71427 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jPanel2, (jclinit_N71523: { Inheritance.clinit(GroupLayout); break :jclinit_N71523 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N71539: { Inheritance.clinit(GroupLayout); break :jclinit_N71539 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71555: { Inheritance.clinit(GroupLayout); break :jclinit_N71555 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N71582: { Inheritance.clinit(LayoutStyle); break :jclinit_N71582 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71641: { Inheritance.clinit(GroupLayout); break :jclinit_N71641 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.generateJButton }).?, "addComponent", .{ self.writeOverOriginalJCheckBox }) }).?, "addPreferredGap", .{ (jclinit_N71695: { Inheritance.clinit(LayoutStyle); break :jclinit_N71695 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel4 }).?, "addPreferredGap", .{ (jclinit_N71735: { Inheritance.clinit(LayoutStyle); break :jclinit_N71735 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jPanel1, (jclinit_N71764: { Inheritance.clinit(GroupLayout); break :jclinit_N71764 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71780: { Inheritance.clinit(GroupLayout); break :jclinit_N71780 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn writeOverOriginalJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn generateJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.process();
    }
    

    pub fn widthReductionTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn widthReductionTextField1ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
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
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$1";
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
                    const canvasTrimUtil: ?*CanvasTrimUtil = Inheritance.upcast(?*CanvasTrimUtil, CanvasTrimUtil.getInstance());
                    const canvasExpandUtil: ?*CanvasExpandUtil = Inheritance.upcast(?*CanvasExpandUtil, CanvasExpandUtil.getInstance());
                    const leftReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.widthReductionTextField1.?.getText() });
                    const topReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.heightReductionTextField1.?.getText() });
                    const widthReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.widthReductionTextField.?.getText() });
                    const heightReduction: i32 = Inheritance.callStatic(Integer, "valueOf", .{ self.heightReductionTextField.?.getText() });
                    if (leftReduction <= 0 or topReduction <= 0 or widthReduction <= 0 or heightReduction <= 0) {
                        _ = Inheritance.call(canvasTrimUtil.?, "process", .{ self.getImageProcessorInput(), -leftReduction, -topReduction, -widthReduction, -heightReduction, self });
                    } else {
                        _ = Inheritance.call(canvasExpandUtil.?, "process", .{ self.getImageProcessorInput(), leftReduction, topReduction, self });
                    }
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new JPanel() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$2";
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
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$3";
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
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$4";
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
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$5";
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
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.CanvasImageJPanel$6";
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
                _ = Inheritance.call(self, "widthReductionTextField1ActionPerformed", .{ evt });
            }
    };
};

