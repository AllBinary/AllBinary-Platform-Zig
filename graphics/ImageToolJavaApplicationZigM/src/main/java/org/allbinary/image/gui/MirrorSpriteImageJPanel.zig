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
const BufferedImageUtil2 = @import("org/allbinary/media/image/BufferedImageUtil2.zig").BufferedImageUtil2;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageProcessorInputCompositeInterface = @import("org/allbinary/media/image/ImageProcessorInputCompositeInterface.zig").ImageProcessorInputCompositeInterface;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
const MirrorImageUtil = @import("org/allbinary/media/image/MirrorImageUtil.zig").MirrorImageUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JLayeredPane = @import("javax/swing/JLayeredPane.zig").JLayeredPane;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
const Graphics = JPanel.Graphics;
const org_jdesktop_layout_GroupLayout = @import("org/jdesktop/layout/GroupLayout.zig").GroupLayout;
const Short = @import("java/lang/Short.zig").Short;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const MirrorSpriteImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.MirrorSpriteImageJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    imageStrings: ?*ImageStrings = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    result: ?*BufferedImage = null,
    generateJButton: ?*JButton = null,
    horizontalJCheckBox: ?*JCheckBox = null,
    imageHeightIsFrameSizeJCheckBox: ?*JCheckBox = null,
    jLabel2: ?*JLabel = null,
    jLayeredPane1: ?*JLayeredPane = null,
    jPanel1: ?*JPanel = null,
    jPanel2: ?*JPanel = null,
    jPanel3: ?*JPanel = null,
    verticleJCheckBox: ?*JCheckBox = null,
    writeOverOriginalJCheckBox: ?*JCheckBox = null,
    // Implements ImageProcessorInputCompositeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.imageStrings = Inheritance.upcast(?*ImageStrings, ImageStrings.getInstance());
        
        this.result = null;
        this.generateJButton = null;
        this.horizontalJCheckBox = null;
        this.imageHeightIsFrameSizeJCheckBox = null;
        this.jLabel2 = null;
        this.jLayeredPane1 = null;
        this.jPanel1 = null;
        this.jPanel2 = null;
        this.jPanel3 = null;
        this.verticleJCheckBox = null;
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
        _ = Inheritance.call(this.logUtil.?, "putF", .{ String.literal("Starting"), this, Inheritance.fieldPointer(this.commonStrings.?, "CONSTRUCTOR").* });
        _ = this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous1.create(self)).start();
    }
    

    pub fn initComponents(self: *Self) void {
        self.jLayeredPane1 = JLayeredPane.create();
        self.jPanel1 = Inheritance.upcast(?*JPanel, Anonymous2.create(self));
        self.jPanel2 = JPanel.create();
        self.imageHeightIsFrameSizeJCheckBox = JCheckBox.create();
        self.horizontalJCheckBox = JCheckBox.create();
        self.verticleJCheckBox = JCheckBox.create();
        self.writeOverOriginalJCheckBox = JCheckBox.create();
        self.generateJButton = JButton.create();
        self.jPanel3 = JPanel.create();
        self.jLabel2 = JLabel.create();
        const jPanel1Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68352: { Inheritance.clinit(org); break :jclinit_N68352 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 507, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68469: { Inheritance.clinit(org); break :jclinit_N68469 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 230, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.imageHeightIsFrameSizeJCheckBox.?, "setSelected", .{ true });
        _ = Inheritance.call(self.imageHeightIsFrameSizeJCheckBox.?, "setText", .{ String.literal("Image Height Is Frame Size") });
        _ = Inheritance.call(self.imageHeightIsFrameSizeJCheckBox.?, "setEnabled", .{ false });
        _ = Inheritance.call(self.imageHeightIsFrameSizeJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.horizontalJCheckBox.?, "setSelected", .{ true });
        _ = Inheritance.call(self.horizontalJCheckBox.?, "setText", .{ String.literal("Horizontal") });
        _ = Inheritance.call(self.horizontalJCheckBox.?, "setEnabled", .{ false });
        _ = Inheritance.call(self.verticleJCheckBox.?, "setText", .{ String.literal("Verticle") });
        _ = Inheritance.call(self.verticleJCheckBox.?, "setEnabled", .{ false });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setText", .{ String.literal("Write Over Original") });
        _ = Inheritance.call(self.generateJButton.?, "setText", .{ String.literal("Generate") });
        _ = Inheritance.call(self.generateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        const jPanel2Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel2 });
        _ = Inheritance.call(self.jPanel2.?, "setLayout", .{ jPanel2Layout });
        _ = Inheritance.call(jPanel2Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69243: { Inheritance.clinit(org); break :jclinit_N69243 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69375: { Inheritance.clinit(org); break :jclinit_N69375 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ self.verticleJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69447: { Inheritance.clinit(org); break :jclinit_N69447 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "UNRELATED").* }).?, "add", .{ self.horizontalJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69503: { Inheritance.clinit(org); break :jclinit_N69503 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.imageHeightIsFrameSizeJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69559: { Inheritance.clinit(org); break :jclinit_N69559 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.writeOverOriginalJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69615: { Inheritance.clinit(org); break :jclinit_N69615 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.generateJButton }) }) });
        _ = Inheritance.call(jPanel2Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69718: { Inheritance.clinit(org); break :jclinit_N69718 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.receiverOf(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69846: { Inheritance.clinit(org); break :jclinit_N69846 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.imageHeightIsFrameSizeJCheckBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69898: { Inheritance.clinit(org); break :jclinit_N69898 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69938: { Inheritance.clinit(org); break :jclinit_N69938 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ self.horizontalJCheckBox }).?, "add", .{ self.verticleJCheckBox }).?, "add", .{ self.writeOverOriginalJCheckBox }).?, "add", .{ self.generateJButton, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70042: { Inheritance.clinit(org); break :jclinit_N70042 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, 25, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70086: { Inheritance.clinit(org); break :jclinit_N70086 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Results:") });
        const jPanel3Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel3 });
        _ = Inheritance.call(self.jPanel3.?, "setLayout", .{ jPanel3Layout });
        _ = Inheritance.call(jPanel3Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70345: { Inheritance.clinit(org); break :jclinit_N70345 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?.createSequentialGroup().?, "add", .{ self.jLabel2 }).?, "addContainerGap", .{ 448, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel3Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70504: { Inheritance.clinit(org); break :jclinit_N70504 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ self.jLabel2 }) });
        const layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70738: { Inheritance.clinit(org); break :jclinit_N70738 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70782: { Inheritance.clinit(org); break :jclinit_N70782 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70870: { Inheritance.clinit(org); break :jclinit_N70870 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70910: { Inheritance.clinit(org); break :jclinit_N70910 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "addContainerGap").addContainerGap() }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70981: { Inheritance.clinit(org); break :jclinit_N70981 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71021: { Inheritance.clinit(org); break :jclinit_N71021 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "add", .{ self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71121: { Inheritance.clinit(org); break :jclinit_N71121 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71161: { Inheritance.clinit(org); break :jclinit_N71161 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71201: { Inheritance.clinit(org); break :jclinit_N71201 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71245: { Inheritance.clinit(org); break :jclinit_N71245 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71352: { Inheritance.clinit(org); break :jclinit_N71352 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "add", .{ self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71457: { Inheritance.clinit(org); break :jclinit_N71457 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, 25, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71501: { Inheritance.clinit(org); break :jclinit_N71501 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71545: { Inheritance.clinit(org); break :jclinit_N71545 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71597: { Inheritance.clinit(org); break :jclinit_N71597 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71637: { Inheritance.clinit(org); break :jclinit_N71637 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71677: { Inheritance.clinit(org); break :jclinit_N71677 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71721: { Inheritance.clinit(org); break :jclinit_N71721 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71773: { Inheritance.clinit(org); break :jclinit_N71773 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71813: { Inheritance.clinit(org); break :jclinit_N71813 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn generateJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.process();
    }
    

    pub fn imageHeightIsFrameSizeJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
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
        pub const java_name = "org.allbinary.image.gui.MirrorSpriteImageJPanel$1";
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
                        generatedBufferedImageArray = Inheritance.upcast(@TypeOf(generatedBufferedImageArray), Inheritance.call(MirrorImageUtil.getInstance().?, "getImages", .{ bufferedImageArray[@intCast(index)], self.verticleJCheckBox.?.isSelected(), self.horizontalJCheckBox.?.isSelected() }));
                        self.result = Inheritance.upcast(@TypeOf(self.result), Inheritance.call(BufferedImageUtil2.getInstance().?, "createSpriteImage", .{ generatedBufferedImageArray }));
                        _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                        var file: ?*File = Inheritance.upcast(?*File, imageProcessorInput.?.getFiles()[@intCast(index)]);
                        if (!self.writeOverOriginalJCheckBox.?.isSelected()) {
                            var filePath: ?*String = Inheritance.upcast(?*String, file.?.getAbsolutePath());
                            const extensionIndex: i32 = Inheritance.call(filePath.?, "indexOf", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* });
                            filePath = Inheritance.upcast(@TypeOf(filePath), String.plus(String.plus(filePath.?.substring2(0, extensionIndex), String.literal("_mirror")), Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").*));
                            _ = Inheritance.call(logUtil.?, "putF", .{ String.plus(String.literal("Renamed File: "), filePath), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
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
        pub const java_name = "org.allbinary.image.gui.MirrorSpriteImageJPanel$2";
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
        pub const java_name = "org.allbinary.image.gui.MirrorSpriteImageJPanel$3";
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
                _ = Inheritance.call(self, "imageHeightIsFrameSizeJCheckBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.MirrorSpriteImageJPanel$4";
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
};

