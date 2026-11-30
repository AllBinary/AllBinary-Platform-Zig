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
// const BufferedImage = @import("java/awt/image/BufferedImage.zig").BufferedImage;
// const RenderedImage = @import("java/awt/image/RenderedImage.zig").RenderedImage;
const File = @import("java/io/File.zig").File;
// const ImageIO = @import("javax/imageio/ImageIO.zig").ImageIO;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ImageJ2SERotationUtil = @import("org/allbinary/media/image/ImageJ2SERotationUtil.zig").ImageJ2SERotationUtil;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageProcessorInputCompositeInterface = @import("org/allbinary/media/image/ImageProcessorInputCompositeInterface.zig").ImageProcessorInputCompositeInterface;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const DefaultComboBoxModel = @import("javax/swing/DefaultComboBoxModel.zig").DefaultComboBoxModel;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
const Graphics = JPanel.Graphics;
const org_jdesktop_layout_GroupLayout = @import("org/jdesktop/layout/GroupLayout.zig").GroupLayout;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RotationSpriteImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.RotationSpriteImageJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    imageStrings: ?*ImageStrings = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    result: ?*BufferedImage = null,
    generateJButton: ?*JButton = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    jPanel2: ?*JPanel = null,
    jPanel3: ?*JPanel = null,
    totalAngleJComboBox: ?*JComboBox = null,
    totalFramesJComboBox: ?*JComboBox = null,
    writeOverOriginalJCheckBox: ?*JCheckBox = null,
    // Implements ImageProcessorInputCompositeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.imageStrings = Inheritance.upcast(?*ImageStrings, ImageStrings.getInstance());
        
        this.result = null;
        this.generateJButton = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jPanel1 = null;
        this.jPanel2 = null;
        this.jPanel3 = null;
        this.totalAngleJComboBox = null;
        this.totalFramesJComboBox = null;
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
        self.jPanel1 = Inheritance.upcast(?*JPanel, Anonymous2.create(self));
        self.jPanel2 = JPanel.create();
        self.totalFramesJComboBox = JComboBox.create();
        self.jLabel1 = JLabel.create();
        self.generateJButton = JButton.create();
        self.totalAngleJComboBox = JComboBox.create();
        self.jLabel3 = JLabel.create();
        self.writeOverOriginalJCheckBox = JCheckBox.create();
        self.jPanel3 = JPanel.create();
        self.jLabel2 = JLabel.create();
        const jPanel1Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68576: { Inheritance.clinit(org); break :jclinit_N68576 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 436, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68693: { Inheritance.clinit(org); break :jclinit_N68693 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 227, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.totalFramesJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "FOUR").*), Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonPhoneStrings.getInstance().?, "NINE").*), Inheritance.upcast(?*String, String.literal("18")), Inheritance.upcast(?*String, String.literal("20")), Inheritance.upcast(?*String, String.literal("36")) })[0..] }) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Total Frames:") });
        _ = Inheritance.call(self.generateJButton.?, "setText", .{ String.literal("Generate") });
        _ = Inheritance.call(self.generateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.totalAngleJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.literal("360")), Inheritance.upcast(?*String, String.literal("90")) })[0..] }) });
        _ = Inheritance.call(self.totalAngleJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Total Angle:") });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setText", .{ String.literal("Write Over Original") });
        const jPanel2Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel2 });
        _ = Inheritance.call(self.jPanel2.?, "setLayout", .{ jPanel2Layout });
        _ = Inheritance.call(jPanel2Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69487: { Inheritance.clinit(org); break :jclinit_N69487 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "add", .{ 8, 8, 8 }).?, "add", .{ self.jLabel1 }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69668: { Inheritance.clinit(org); break :jclinit_N69668 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.totalFramesJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69720: { Inheritance.clinit(org); break :jclinit_N69720 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69760: { Inheritance.clinit(org); break :jclinit_N69760 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69800: { Inheritance.clinit(org); break :jclinit_N69800 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69844: { Inheritance.clinit(org); break :jclinit_N69844 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jLabel3 }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69900: { Inheritance.clinit(org); break :jclinit_N69900 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.totalAngleJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69952: { Inheritance.clinit(org); break :jclinit_N69952 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69992: { Inheritance.clinit(org); break :jclinit_N69992 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70032: { Inheritance.clinit(org); break :jclinit_N70032 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70076: { Inheritance.clinit(org); break :jclinit_N70076 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.writeOverOriginalJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70132: { Inheritance.clinit(org); break :jclinit_N70132 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.generateJButton }).?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70188: { Inheritance.clinit(org); break :jclinit_N70188 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel2Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70295: { Inheritance.clinit(org); break :jclinit_N70295 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70398: { Inheritance.clinit(org); break :jclinit_N70398 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.jLabel1 }).?, "add", .{ self.totalFramesJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70462: { Inheritance.clinit(org); break :jclinit_N70462 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70502: { Inheritance.clinit(org); break :jclinit_N70502 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70542: { Inheritance.clinit(org); break :jclinit_N70542 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.generateJButton }).?, "add", .{ self.totalAngleJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70606: { Inheritance.clinit(org); break :jclinit_N70606 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70646: { Inheritance.clinit(org); break :jclinit_N70646 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70686: { Inheritance.clinit(org); break :jclinit_N70686 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.jLabel3 }).?, "add", .{ self.writeOverOriginalJCheckBox }) }) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Results:") });
        const jPanel3Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel3 });
        _ = Inheritance.call(self.jPanel3.?, "setLayout", .{ jPanel3Layout });
        _ = Inheritance.call(jPanel3Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70966: { Inheritance.clinit(org); break :jclinit_N70966 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?.createSequentialGroup().?, "add", .{ self.jLabel2 }).?, "addContainerGap", .{ 377, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel3Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71125: { Inheritance.clinit(org); break :jclinit_N71125 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ self.jLabel2 }) });
        const layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71359: { Inheritance.clinit(org); break :jclinit_N71359 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71403: { Inheritance.clinit(org); break :jclinit_N71403 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71451: { Inheritance.clinit(org); break :jclinit_N71451 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71491: { Inheritance.clinit(org); break :jclinit_N71491 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71599: { Inheritance.clinit(org); break :jclinit_N71599 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71639: { Inheritance.clinit(org); break :jclinit_N71639 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "addContainerGap").addContainerGap() }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71710: { Inheritance.clinit(org); break :jclinit_N71710 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71750: { Inheritance.clinit(org); break :jclinit_N71750 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71855: { Inheritance.clinit(org); break :jclinit_N71855 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "add", .{ self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71960: { Inheritance.clinit(org); break :jclinit_N71960 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72000: { Inheritance.clinit(org); break :jclinit_N72000 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72040: { Inheritance.clinit(org); break :jclinit_N72040 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72084: { Inheritance.clinit(org); break :jclinit_N72084 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "UNRELATED").* }).?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72136: { Inheritance.clinit(org); break :jclinit_N72136 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72176: { Inheritance.clinit(org); break :jclinit_N72176 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72216: { Inheritance.clinit(org); break :jclinit_N72216 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72260: { Inheritance.clinit(org); break :jclinit_N72260 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72312: { Inheritance.clinit(org); break :jclinit_N72312 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72352: { Inheritance.clinit(org); break :jclinit_N72352 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn generateJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.process();
    }
    

    pub fn totalAngleJComboBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn getImageProcessorInput(self: *Self) ?*ImageProcessorInput {
        return Inheritance.upcast(?*ImageProcessorInput, self.imageProcessorInput);
    }
    

    pub fn setImageProcessorInput(self: *Self, imageProcessorInput: ?*ImageProcessorInput) void {
        self.imageProcessorInput = imageProcessorInput;
    }

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.RotationSpriteImageJPanel$1";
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
                const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
                { // try
                    var generatedBufferedImageArray: []?*BufferedImage = &.{};
                    const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
                    const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
                    {
                        var index: i32 = 0;
                        while (index < @as(i32, @intCast(bufferedImageArray.len))) : (index += 1) {
                        const totalFrames: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.totalFramesJComboBox.?.getSelectedItem()) }));
                        const totalAngle: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.totalAngleJComboBox.?.getSelectedItem()) }));
                        generatedBufferedImageArray = Inheritance.upcast(@TypeOf(generatedBufferedImageArray), Inheritance.call(ImageJ2SERotationUtil.getInstance().?, "getRotatedImages", .{ bufferedImageArray[@intCast(index)], totalFrames, totalAngle }));
                        self.result = Inheritance.upcast(@TypeOf(self.result), Inheritance.call(ImageJ2SERotationUtil.getInstance().?, "createSpriteImage", .{ generatedBufferedImageArray }));
                        _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                        var file: ?*File = Inheritance.upcast(?*File, imageProcessorInput.?.getFiles()[@intCast(index)]);
                        if (!self.writeOverOriginalJCheckBox.?.isSelected()) {
                            var filePath: ?*String = Inheritance.upcast(?*String, file.?.getAbsolutePath());
                            const extensionIndex: i32 = Inheritance.call(filePath.?, "indexOf", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* });
                            filePath = Inheritance.upcast(@TypeOf(filePath), Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ filePath.?.substring2(0, extensionIndex) }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "append", .{ String.literal("sprite") }).?, "append", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* }))));
                            _ = Inheritance.call(logUtil.?, "putF", .{ String.plus(String.literal("New File Path: "), filePath), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
                            file = Inheritance.callStatic(File, "create1", .{ filePath });
                        }
                        const isWritten: bool = Inheritance.callStatic(ImageIO, "write", .{ Inheritance.cast(?*RenderedImage, self.result), Inheritance.fieldPointer(self.imageStrings.?, "PNG").*, file });
                        _ = Inheritance.call(logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("File: "), file), String.literal(" Wrote: ")), isWritten), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
                        }
                    }
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new JPanel() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.RotationSpriteImageJPanel$2";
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
        pub const java_name = "org.allbinary.image.gui.RotationSpriteImageJPanel$3";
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
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.RotationSpriteImageJPanel$4";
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
                _ = Inheritance.call(self, "totalAngleJComboBoxActionPerformed", .{ evt });
            }
    };
};

