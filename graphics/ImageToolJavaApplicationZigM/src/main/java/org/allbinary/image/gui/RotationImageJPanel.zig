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
const IOException = @import("java/io/IOException.zig").IOException;
// const ImageIO = @import("javax/imageio/ImageIO.zig").ImageIO;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ImageArrayRotationUtil = @import("org/allbinary/media/image/ImageArrayRotationUtil.zig").ImageArrayRotationUtil;
const ImageProcessedVisitor = @import("org/allbinary/media/image/ImageProcessedVisitor.zig").ImageProcessedVisitor;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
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
const Short = @import("java/lang/Short.zig").Short;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RotationImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.RotationImageJPanel";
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
    writeOverOriginalJCheckBox: ?*JCheckBox = null,
    // Implements ImageProcessedVisitor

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
        self.jLabel1 = JLabel.create();
        self.generateJButton = JButton.create();
        self.totalAngleJComboBox = JComboBox.create();
        self.jLabel3 = JLabel.create();
        self.writeOverOriginalJCheckBox = JCheckBox.create();
        self.jPanel3 = JPanel.create();
        self.jLabel2 = JLabel.create();
        const jPanel1Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N67502: { Inheritance.clinit(org); break :jclinit_N67502 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 436, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N67619: { Inheritance.clinit(org); break :jclinit_N67619 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ 0, 227, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.generateJButton.?, "setText", .{ String.literal("Generate") });
        _ = Inheritance.call(self.generateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.totalAngleJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "UP").*), Inheritance.upcast(?*String, Inheritance.fieldPointer(self.commonStrings.?, "DOWN").*), Inheritance.upcast(?*String, String.literal("-90")), Inheritance.upcast(?*String, String.literal("90")) })[0..] }) });
        _ = Inheritance.call(self.totalAngleJComboBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Total Angle:") });
        _ = Inheritance.call(self.writeOverOriginalJCheckBox.?, "setText", .{ String.literal("Write Over Original") });
        const jPanel2Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel2 });
        _ = Inheritance.call(self.jPanel2.?, "setLayout", .{ jPanel2Layout });
        _ = Inheritance.call(jPanel2Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68295: { Inheritance.clinit(org); break :jclinit_N68295 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?.createSequentialGroup().?, "add", .{ 8, 8, 8 }).?, "add", .{ self.jLabel1 }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68462: { Inheritance.clinit(org); break :jclinit_N68462 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jLabel3 }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68518: { Inheritance.clinit(org); break :jclinit_N68518 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.totalAngleJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68570: { Inheritance.clinit(org); break :jclinit_N68570 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68610: { Inheritance.clinit(org); break :jclinit_N68610 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68650: { Inheritance.clinit(org); break :jclinit_N68650 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68694: { Inheritance.clinit(org); break :jclinit_N68694 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.writeOverOriginalJCheckBox }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68750: { Inheritance.clinit(org); break :jclinit_N68750 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.generateJButton }).?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68806: { Inheritance.clinit(org); break :jclinit_N68806 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel2Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68913: { Inheritance.clinit(org); break :jclinit_N68913 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel2Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69009: { Inheritance.clinit(org); break :jclinit_N69009 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.jLabel1 }).?, "add", .{ self.generateJButton }).?, "add", .{ self.totalAngleJComboBox, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69085: { Inheritance.clinit(org); break :jclinit_N69085 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69125: { Inheritance.clinit(org); break :jclinit_N69125 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69165: { Inheritance.clinit(org); break :jclinit_N69165 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.jLabel3 }).?, "add", .{ self.writeOverOriginalJCheckBox }) }) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Results:") });
        const jPanel3Layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.jPanel3 });
        _ = Inheritance.call(self.jPanel3.?, "setLayout", .{ jPanel3Layout });
        _ = Inheritance.call(jPanel3Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69445: { Inheritance.clinit(org); break :jclinit_N69445 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?.createSequentialGroup().?, "add", .{ self.jLabel2 }).?, "addContainerGap", .{ 377, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel3Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel3Layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69604: { Inheritance.clinit(org); break :jclinit_N69604 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ self.jLabel2 }) });
        const layout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69838: { Inheritance.clinit(org); break :jclinit_N69838 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69882: { Inheritance.clinit(org); break :jclinit_N69882 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69930: { Inheritance.clinit(org); break :jclinit_N69930 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69970: { Inheritance.clinit(org); break :jclinit_N69970 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70078: { Inheritance.clinit(org); break :jclinit_N70078 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70118: { Inheritance.clinit(org); break :jclinit_N70118 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }).?, "addContainerGap").addContainerGap() }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70189: { Inheritance.clinit(org); break :jclinit_N70189 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70229: { Inheritance.clinit(org); break :jclinit_N70229 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70334: { Inheritance.clinit(org); break :jclinit_N70334 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "add", .{ self.jPanel2, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70439: { Inheritance.clinit(org); break :jclinit_N70439 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70479: { Inheritance.clinit(org); break :jclinit_N70479 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70519: { Inheritance.clinit(org); break :jclinit_N70519 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70563: { Inheritance.clinit(org); break :jclinit_N70563 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "UNRELATED").* }).?, "add", .{ self.jPanel3, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70615: { Inheritance.clinit(org); break :jclinit_N70615 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70655: { Inheritance.clinit(org); break :jclinit_N70655 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70695: { Inheritance.clinit(org); break :jclinit_N70695 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70739: { Inheritance.clinit(org); break :jclinit_N70739 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ self.jPanel1, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70791: { Inheritance.clinit(org); break :jclinit_N70791 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70831: { Inheritance.clinit(org); break :jclinit_N70831 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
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
    

    // throws IOException
    pub fn visit(self: *Self, generatedBufferedImage: ?*BufferedImage, name: ?*String, index: i32) void {
        self.result = generatedBufferedImage;
        _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
        var file: ?*File = Inheritance.upcast(?*File, self.imageProcessorInput.?.getFiles()[@intCast(index)]);
        if (!self.writeOverOriginalJCheckBox.?.isSelected()) {
            var filePath: ?*String = Inheritance.upcast(?*String, file.?.getAbsolutePath());
            const extensionIndex: i32 = Inheritance.call(filePath.?, "indexOf", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* });
            filePath = Inheritance.upcast(@TypeOf(filePath), Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ filePath.?.substring2(0, extensionIndex) }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "append", .{ name }).?, "append", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* }))));
            file = Inheritance.callStatic(File, "create1", .{ filePath });
        }
        const isWritten: bool = Inheritance.callStatic(ImageIO, "write", .{ Inheritance.cast(?*RenderedImage, self.result), Inheritance.fieldPointer(self.imageStrings.?, "PNG").*, file });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("File: "), file), String.literal(" Wrote: ")), isWritten), self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").* });
    }

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.RotationImageJPanel$1";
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
                    const angleAsString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, self.totalAngleJComboBox.?.getSelectedItem()));
                    _ = Inheritance.call(ImageArrayRotationUtil.getInstance().?, "process", .{ self.getImageProcessorInput(), angleAsString, self });
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new JPanel() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.RotationImageJPanel$2";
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
        pub const java_name = "org.allbinary.image.gui.RotationImageJPanel$3";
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
        pub const java_name = "org.allbinary.image.gui.RotationImageJPanel$4";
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

