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
const File = @import("java/io/File.zig").File;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileWrapperUtil = @import("org/allbinary/logic/io/file/FileWrapperUtil.zig").FileWrapperUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ImagePersistanceUtil = @import("org/allbinary/media/image/ImagePersistanceUtil.zig").ImagePersistanceUtil;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageProcessorInputCompositeInterface = @import("org/allbinary/media/image/ImageProcessorInputCompositeInterface.zig").ImageProcessorInputCompositeInterface;
const ImageStrings = @import("org/allbinary/media/image/ImageStrings.zig").ImageStrings;
const ImageUnifierCell = @import("org/allbinary/media/image/ImageUnifierCell.zig").ImageUnifierCell;
const ImageUnifierProperties = @import("org/allbinary/media/image/ImageUnifierProperties.zig").ImageUnifierProperties;
const ImageUnifierUtil = @import("org/allbinary/media/image/ImageUnifierUtil.zig").ImageUnifierUtil;
const ImageUtil = @import("org/allbinary/media/image/ImageUtil.zig").ImageUtil;
const ImagesRatioUtil = @import("org/allbinary/media/image/ImagesRatioUtil.zig").ImagesRatioUtil;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const KeyAdapter = @import("java/awt/event/KeyAdapter.zig").KeyAdapter;
const KeyEvent = @import("java/awt/event/KeyEvent.zig").KeyEvent;
// const PropertyChangeEvent = @import("java/beans/PropertyChangeEvent.zig").PropertyChangeEvent;
// const PropertyChangeListener = @import("java/beans/PropertyChangeListener.zig").PropertyChangeListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JList = @import("javax/swing/JList.zig").JList;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const DefaultListModel = JPanel.DefaultListModel;
const ImageIcon = JPanel.ImageIcon;
const Icon = JPanel.Icon;
const ImageIconUnique = @import("org/allbinary/image/gui/ImageIconUnique.zig").ImageIconUnique;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageUnifierJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    imageStrings: ?*ImageStrings = null,
    imagesRatioUtil: ?*ImagesRatioUtil = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    icon: []?*ImageIconUnique = &.{},
    imageUnifierProperties: ?*ImageUnifierProperties = null,
    result: ?*BufferedImage = null,
    isImageFillIn: bool = false,
    avgRatioJTextField: ?*JTextField = null,
    cellHeightJTextField: ?*JTextField = null,
    cellRatioJTextField: ?*JTextField = null,
    cellWidthJTextField: ?*JTextField = null,
    columnsJTextField: ?*JTextField = null,
    downJButton: ?*JButton = null,
    fudgeItJButton: ?*JButton = null,
    imageJList: ?*JList = null,
    jButton1: ?*JButton = null,
    jButton2: ?*JButton = null,
    jButtonOrder: ?*JButton = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jLabel4: ?*JLabel = null,
    jLabel5: ?*JLabel = null,
    jLabel6: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    jScrollPane1: ?*JScrollPane = null,
    jScrollPane2: ?*JScrollPane = null,
    rowsJTextField: ?*JTextField = null,
    upJButton: ?*JButton = null,
    // Implements ImageProcessorInputCompositeInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.imageStrings = Inheritance.upcast(?*ImageStrings, ImageStrings.getInstance());
        this.imagesRatioUtil = Inheritance.upcast(?*ImagesRatioUtil, ImagesRatioUtil.getInstance());
        this.imageProcessorInput = null;
        this.icon = &.{};
        this.imageUnifierProperties = null;
        this.result = null;
        this.isImageFillIn = true;
        this.avgRatioJTextField = null;
        this.cellHeightJTextField = null;
        this.cellRatioJTextField = null;
        this.cellWidthJTextField = null;
        this.columnsJTextField = null;
        this.downJButton = null;
        this.fudgeItJButton = null;
        this.imageJList = null;
        this.jButton1 = null;
        this.jButton2 = null;
        this.jButtonOrder = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jLabel4 = null;
        this.jLabel5 = null;
        this.jLabel6 = null;
        this.jPanel1 = null;
        this.jScrollPane1 = null;
        this.jScrollPane2 = null;
        this.rowsJTextField = null;
        this.upJButton = null;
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = this.initComponents();
        _ = Inheritance.call(this, "setImageProcessorInput", .{ imageProcessorInput });
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self) void {
        { // try
            const imageProcessorInput: ?*ImageProcessorInput = Inheritance.upcast(?*ImageProcessorInput, self.getImageProcessorInput());
            const bufferedImageArray: []?*BufferedImage = imageProcessorInput.?.getBufferedImageArray();
            self.icon = Inheritance.upcast(@TypeOf(self.icon), array_N67050: { const array_N67050_array = allocator.alloc(?*ImageIconUnique, @intCast(@as(i32, @intCast(bufferedImageArray.len)))) catch unreachable; @memset(array_N67050_array, null); break :array_N67050 array_N67050_array; });
            const defaultListModel: ?*DefaultListModel = DefaultListModel.create();
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(bufferedImageArray.len))) : (index += 1) {
                const width: f64 = bufferedImageArray[@intCast(index)].?.getWidth();
                const height: f64 = bufferedImageArray[@intCast(index)].?.getHeight();
                const newWidth: i32 = 52;
                const oldRatio: f64 = width / height;
                const newHeight: i32 = @as(i32, @intFromFloat((@divTrunc(Inheritance.number(f64, @as(f64, @floatFromInt(newWidth))), oldRatio))));
                const iconBufferedImage: ?*BufferedImage = Inheritance.upcast(?*BufferedImage, Inheritance.call(ImageUtil.getInstance().?, "createBufferedImage", .{ bufferedImageArray[@intCast(index)], newWidth, newHeight, true }));
                self.icon[@intCast(index)] = Inheritance.upcast(@TypeOf(self.icon[@intCast(index)]), Inheritance.callStatic(ImageIconUnique, "create2", .{ iconBufferedImage, index }));
                _ = Inheritance.call(defaultListModel.?, "addElement", .{ self.icon[@intCast(index)] });
                }
            }
            _ = Inheritance.call(self.imageJList.?, "setModel", .{ defaultListModel });
            _ = self.updateOnPropertiesChange();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "INIT").*, e });
    }
    

    pub fn updateImage(self: *Self) void {
        { // try
            const bufferedImageArray: []?*BufferedImage = Inheritance.receiverOf(self.getImageProcessorInput().?, "getBufferedImageArray").getBufferedImageArray();
            const tempBufferedImageArray: []?*BufferedImage = array_N67956: { const array_N67956_array = allocator.alloc(?*BufferedImage, @intCast(@as(i32, @intCast(bufferedImageArray.len)))) catch unreachable; @memset(array_N67956_array, null); break :array_N67956 array_N67956_array; };
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(bufferedImageArray.len))) : (index += 1) {
                const indexedImageIcon: ?*ImageIconUnique = Inheritance.upcast(?*ImageIconUnique, Inheritance.cast(?*ImageIconUnique, Inheritance.call(self.imageJList.?.getModel().?, "getElementAt", .{ index })));
                const bufferedImage: ?*BufferedImage = Inheritance.upcast(?*BufferedImage, Inheritance.call(ImageUtil.getInstance().?, "createBufferedImage", .{ bufferedImageArray[@intCast(Inheritance.receiver(indexedImageIcon.?, "getId").getId())], Inheritance.receiverOf(self.imageUnifierProperties.?.getImageUnifierCell().?, "getWidth").getWidth(), Inheritance.receiverOf(self.imageUnifierProperties.?.getImageUnifierCell().?, "getHeight").getHeight(), false }));
                tempBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(tempBufferedImageArray[@intCast(index)]), bufferedImage);
                }
            }
            const totalImages: i32 = Inheritance.arithmetic(.multiply, self.imageUnifierProperties.?.getRows(), self.imageUnifierProperties.?.getColumns());
            const averageRatio: f64 = Inheritance.call(self.imagesRatioUtil.?, "getAverage", .{ tempBufferedImageArray, totalImages });
            var averageRatioString: ?*String = Inheritance.upcast(?*String, String.valueOf(Inheritance.callStatic(Double, "create1", .{ averageRatio })));
            if (averageRatioString.?.length() > 4) {
                averageRatioString = Inheritance.upcast(@TypeOf(averageRatioString), averageRatioString.?.substring2(0, 4));
            }
            _ = Inheritance.call(self.avgRatioJTextField.?, "setText", .{ averageRatioString });
            _ = Inheritance.call(self.fudgeItJButton.?, "setEnabled", .{ false });
            if (!Inheritance.call(self.imagesRatioUtil.?, "isEqual", .{ tempBufferedImageArray, totalImages })) {
                if (self.isImageFillIn) {
                    _ = Inheritance.call(self.fudgeItJButton.?, "setEnabled", .{ true });
                }
            }
            _ = Inheritance.call(self, "updateImage", .{ tempBufferedImageArray });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("updateImage"), e });
    }
    

    pub fn updateImageWithFudgedImages(self: *Self) void {
        { // try
            const bufferedImageArray: []?*BufferedImage = Inheritance.receiverOf(self.getImageProcessorInput().?, "getBufferedImageArray").getBufferedImageArray();
            const tempBufferedImageArray: []?*BufferedImage = array_N69034: { const array_N69034_array = allocator.alloc(?*BufferedImage, @intCast(@as(i32, @intCast(bufferedImageArray.len)))) catch unreachable; @memset(array_N69034_array, null); break :array_N69034 array_N69034_array; };
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(bufferedImageArray.len))) : (index += 1) {
                const indexedImageIcon: ?*ImageIconUnique = Inheritance.upcast(?*ImageIconUnique, Inheritance.cast(?*ImageIconUnique, Inheritance.call(self.imageJList.?.getModel().?, "getElementAt", .{ index })));
                const bufferedImage: ?*BufferedImage = Inheritance.upcast(?*BufferedImage, Inheritance.call(ImageUtil.getInstance().?, "createBufferedImage", .{ bufferedImageArray[@intCast(Inheritance.receiver(indexedImageIcon.?, "getId").getId())], Inheritance.receiverOf(self.imageUnifierProperties.?.getImageUnifierCell().?, "getWidth").getWidth(), Inheritance.receiverOf(self.imageUnifierProperties.?.getImageUnifierCell().?, "getHeight").getHeight(), false }));
                tempBufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(tempBufferedImageArray[@intCast(index)]), bufferedImage);
                }
            }
            const totalImages: i32 = Inheritance.arithmetic(.multiply, self.imageUnifierProperties.?.getRows(), self.imageUnifierProperties.?.getColumns());
            const averageRatio: f64 = Inheritance.call(self.imagesRatioUtil.?, "getAverage", .{ tempBufferedImageArray, totalImages });
            const fudgedBufferedImageArray: []?*BufferedImage = Inheritance.call(self.imagesRatioUtil.?, "fudge", .{ tempBufferedImageArray, totalImages, averageRatio });
            _ = Inheritance.call(self, "updateImage", .{ fudgedBufferedImageArray });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("updateImageWithFudgedImages"), e });
    }
    

    pub fn updateImage1(self: *Self, tempBufferedImageArray: []?*BufferedImage) void {
        self.result = Inheritance.upcast(@TypeOf(self.result), Inheritance.call(ImageUnifierUtil.getInstance().?, "getImage", .{ tempBufferedImageArray, self.imageUnifierProperties }));
        const image: ?*Icon = Inheritance.upcast(?*Icon, Inheritance.callStatic(ImageIcon, "create1", .{ self.result }));
        const label: ?*JLabel = Inheritance.callStatic(JLabel, "create1", .{ image });
        _ = Inheritance.call(self.jScrollPane2.?.getViewport().?, "add", .{ label });
        _ = Inheritance.receiver(self, "updateUI").updateUI();
    }
    

    pub fn updateOnPropertiesChange(self: *Self) void {
        if (Inheritance.receiverOf(self.rowsJTextField.?.getText().?, "length").length() > 0 and Inheritance.receiverOf(self.columnsJTextField.?.getText().?, "length").length() > 0 and Inheritance.receiverOf(self.cellWidthJTextField.?.getText().?, "length").length() > 0 and Inheritance.receiverOf(self.cellHeightJTextField.?.getText().?, "length").length() > 0) {
            self.imageUnifierProperties = ImageUnifierProperties.create();
            _ = Inheritance.call(self.imageUnifierProperties.?, "setRows", .{ Inheritance.callStatic(Integer, "create1", .{ self.rowsJTextField.?.getText() }) });
            _ = Inheritance.call(self.imageUnifierProperties.?, "setColumns", .{ Inheritance.callStatic(Integer, "create1", .{ self.columnsJTextField.?.getText() }) });
            const imageUnifierCell: ?*ImageUnifierCell = Inheritance.callStatic(ImageUnifierCell, "create2", .{ Inheritance.callStatic(Integer, "create1", .{ self.cellWidthJTextField.?.getText() }), Inheritance.callStatic(Integer, "create1", .{ self.cellHeightJTextField.?.getText() }) });
            _ = Inheritance.call(self.imageUnifierProperties.?, "setImageUnifierCell", .{ imageUnifierCell });
            const cellRatio: f64 = (Inheritance.number(f64, imageUnifierCell.?.getWidth()) / Inheritance.number(f64, imageUnifierCell.?.getHeight()));
            var cellRatioString: ?*String = Inheritance.upcast(?*String, String.valueOf(Inheritance.callStatic(Double, "create1", .{ cellRatio })));
            if (cellRatioString.?.length() > 4) {
                cellRatioString = Inheritance.upcast(@TypeOf(cellRatioString), cellRatioString.?.substring2(0, 4));
            }
            _ = Inheritance.call(self.cellRatioJTextField.?, "setText", .{ cellRatioString });
            _ = self.updateImage();
        }
    }
    

    pub fn initComponents(self: *Self) void {
        const commonPhoneStrings: ?*CommonPhoneStrings = Inheritance.upcast(?*CommonPhoneStrings, CommonPhoneStrings.getInstance());
        self.jScrollPane1 = JScrollPane.create();
        self.imageJList = JList.create();
        self.jScrollPane2 = JScrollPane.create();
        self.jPanel1 = JPanel.create();
        self.jButton1 = JButton.create();
        self.upJButton = JButton.create();
        self.downJButton = JButton.create();
        self.fudgeItJButton = JButton.create();
        self.jLabel2 = JLabel.create();
        self.columnsJTextField = JTextField.create();
        self.jLabel1 = JLabel.create();
        self.rowsJTextField = JTextField.create();
        self.jLabel3 = JLabel.create();
        self.cellWidthJTextField = JTextField.create();
        self.jLabel4 = JLabel.create();
        self.cellHeightJTextField = JTextField.create();
        self.jLabel5 = JLabel.create();
        self.cellRatioJTextField = JTextField.create();
        self.jLabel6 = JLabel.create();
        self.avgRatioJTextField = JTextField.create();
        self.jButton2 = JButton.create();
        self.jButtonOrder = JButton.create();
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 500, 375 }) });
        _ = Inheritance.call(self, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 0, 0 }) });
        _ = Inheritance.call(self.imageJList.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 50, 0 }) });
        _ = Inheritance.call(self.jScrollPane1.?, "setViewportView", .{ self.imageJList });
        _ = Inheritance.call(self.jButton1.?, "setText", .{ String.literal("Save") });
        _ = Inheritance.call(self.jButton1.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.upJButton.?, "setText", .{ String.literal("Up") });
        _ = Inheritance.call(self.upJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.downJButton.?, "setText", .{ String.literal("Down") });
        _ = Inheritance.call(self.downJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.fudgeItJButton.?, "setText", .{ String.literal("Fudge It!") });
        _ = Inheritance.call(self.fudgeItJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Columns:") });
        _ = Inheritance.call(self.columnsJTextField.?, "setText", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "TWO").* });
        _ = Inheritance.call(self.columnsJTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.columnsJTextField.?, "addPropertyChangeListener", .{ Inheritance.upcast(?*PropertyChangeListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.columnsJTextField.?, "addKeyListener", .{ Inheritance.upcast(?*KeyAdapter, Anonymous7.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Rows:") });
        _ = Inheritance.call(self.rowsJTextField.?, "setText", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "TWO").* });
        _ = Inheritance.call(self.rowsJTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Cell Width:") });
        _ = Inheritance.call(self.cellWidthJTextField.?, "setText", .{ String.literal("200") });
        _ = Inheritance.call(self.cellWidthJTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous9.create(self)) });
        _ = Inheritance.call(self.jLabel4.?, "setText", .{ String.literal("Cell Height:") });
        _ = Inheritance.call(self.cellHeightJTextField.?, "setText", .{ String.literal("150") });
        _ = Inheritance.call(self.cellHeightJTextField.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous10.create(self)) });
        _ = Inheritance.call(self.jLabel5.?, "setText", .{ String.literal("Cell Ratio:") });
        _ = Inheritance.call(self.cellRatioJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.jLabel6.?, "setText", .{ String.literal("Avg Image Ratio:") });
        _ = Inheritance.call(self.avgRatioJTextField.?, "setEditable", .{ false });
        _ = Inheritance.call(self.jButton2.?, "setText", .{ Inheritance.fieldPointer(self.commonStrings.?, "UPDATE").* });
        _ = Inheritance.call(self.jButton2.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous11.create(self)) });
        _ = Inheritance.call(self.jButtonOrder.?, "setText", .{ String.literal("Order") });
        _ = Inheritance.call(self.jButtonOrder.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous12.create(self)) });
        const jPanel1Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N73878: { Inheritance.clinit(GroupLayout); break :jclinit_N73878 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N73906: { Inheritance.clinit(GroupLayout); break :jclinit_N73906 GroupLayout.Alignment; }).TRAILING, Inheritance.receiverOf(Inheritance.call(Inheritance.receiverOf(jPanel1Layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N74085: { Inheritance.clinit(GroupLayout); break :jclinit_N74085 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.jButton1, (jclinit_N74114: { Inheritance.clinit(GroupLayout); break :jclinit_N74114 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.upJButton, (jclinit_N74201: { Inheritance.clinit(GroupLayout); break :jclinit_N74201 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 71, (jclinit_N74221: { Inheritance.clinit(GroupLayout); break :jclinit_N74221 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N74248: { Inheritance.clinit(LayoutStyle); break :jclinit_N74248 LayoutStyle.ComponentPlacement; }).RELATED, 10, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.downJButton, (jclinit_N74297: { Inheritance.clinit(GroupLayout); break :jclinit_N74297 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 70, (jclinit_N74317: { Inheritance.clinit(GroupLayout); break :jclinit_N74317 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addComponent", .{ self.fudgeItJButton, (jclinit_N74354: { Inheritance.clinit(GroupLayout); break :jclinit_N74354 GroupLayout.Alignment; }).LEADING, (jclinit_N74371: { Inheritance.clinit(GroupLayout); break :jclinit_N74371 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ (jclinit_N74418: { Inheritance.clinit(GroupLayout); break :jclinit_N74418 GroupLayout.Alignment; }).LEADING, Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel3 }).?, "addPreferredGap", .{ (jclinit_N74486: { Inheritance.clinit(LayoutStyle); break :jclinit_N74486 LayoutStyle.ComponentPlacement; }).RELATED, 99, (jclinit_N74507: { Inheritance.clinit(GroupLayout); break :jclinit_N74507 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ (jclinit_N74536: { Inheritance.clinit(GroupLayout); break :jclinit_N74536 GroupLayout.Alignment; }).LEADING, Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel4 }).?, "addPreferredGap", .{ (jclinit_N74604: { Inheritance.clinit(LayoutStyle); break :jclinit_N74604 LayoutStyle.ComponentPlacement; }).RELATED, 96, (jclinit_N74625: { Inheritance.clinit(GroupLayout); break :jclinit_N74625 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addComponent", .{ self.avgRatioJTextField, (jclinit_N74662: { Inheritance.clinit(GroupLayout); break :jclinit_N74662 GroupLayout.Alignment; }).LEADING, (jclinit_N74679: { Inheritance.clinit(GroupLayout); break :jclinit_N74679 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jLabel6, (jclinit_N74734: { Inheritance.clinit(GroupLayout); break :jclinit_N74734 GroupLayout.Alignment; }).LEADING, (jclinit_N74751: { Inheritance.clinit(GroupLayout); break :jclinit_N74751 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.cellRatioJTextField, (jclinit_N74806: { Inheritance.clinit(GroupLayout); break :jclinit_N74806 GroupLayout.Alignment; }).LEADING, (jclinit_N74823: { Inheritance.clinit(GroupLayout); break :jclinit_N74823 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jLabel5, (jclinit_N74878: { Inheritance.clinit(GroupLayout); break :jclinit_N74878 GroupLayout.Alignment; }).LEADING, (jclinit_N74895: { Inheritance.clinit(GroupLayout); break :jclinit_N74895 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.cellHeightJTextField, (jclinit_N74950: { Inheritance.clinit(GroupLayout); break :jclinit_N74950 GroupLayout.Alignment; }).LEADING, (jclinit_N74967: { Inheritance.clinit(GroupLayout); break :jclinit_N74967 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.cellWidthJTextField, (jclinit_N75022: { Inheritance.clinit(GroupLayout); break :jclinit_N75022 GroupLayout.Alignment; }).LEADING, (jclinit_N75039: { Inheritance.clinit(GroupLayout); break :jclinit_N75039 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jButton2, (jclinit_N75094: { Inheritance.clinit(GroupLayout); break :jclinit_N75094 GroupLayout.Alignment; }).LEADING, (jclinit_N75111: { Inheritance.clinit(GroupLayout); break :jclinit_N75111 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ (jclinit_N75158: { Inheritance.clinit(GroupLayout); break :jclinit_N75158 GroupLayout.Alignment; }).LEADING, Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N75252: { Inheritance.clinit(GroupLayout); break :jclinit_N75252 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.jLabel1 }) }).?, "addPreferredGap", .{ (jclinit_N75306: { Inheritance.clinit(LayoutStyle); break :jclinit_N75306 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N75365: { Inheritance.clinit(GroupLayout); break :jclinit_N75365 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.rowsJTextField, (jclinit_N75394: { Inheritance.clinit(GroupLayout); break :jclinit_N75394 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 103, @as(i16, std.math.maxInt(i16)) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.columnsJTextField, (jclinit_N75474: { Inheritance.clinit(GroupLayout); break :jclinit_N75474 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 102, @as(i16, std.math.maxInt(i16)) }).?, "addGap", .{ 1, 1, 1 }) }) }) }).?, "addComponent", .{ self.jButtonOrder, (jclinit_N75544: { Inheritance.clinit(GroupLayout); break :jclinit_N75544 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 151, @as(i16, std.math.maxInt(i16)) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N75641: { Inheritance.clinit(GroupLayout); break :jclinit_N75641 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(jPanel1Layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jButton1 }).?, "addPreferredGap", .{ (jclinit_N75917: { Inheritance.clinit(LayoutStyle); break :jclinit_N75917 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N75976: { Inheritance.clinit(GroupLayout); break :jclinit_N75976 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.upJButton }).?, "addComponent", .{ self.downJButton }) }).?, "addPreferredGap", .{ (jclinit_N76030: { Inheritance.clinit(LayoutStyle); break :jclinit_N76030 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jButtonOrder }).?, "addPreferredGap", .{ (jclinit_N76070: { Inheritance.clinit(LayoutStyle); break :jclinit_N76070 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.fudgeItJButton }).?, "addPreferredGap", .{ (jclinit_N76110: { Inheritance.clinit(LayoutStyle); break :jclinit_N76110 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N76169: { Inheritance.clinit(GroupLayout); break :jclinit_N76169 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.columnsJTextField, (jclinit_N76210: { Inheritance.clinit(GroupLayout); break :jclinit_N76210 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76226: { Inheritance.clinit(GroupLayout); break :jclinit_N76226 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76242: { Inheritance.clinit(GroupLayout); break :jclinit_N76242 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N76271: { Inheritance.clinit(LayoutStyle); break :jclinit_N76271 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N76330: { Inheritance.clinit(GroupLayout); break :jclinit_N76330 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.rowsJTextField, (jclinit_N76371: { Inheritance.clinit(GroupLayout); break :jclinit_N76371 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76387: { Inheritance.clinit(GroupLayout); break :jclinit_N76387 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76403: { Inheritance.clinit(GroupLayout); break :jclinit_N76403 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addPreferredGap", .{ (jclinit_N76432: { Inheritance.clinit(LayoutStyle); break :jclinit_N76432 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel3 }).?, "addPreferredGap", .{ (jclinit_N76472: { Inheritance.clinit(LayoutStyle); break :jclinit_N76472 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.cellWidthJTextField, (jclinit_N76501: { Inheritance.clinit(GroupLayout); break :jclinit_N76501 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76517: { Inheritance.clinit(GroupLayout); break :jclinit_N76517 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76533: { Inheritance.clinit(GroupLayout); break :jclinit_N76533 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N76560: { Inheritance.clinit(LayoutStyle); break :jclinit_N76560 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel4 }).?, "addPreferredGap", .{ (jclinit_N76600: { Inheritance.clinit(LayoutStyle); break :jclinit_N76600 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.cellHeightJTextField, (jclinit_N76629: { Inheritance.clinit(GroupLayout); break :jclinit_N76629 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76645: { Inheritance.clinit(GroupLayout); break :jclinit_N76645 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76661: { Inheritance.clinit(GroupLayout); break :jclinit_N76661 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N76688: { Inheritance.clinit(LayoutStyle); break :jclinit_N76688 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jButton2 }).?, "addPreferredGap", .{ (jclinit_N76728: { Inheritance.clinit(LayoutStyle); break :jclinit_N76728 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel5 }).?, "addPreferredGap", .{ (jclinit_N76768: { Inheritance.clinit(LayoutStyle); break :jclinit_N76768 LayoutStyle.ComponentPlacement; }).RELATED, (jclinit_N76785: { Inheritance.clinit(GroupLayout); break :jclinit_N76785 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.cellRatioJTextField, (jclinit_N76829: { Inheritance.clinit(GroupLayout); break :jclinit_N76829 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76845: { Inheritance.clinit(GroupLayout); break :jclinit_N76845 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76861: { Inheritance.clinit(GroupLayout); break :jclinit_N76861 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGap", .{ 7, 7, 7 }).?, "addComponent", .{ self.jLabel6 }).?, "addPreferredGap", .{ (jclinit_N76916: { Inheritance.clinit(LayoutStyle); break :jclinit_N76916 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.avgRatioJTextField, (jclinit_N76945: { Inheritance.clinit(GroupLayout); break :jclinit_N76945 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N76961: { Inheritance.clinit(GroupLayout); break :jclinit_N76961 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N76977: { Inheritance.clinit(GroupLayout); break :jclinit_N76977 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGap", .{ 66, 66, 66 }) }) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N77138: { Inheritance.clinit(GroupLayout); break :jclinit_N77138 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jScrollPane1, (jclinit_N77220: { Inheritance.clinit(GroupLayout); break :jclinit_N77220 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 84, (jclinit_N77240: { Inheritance.clinit(GroupLayout); break :jclinit_N77240 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N77267: { Inheritance.clinit(LayoutStyle); break :jclinit_N77267 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jPanel1, (jclinit_N77296: { Inheritance.clinit(GroupLayout); break :jclinit_N77296 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N77312: { Inheritance.clinit(GroupLayout); break :jclinit_N77312 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N77328: { Inheritance.clinit(GroupLayout); break :jclinit_N77328 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N77355: { Inheritance.clinit(LayoutStyle); break :jclinit_N77355 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jScrollPane2, (jclinit_N77384: { Inheritance.clinit(GroupLayout); break :jclinit_N77384 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 527, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N77478: { Inheritance.clinit(GroupLayout); break :jclinit_N77478 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N77506: { Inheritance.clinit(GroupLayout); break :jclinit_N77506 GroupLayout.Alignment; }).TRAILING, Inheritance.receiverOf(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N77600: { Inheritance.clinit(GroupLayout); break :jclinit_N77600 GroupLayout.Alignment; }).TRAILING }).?, "addComponent", .{ self.jPanel1, (jclinit_N77636: { Inheritance.clinit(GroupLayout); break :jclinit_N77636 GroupLayout.Alignment; }).LEADING, 0, 445, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jScrollPane2, (jclinit_N77696: { Inheritance.clinit(GroupLayout); break :jclinit_N77696 GroupLayout.Alignment; }).LEADING, (jclinit_N77713: { Inheritance.clinit(GroupLayout); break :jclinit_N77713 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 445, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jScrollPane1, (jclinit_N77768: { Inheritance.clinit(GroupLayout); break :jclinit_N77768 GroupLayout.Alignment; }).LEADING, (jclinit_N77785: { Inheritance.clinit(GroupLayout); break :jclinit_N77785 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 445, @as(i16, std.math.maxInt(i16)) }) }).?, "addContainerGap").addContainerGap() }) });
    }
    

    pub fn jButton2ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateOnPropertiesChange();
    }
    

    pub fn columnsJTextFieldKeyPressed(self: *Self, evt: ?*KeyEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn columnsJTextFieldKeyTyped(self: *Self, evt: ?*KeyEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn columnsJTextFieldPropertyChange(self: *Self, evt: ?*PropertyChangeEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn fudgeItJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateImageWithFudgedImages();
    }
    

    pub fn cellHeightJTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateOnPropertiesChange();
    }
    

    pub fn cellWidthJTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateOnPropertiesChange();
    }
    

    pub fn columnsJTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateOnPropertiesChange();
    }
    

    pub fn rowsJTextFieldActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = self.updateOnPropertiesChange();
    }
    

    pub fn jButton1ActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const fileArray: []?*File = self.imageProcessorInput.?.getFiles();
            const file: ?*File = Inheritance.upcast(?*File, fileArray[@intCast(0)]);
            var filePath: ?*String = Inheritance.upcast(?*String, file.?.getAbsolutePath());
            const extensionIndex: i32 = Inheritance.call(filePath.?, "indexOf", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* });
            filePath = Inheritance.upcast(@TypeOf(filePath), Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ filePath.?.substring2(0, extensionIndex) }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "UNDERSCORE").* }).?, "appendint", .{ Inheritance.number(i32, self.imageUnifierProperties.?.getColumns()) }).?, "append", .{ String.literal("_By_") }).?, "appendint", .{ Inheritance.number(i32, self.imageUnifierProperties.?.getRows()) }).?, "append", .{ String.literal("_Unified") }).?, "append", .{ Inheritance.fieldPointer(self.imageStrings.?, "PNG_EXTENSION").* }))));
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("New File Path: "), filePath), self, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            const outputFile: ?*File = Inheritance.callStatic(File, "create1", .{ filePath });
            _ = Inheritance.call(ImagePersistanceUtil.getInstance().?, "saveWithBatik", .{ Inheritance.callStatic(FileWrapperUtil, "wrapFile", .{ outputFile }), self.result });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("jButton1ActionPerformed"), e });
    }
    

    pub fn downJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const index: i32 = self.imageJList.?.getSelectedIndex();
        const defaultListModel: ?*DefaultListModel = Inheritance.upcast(?*DefaultListModel, Inheritance.cast(?*DefaultListModel, self.imageJList.?.getModel()));
        if (index >= 0 and index + 1 < defaultListModel.?.size()) {
            const indexedImageIcon: ?*ImageIconUnique = Inheritance.upcast(?*ImageIconUnique, Inheritance.cast(?*ImageIconUnique, Inheritance.call(defaultListModel.?, "remove", .{ index })));
            _ = Inheritance.call(defaultListModel.?, "insertElementAt", .{ indexedImageIcon, index + 1 });
            _ = Inheritance.call(self.imageJList.?, "setSelectedIndex", .{ index + 1 });
            _ = self.updateImage();
        }
    }
    

    pub fn upJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const index: i32 = self.imageJList.?.getSelectedIndex();
        if (index > 0) {
            const defaultListModel: ?*DefaultListModel = Inheritance.upcast(?*DefaultListModel, Inheritance.cast(?*DefaultListModel, self.imageJList.?.getModel()));
            const indexedImageIcon: ?*ImageIconUnique = Inheritance.upcast(?*ImageIconUnique, Inheritance.cast(?*ImageIconUnique, Inheritance.call(defaultListModel.?, "remove", .{ index })));
            _ = Inheritance.call(defaultListModel.?, "insertElementAt", .{ indexedImageIcon, index - 1 });
            _ = Inheritance.call(self.imageJList.?, "setSelectedIndex", .{ index - 1 });
            _ = self.updateImage();
        }
    }
    

    pub fn jButtonOrderActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        const defaultListModel: ?*DefaultListModel = Inheritance.upcast(?*DefaultListModel, Inheritance.cast(?*DefaultListModel, self.imageJList.?.getModel()));
        const size: i32 = defaultListModel.?.size();
        const last: i32 = size - 1;
        {
            var index: i32 = last;
            while (index >= 0) : (index -= 1) {
            const indexedImageIcon: ?*ImageIconUnique = Inheritance.upcast(?*ImageIconUnique, Inheritance.cast(?*ImageIconUnique, Inheritance.call(defaultListModel.?, "remove", .{ last })));
            _ = Inheritance.call(defaultListModel.?, "insertElementAt", .{ indexedImageIcon, last - index });
            }
        }
        if (size > 0) {
            _ = Inheritance.call(self.imageJList.?, "setSelectedIndex", .{ 0 });
            _ = self.updateImage();
        }
    }
    

    pub fn getImageProcessorInput(self: *Self) ?*ImageProcessorInput {
        return Inheritance.upcast(?*ImageProcessorInput, self.imageProcessorInput);
    }
    

    pub fn setImageProcessorInput(self: *Self, imageProcessorInput: ?*ImageProcessorInput) void {
        self.imageProcessorInput = imageProcessorInput;
        _ = self.init();
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$1";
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
                _ = Inheritance.call(self, "jButton1ActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$2";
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
                _ = Inheritance.call(self, "upJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$3";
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
                _ = Inheritance.call(self, "downJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$4";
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
                _ = Inheritance.call(self, "fudgeItJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$5";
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
                _ = Inheritance.call(self, "columnsJTextFieldActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new PropertyChangeListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$6";
        base: PropertyChangeListener = undefined,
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
            

            pub fn propertyChange(jself: *Self1, evt: ?*PropertyChangeEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "columnsJTextFieldPropertyChange", .{ evt });
            }
    };

    // Java anonymous class body: new KeyAdapter() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$7";
        base: KeyAdapter = undefined,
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
            

            pub fn keyPressed(jself: *Self1, evt: ?*KeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "columnsJTextFieldKeyPressed", .{ evt });
            }
            

            pub fn keyTyped(jself: *Self1, evt: ?*KeyEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "columnsJTextFieldKeyTyped", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$8";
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
                _ = Inheritance.call(self, "rowsJTextFieldActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$9";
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
                _ = Inheritance.call(self, "cellWidthJTextFieldActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous10 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$10";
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
                _ = Inheritance.call(self, "cellHeightJTextFieldActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous11 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$11";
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
                _ = Inheritance.call(self, "jButton2ActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous12 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageUnifierJPanel$12";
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
                _ = Inheritance.call(self, "jButtonOrderActionPerformed", .{ evt });
            }
    };
};

