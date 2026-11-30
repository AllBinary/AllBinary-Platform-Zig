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
// const Raster = @import("java/awt/image/Raster.zig").Raster;
const File = @import("java/io/File.zig").File;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileWrapperUtil = @import("org/allbinary/logic/io/file/FileWrapperUtil.zig").FileWrapperUtil;
const ImagePersistanceUtil = @import("org/allbinary/media/image/ImagePersistanceUtil.zig").ImagePersistanceUtil;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageProcessorInputCompositeInterface = @import("org/allbinary/media/image/ImageProcessorInputCompositeInterface.zig").ImageProcessorInputCompositeInterface;
const ImageUtil = @import("org/allbinary/media/image/ImageUtil.zig").ImageUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const DefaultComboBoxModel = @import("javax/swing/DefaultComboBoxModel.zig").DefaultComboBoxModel;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Float = @import("java/lang/Float.zig").Float;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ResizeImageJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    aboveJButton: ?*JButton = null,
    adjustFor16AboveJButton: ?*JButton = null,
    adjustFor16BelowJButton: ?*JButton = null,
    floatPercentJTextField: ?*JTextField = null,
    jComboBox1: ?*JComboBox = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jTextField1: ?*JTextField = null,
    jTextField2: ?*JTextField = null,
    updateJButton: ?*JButton = null,
    // Implements ImageProcessorInputCompositeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.aboveJButton = null;
        this.adjustFor16AboveJButton = null;
        this.adjustFor16BelowJButton = null;
        this.floatPercentJTextField = null;
        this.jComboBox1 = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jTextField1 = null;
        this.jTextField2 = null;
        this.updateJButton = null;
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
        const numberStringArray: []?*String = array_N66317: { const array_N66317_array = allocator.alloc(?*String, @intCast(101)) catch unreachable; @memset(array_N66317_array, null); break :array_N66317 array_N66317_array; };
        numberStringArray[@intCast(0)] = Inheritance.upcast(@TypeOf(numberStringArray[@intCast(0)]), String.valueOf(-1));
        {
            var index: i32 = 1;
            while (index < 100) : (index += 1) {
            numberStringArray[@intCast(index)] = Inheritance.upcast(@TypeOf(numberStringArray[@intCast(index)]), String.valueOf(index));
            }
        }
        _ = Inheritance.call(this.jComboBox1.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ numberStringArray }) });
        const araster: ?*Raster = Inheritance.upcast(?*Raster, Inheritance.receiverOf(this.imageProcessorInput.?.getBufferedImageArray()[@intCast(0)].?, "getAlphaRaster").getAlphaRaster());
        if (Object.isNull(araster)) {
            _ = std.debug.print("{s}\n", .{String.text(String.literal("there is no Alpha channel!!!!!!!!!"))});
        } else {
            _ = std.debug.print("{s}\n", .{String.text(String.literal("Alpha channel found !"))});
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn process(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous1.create(self)).start();
    }
    

    pub fn update(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous2.create(self)).start();
    }
    

    pub fn updateFor16Above(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous3.create(self)).start();
    }
    

    pub fn updateFor16Below(self: *Self) void {
        _ = Inheritance.upcast(?*Thread, Anonymous4.create(self)).start();
    }
    

    pub fn getImageProcessorInput(self: *Self) ?*ImageProcessorInput {
        return Inheritance.upcast(?*ImageProcessorInput, self.imageProcessorInput);
    }
    

    pub fn setImageProcessorInput(self: *Self, imageProcessorInput: ?*ImageProcessorInput) void {
        self.imageProcessorInput = imageProcessorInput;
    }
    

    pub fn initComponents(self: *Self) void {
        self.jLabel1 = JLabel.create();
        self.jComboBox1 = JComboBox.create();
        self.aboveJButton = JButton.create();
        self.jTextField1 = JTextField.create();
        self.jLabel2 = JLabel.create();
        self.jLabel3 = JLabel.create();
        self.jTextField2 = JTextField.create();
        self.updateJButton = JButton.create();
        self.floatPercentJTextField = JTextField.create();
        self.adjustFor16AboveJButton = JButton.create();
        self.adjustFor16BelowJButton = JButton.create();
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Percent:") });
        _ = Inheritance.call(self.jComboBox1.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.literal("Item 1")), Inheritance.upcast(?*String, String.literal("Item 2")), Inheritance.upcast(?*String, String.literal("Item 3")), Inheritance.upcast(?*String, String.literal("Item 4")) })[0..] }) });
        _ = Inheritance.call(self.aboveJButton.?, "setText", .{ String.literal("Process") });
        _ = Inheritance.call(self.aboveJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Width:") });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Height:") });
        _ = Inheritance.call(self.updateJButton.?, "setText", .{ String.literal("Update") });
        _ = Inheritance.call(self.updateJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.floatPercentJTextField.?, "setText", .{ String.literal("-1.000000") });
        _ = Inheritance.call(self.floatPercentJTextField.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 120, 22 }) });
        _ = Inheritance.call(self.adjustFor16AboveJButton.?, "setText", .{ String.literal("Adjust for 16 Above") });
        _ = Inheritance.call(self.adjustFor16AboveJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous7.create(self)) });
        _ = Inheritance.call(self.adjustFor16BelowJButton.?, "setText", .{ String.literal("Adjust for 16 Below") });
        _ = Inheritance.call(self.adjustFor16BelowJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N71910: { Inheritance.clinit(GroupLayout); break :jclinit_N71910 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72044: { Inheritance.clinit(GroupLayout); break :jclinit_N72044 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.jLabel3 }) }).?, "addPreferredGap", .{ (jclinit_N72110: { Inheritance.clinit(LayoutStyle); break :jclinit_N72110 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72176: { Inheritance.clinit(GroupLayout); break :jclinit_N72176 GroupLayout.Alignment; }).LEADING, false }).?, "addComponent", .{ self.jComboBox1, 0, (jclinit_N72213: { Inheritance.clinit(GroupLayout); break :jclinit_N72213 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jTextField1 }).?, "addComponent", .{ self.jTextField2 }) }).?, "addPreferredGap", .{ (jclinit_N72282: { Inheritance.clinit(LayoutStyle); break :jclinit_N72282 LayoutStyle.ComponentPlacement; }).UNRELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72348: { Inheritance.clinit(GroupLayout); break :jclinit_N72348 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.floatPercentJTextField, (jclinit_N72377: { Inheritance.clinit(GroupLayout); break :jclinit_N72377 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72393: { Inheritance.clinit(GroupLayout); break :jclinit_N72393 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72409: { Inheritance.clinit(GroupLayout); break :jclinit_N72409 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.adjustFor16AboveJButton }).?, "addComponent", .{ self.adjustFor16BelowJButton }) }).?, "addContainerGap", .{ (jclinit_N72455: { Inheritance.clinit(GroupLayout); break :jclinit_N72455 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.updateJButton }).?, "addPreferredGap", .{ (jclinit_N72558: { Inheritance.clinit(LayoutStyle); break :jclinit_N72558 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.aboveJButton }).?, "addGap", .{ 0, 250, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72673: { Inheritance.clinit(GroupLayout); break :jclinit_N72673 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N72821: { Inheritance.clinit(GroupLayout); break :jclinit_N72821 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.jComboBox1, (jclinit_N72862: { Inheritance.clinit(GroupLayout); break :jclinit_N72862 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72878: { Inheritance.clinit(GroupLayout); break :jclinit_N72878 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72894: { Inheritance.clinit(GroupLayout); break :jclinit_N72894 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.floatPercentJTextField, (jclinit_N72922: { Inheritance.clinit(GroupLayout); break :jclinit_N72922 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N72938: { Inheritance.clinit(GroupLayout); break :jclinit_N72938 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N72954: { Inheritance.clinit(GroupLayout); break :jclinit_N72954 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N72983: { Inheritance.clinit(LayoutStyle); break :jclinit_N72983 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73049: { Inheritance.clinit(GroupLayout); break :jclinit_N73049 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jTextField1, (jclinit_N73078: { Inheritance.clinit(GroupLayout); break :jclinit_N73078 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73094: { Inheritance.clinit(GroupLayout); break :jclinit_N73094 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73110: { Inheritance.clinit(GroupLayout); break :jclinit_N73110 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.adjustFor16AboveJButton }) }).?, "addPreferredGap", .{ (jclinit_N73163: { Inheritance.clinit(LayoutStyle); break :jclinit_N73163 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73229: { Inheritance.clinit(GroupLayout); break :jclinit_N73229 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel3 }).?, "addComponent", .{ self.jTextField2, (jclinit_N73270: { Inheritance.clinit(GroupLayout); break :jclinit_N73270 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N73286: { Inheritance.clinit(GroupLayout); break :jclinit_N73286 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N73302: { Inheritance.clinit(GroupLayout); break :jclinit_N73302 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.adjustFor16BelowJButton }) }).?, "addGap", .{ 18, 18, 18 }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N73390: { Inheritance.clinit(GroupLayout); break :jclinit_N73390 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.aboveJButton }).?, "addComponent", .{ self.updateJButton }) }).?, "addContainerGap", .{ 175, @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn aboveJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.process();
    }
    

    pub fn updateJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.update();
    }
    

    pub fn adjustFor16AboveJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateFor16Above();
    }
    

    pub fn adjustFor16BelowJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateFor16Below();
    }

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$1";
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
                    const imageUtil: ?*ImageUtil = Inheritance.upcast(?*ImageUtil, ImageUtil.getInstance());
                    const percent: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.jComboBox1.?.getSelectedItem()) }));
                    const percentAsFloat: ?*Float = Inheritance.upcast(?*Float, (std.fmt.parseFloat(f32, self.floatPercentJTextField.?.getText().?.bytes) catch @panic("java.lang.NumberFormatException")));
                    const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
                    const files: []?*File = imageProcessorInput.?.getFiles();
                    var generatedBufferedImageArray: []?*BufferedImage = &.{};
                    if (percentAsFloat.?.intValue() != -1) {
                        generatedBufferedImageArray = Inheritance.upcast(@TypeOf(generatedBufferedImageArray), Inheritance.call(imageUtil.?, "createBufferedImage2", .{ imageProcessorInput.?.getBufferedImageArray(), percentAsFloat, true }));
                    } else if (percent.?.intValue() != -1) {
                        generatedBufferedImageArray = Inheritance.upcast(@TypeOf(generatedBufferedImageArray), Inheritance.call(imageUtil.?, "createBufferedImageForResize", .{ imageProcessorInput.?.getBufferedImageArray(), percent, true }));
                    } else {
                        const width: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.jTextField1.?.getText()) }));
                        const height: ?*Integer = Inheritance.upcast(?*Integer, Inheritance.callStatic(Integer, "valueOf", .{ Inheritance.cast(?*String, self.jTextField2.?.getText()) }));
                        generatedBufferedImageArray = Inheritance.upcast(@TypeOf(generatedBufferedImageArray), Inheritance.call(imageUtil.?, "createBufferedImage3", .{ imageProcessorInput.?.getBufferedImageArray(), width, height, true }));
                    }
                    const araster: ?*Raster = Inheritance.upcast(?*Raster, generatedBufferedImageArray[@intCast(0)].?.getAlphaRaster());
                    if (Object.isNull(araster)) {
                        _ = std.debug.print("{s}\n", .{String.text(String.literal("No Alpha Channel In Result"))});
                    } else {
                        _ = std.debug.print("{s}\n", .{String.text(String.literal("Found Alpha Channel In Result"))});
                    }
                    const imagePersistanceUtil: ?*ImagePersistanceUtil = Inheritance.upcast(?*ImagePersistanceUtil, ImagePersistanceUtil.getInstance());
                    {
                        var index: i32 = 0;
                        while (index < @as(i32, @intCast(generatedBufferedImageArray.len))) : (index += 1) {
                        _ = Inheritance.call(imagePersistanceUtil.?, "saveWithBatik", .{ Inheritance.callStatic(FileWrapperUtil, "wrapFile", .{ files[@intCast(index)] }), generatedBufferedImageArray[@intCast(index)] });
                        }
                    }
                    _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$2";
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
                    const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
                    const size: i32 = @as(i32, @intCast(imageProcessorInput.?.getBufferedImageArray().len));
                    const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
                    var bufferedImage: ?*BufferedImage = null;
                    {
                        var index: i32 = 0;
                        while (index < size) : (index += 1) {
                        bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(0)]);
                        _ = Inheritance.call(self.jTextField1.?, "setText", .{ String.valueOf(bufferedImage.?.getWidth()) });
                        _ = Inheritance.call(self.jTextField2.?, "setText", .{ String.valueOf(bufferedImage.?.getHeight()) });
                        }
                    }
                    _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$3";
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
                    const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
                    const size: i32 = @as(i32, @intCast(imageProcessorInput.?.getBufferedImageArray().len));
                    const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
                    var bufferedImage: ?*BufferedImage = null;
                    {
                        var index: i32 = 0;
                        while (index < size) : (index += 1) {
                        bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(0)]);
                        _ = Inheritance.call(self.jTextField1.?, "setText", .{ String.valueOf(Inheritance.arithmetic(.multiply, Inheritance.divide(bufferedImage.?.getWidth(), 16), 16)) });
                        _ = Inheritance.call(self.jTextField2.?, "setText", .{ String.valueOf(Inheritance.arithmetic(.multiply, Inheritance.divide(bufferedImage.?.getHeight(), 16), 16)) });
                        }
                    }
                    _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new Thread() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$4";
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
                    const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
                    const size: i32 = @as(i32, @intCast(imageProcessorInput.?.getBufferedImageArray().len));
                    const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
                    var bufferedImage: ?*BufferedImage = null;
                    {
                        var index: i32 = 0;
                        while (index < size) : (index += 1) {
                        bufferedImage = Inheritance.upcast(@TypeOf(bufferedImage), bufferedImageArray[@intCast(0)]);
                        _ = Inheritance.call(self.jTextField1.?, "setText", .{ String.valueOf(Inheritance.arithmetic(.multiply, ((Inheritance.divide(bufferedImage.?.getWidth(), 16)) + 1), 16)) });
                        _ = Inheritance.call(self.jTextField2.?, "setText", .{ String.valueOf(Inheritance.arithmetic(.multiply, ((Inheritance.divide(bufferedImage.?.getHeight(), 16)) + 1), 16)) });
                        }
                    }
                    _ = Inheritance.receiverOf(Inheritance.receiver(self, "getParent").getParent().?, "repaint").repaint();
                }
                // catch (Exception e):
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "RUN").*, e });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$5";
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
                _ = Inheritance.call(self, "aboveJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$6";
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
                _ = Inheritance.call(self, "updateJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$7";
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
                _ = Inheritance.call(self, "adjustFor16AboveJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ResizeImageJPanel$8";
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
                _ = Inheritance.call(self, "adjustFor16BelowJButtonActionPerformed", .{ evt });
            }
    };
};

