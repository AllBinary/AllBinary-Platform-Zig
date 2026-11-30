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
const Arrays = @import("java/util/Arrays.zig").Arrays;
const Comparator = @import("java/util/Comparator.zig").Comparator;
// const ImageIO = @import("javax/imageio/ImageIO.zig").ImageIO;
const FileJDialog = @import("org/allbinary/gui/dialog/FileJDialog.zig").FileJDialog;
const FileJDialogListenerInterface = @import("org/allbinary/gui/dialog/FileJDialogListenerInterface.zig").FileJDialogListenerInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ImageProcessorInput = @import("org/allbinary/media/image/ImageProcessorInput.zig").ImageProcessorInput;
const ImageProcessorInputCompositeInterface = @import("org/allbinary/media/image/ImageProcessorInputCompositeInterface.zig").ImageProcessorInputCompositeInterface;
const ColorRange = @import("org/allbinary/media/image/analysis/ColorRange.zig").ColorRange;
const ColorRangeInterface = @import("org/allbinary/media/image/analysis/ColorRangeInterface.zig").ColorRangeInterface;
const ImageAnalysis = @import("org/allbinary/media/image/analysis/ImageAnalysis.zig").ImageAnalysis;
const ImageAnalysisResults = @import("org/allbinary/media/image/analysis/ImageAnalysisResults.zig").ImageAnalysisResults;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JFrame = @import("javax/swing/JFrame.zig").JFrame;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JMenu = @import("javax/swing/JMenu.zig").JMenu;
// const JMenuBar = @import("javax/swing/JMenuBar.zig").JMenuBar;
// const JMenuItem = @import("javax/swing/JMenuItem.zig").JMenuItem;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const WindowConstants = @import("javax/swing/WindowConstants.zig").WindowConstants;
const org_jdesktop_layout_GroupLayout = @import("org/jdesktop/layout/GroupLayout.zig").GroupLayout;
const CanvasImageJPanel = @import("org/allbinary/image/gui/CanvasImageJPanel.zig").CanvasImageJPanel;
const CreateIconImagesJPanel = @import("org/allbinary/image/gui/CreateIconImagesJPanel.zig").CreateIconImagesJPanel;
const ImageAnalysisResultsJPanel = @import("org/allbinary/image/gui/ImageAnalysisResultsJPanel.zig").ImageAnalysisResultsJPanel;
const ImageUnifierJPanel = @import("org/allbinary/image/gui/ImageUnifierJPanel.zig").ImageUnifierJPanel;
const MirrorImageJPanel = @import("org/allbinary/image/gui/MirrorImageJPanel.zig").MirrorImageJPanel;
const MirrorSpriteImageJPanel = @import("org/allbinary/image/gui/MirrorSpriteImageJPanel.zig").MirrorSpriteImageJPanel;
const ResizeImageJPanel = @import("org/allbinary/image/gui/ResizeImageJPanel.zig").ResizeImageJPanel;
const RotationImageJPanel = @import("org/allbinary/image/gui/RotationImageJPanel.zig").RotationImageJPanel;
const RotationSpriteImageJPanel = @import("org/allbinary/image/gui/RotationSpriteImageJPanel.zig").RotationSpriteImageJPanel;
const SpriteSplitterImageJPanel = @import("org/allbinary/image/gui/SpriteSplitterImageJPanel.zig").SpriteSplitterImageJPanel;
const Integer = @import("java/lang/Integer.zig").Integer;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ImageToolJFrame = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.image.gui.ImageToolJFrame";
    base: JFrame = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    fileJDialog: ?*FileJDialog = null,
    imageProcessorInput: ?*ImageProcessorInput = null,
    analysisActionJDialog: ?*JDialog = null,
    analyzeJMenuItem: ?*JMenuItem = null,
    blueJLabel: ?*JLabel = null,
    colorRangeJLabel: ?*JLabel = null,
    createStripImageJMenuItem: ?*JMenuItem = null,
    fileJMenu: ?*JMenu = null,
    generateSpriteSplitterMenuItem: ?*JMenuItem = null,
    generateRotationMenuItem: ?*JMenuItem = null,
    generateMirrorSpriteMenuItem: ?*JMenuItem = null,
    generateRotationSpriteJMenuItem: ?*JMenuItem = null,
    greenJLabel: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    mainJMenuBar: ?*JMenuBar = null,
    maxBlueJTextField: ?*JTextField = null,
    maxGreenJTextField: ?*JTextField = null,
    maxJLabel: ?*JLabel = null,
    maxRedJTextField: ?*JTextField = null,
    minBlueJTextField: ?*JTextField = null,
    minGreenJTextField: ?*JTextField = null,
    minJLabel: ?*JLabel = null,
    minRedJTextField: ?*JTextField = null,
    mirrorJMenuItem: ?*JMenuItem = null,
    okJButton: ?*JButton = null,
    openImageJMenuItem: ?*JMenuItem = null,
    processingJMenu: ?*JMenu = null,
    redJLabel: ?*JLabel = null,
    scaleImagesJMenuItem: ?*JMenuItem = null,
    canvasImagesJMenuItem: ?*JMenuItem = null,
    createIconImagesJMenuItem: ?*JMenuItem = null,
    titleJLabel: ?*JLabel = null,
    // Implements FileJDialogListenerInterface
    var imageProcessorInputCompositeInterface: ?*ImageProcessorInputCompositeInterface = null;

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
        this.imageProcessorInput = null;
        this.analysisActionJDialog = null;
        this.analyzeJMenuItem = null;
        this.blueJLabel = null;
        this.colorRangeJLabel = null;
        this.createStripImageJMenuItem = null;
        this.fileJMenu = null;
        this.generateSpriteSplitterMenuItem = null;
        this.generateRotationMenuItem = null;
        this.generateMirrorSpriteMenuItem = null;
        this.generateRotationSpriteJMenuItem = null;
        this.greenJLabel = null;
        this.jPanel1 = null;
        this.mainJMenuBar = null;
        this.maxBlueJTextField = null;
        this.maxGreenJTextField = null;
        this.maxJLabel = null;
        this.maxRedJTextField = null;
        this.minBlueJTextField = null;
        this.minGreenJTextField = null;
        this.minJLabel = null;
        this.minRedJTextField = null;
        this.mirrorJMenuItem = null;
        this.okJButton = null;
        this.openImageJMenuItem = null;
        this.processingJMenu = null;
        this.redJLabel = null;
        this.scaleImagesJMenuItem = null;
        this.canvasImagesJMenuItem = null;
        this.createIconImagesJMenuItem = null;
        this.titleJLabel = null;
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        _ = this.initComponents();
        const commonPhoneStrings: ?*CommonPhoneStrings = Inheritance.upcast(?*CommonPhoneStrings, CommonPhoneStrings.getInstance());
        _ = Inheritance.call(this, "setSize", .{ 640, 480 });
        _ = Inheritance.call(this.getMaxRedJTextField().?, "setText", .{ String.literal("255") });
        _ = Inheritance.call(this.getMaxGreenJTextField().?, "setText", .{ String.literal("255") });
        _ = Inheritance.call(this.getMaxBlueJTextField().?, "setText", .{ String.literal("255") });
        _ = Inheritance.call(this.getMinRedJTextField().?, "setText", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "ZERO").* });
        _ = Inheritance.call(this.getMinGreenJTextField().?, "setText", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "ZERO").* });
        _ = Inheritance.call(this.getMinBlueJTextField().?, "setText", .{ Inheritance.fieldPointer(commonPhoneStrings.?, "ZERO").* });
        this.fileJDialog = FileJDialog.create();
        _ = Inheritance.call(this.fileJDialog.?, "addFinishedListener", .{ this });
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.analysisActionJDialog = JDialog.create();
        self.titleJLabel = JLabel.create();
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
        self.jPanel1 = JPanel.create();
        self.mainJMenuBar = JMenuBar.create();
        self.fileJMenu = JMenu.create();
        self.openImageJMenuItem = JMenuItem.create();
        self.processingJMenu = JMenu.create();
        self.analyzeJMenuItem = JMenuItem.create();
        self.generateSpriteSplitterMenuItem = JMenuItem.create();
        self.generateRotationMenuItem = JMenuItem.create();
        self.generateMirrorSpriteMenuItem = JMenuItem.create();
        self.generateRotationSpriteJMenuItem = JMenuItem.create();
        self.createStripImageJMenuItem = JMenuItem.create();
        self.mirrorJMenuItem = JMenuItem.create();
        self.scaleImagesJMenuItem = JMenuItem.create();
        self.canvasImagesJMenuItem = JMenuItem.create();
        self.createIconImagesJMenuItem = JMenuItem.create();
        _ = Inheritance.call(self.analysisActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 350, 250 }) });
        _ = Inheritance.call(self.titleJLabel.?, "setText", .{ String.literal("              Color At Action Options            ") });
        _ = Inheritance.call(self.colorRangeJLabel.?, "setText", .{ String.literal("Color Range") });
        _ = Inheritance.call(self.redJLabel.?, "setText", .{ String.literal("Red:") });
        _ = Inheritance.call(self.minJLabel.?, "setText", .{ String.literal("Minimum") });
        _ = Inheritance.call(self.maxJLabel.?, "setText", .{ String.literal("Maximum") });
        _ = Inheritance.call(self.greenJLabel.?, "setText", .{ String.literal("Green:") });
        _ = Inheritance.call(self.blueJLabel.?, "setText", .{ String.literal("Blue:") });
        _ = Inheritance.call(self.okJButton.?, "setText", .{ String.literal("OK") });
        _ = Inheritance.call(self.okJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        const analysisActionJDialogLayout: ?*org_jdesktop_layout_GroupLayout = Inheritance.callStatic(org_jdesktop_layout_GroupLayout, "create1", .{ self.analysisActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.analysisActionJDialog.?.getContentPane().?, "setLayout", .{ analysisActionJDialogLayout });
        _ = Inheritance.call(analysisActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68523: { Inheritance.clinit(org); break :jclinit_N68523 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.receiverOf(analysisActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68631: { Inheritance.clinit(org); break :jclinit_N68631 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?.createSequentialGroup().?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68780: { Inheritance.clinit(org); break :jclinit_N68780 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ self.blueJLabel }).?, "add", .{ self.greenJLabel }).?, "add", .{ self.redJLabel }).?, "add", .{ self.colorRangeJLabel }) }).?, "add", .{ 29, 29, 29 }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68921: { Inheritance.clinit(org); break :jclinit_N68921 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N68965: { Inheritance.clinit(org); break :jclinit_N68965 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, self.minJLabel, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69013: { Inheritance.clinit(org); break :jclinit_N69013 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, 58, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69122: { Inheritance.clinit(org); break :jclinit_N69122 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, false }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69170: { Inheritance.clinit(org); break :jclinit_N69170 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.minBlueJTextField }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69222: { Inheritance.clinit(org); break :jclinit_N69222 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.minGreenJTextField }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69274: { Inheritance.clinit(org); break :jclinit_N69274 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.minRedJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69322: { Inheritance.clinit(org); break :jclinit_N69322 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, 42, @as(i16, std.math.maxInt(i16)) }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69386: { Inheritance.clinit(org); break :jclinit_N69386 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.okJButton }) }) }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69442: { Inheritance.clinit(org); break :jclinit_N69442 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69517: { Inheritance.clinit(org); break :jclinit_N69517 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").* }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69561: { Inheritance.clinit(org); break :jclinit_N69561 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?.createSequentialGroup().?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69664: { Inheritance.clinit(org); break :jclinit_N69664 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, false }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69712: { Inheritance.clinit(org); break :jclinit_N69712 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.maxRedJTextField }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69764: { Inheritance.clinit(org); break :jclinit_N69764 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?.createSequentialGroup().?, "add", .{ 1, 1, 1 }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69883: { Inheritance.clinit(org); break :jclinit_N69883 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ self.maxBlueJTextField }).?, "add", .{ self.maxGreenJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69947: { Inheritance.clinit(org); break :jclinit_N69947 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, 43, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N69991: { Inheritance.clinit(org); break :jclinit_N69991 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }) }) }) }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70041: { Inheritance.clinit(org); break :jclinit_N70041 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").*, 17, @as(i16, std.math.maxInt(i16)) }) }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70107: { Inheritance.clinit(org); break :jclinit_N70107 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").*, self.maxJLabel, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70155: { Inheritance.clinit(org); break :jclinit_N70155 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, 61, @as(i16, std.math.maxInt(i16)) }) }).?, "addContainerGap").addContainerGap() }).?, "add", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70224: { Inheritance.clinit(org); break :jclinit_N70224 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").*, Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?.createSequentialGroup().?, "add", .{ self.titleJLabel }).?, "add", .{ 25, 25, 25 }) }) }) }) });
        _ = Inheritance.call(analysisActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70375: { Inheritance.clinit(org); break :jclinit_N70375 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "LEADING").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?.createSequentialGroup().?, "add", .{ self.titleJLabel }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70533: { Inheritance.clinit(org); break :jclinit_N70533 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70615: { Inheritance.clinit(org); break :jclinit_N70615 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.minJLabel }).?, "add", .{ self.colorRangeJLabel }).?, "add", .{ self.maxJLabel }) }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70697: { Inheritance.clinit(org); break :jclinit_N70697 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70772: { Inheritance.clinit(org); break :jclinit_N70772 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").* }).?, "add", .{ self.redJLabel }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70859: { Inheritance.clinit(org); break :jclinit_N70859 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.minRedJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70911: { Inheritance.clinit(org); break :jclinit_N70911 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70951: { Inheritance.clinit(org); break :jclinit_N70951 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N70991: { Inheritance.clinit(org); break :jclinit_N70991 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.maxRedJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71043: { Inheritance.clinit(org); break :jclinit_N71043 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71083: { Inheritance.clinit(org); break :jclinit_N71083 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71123: { Inheritance.clinit(org); break :jclinit_N71123 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }) }) }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71171: { Inheritance.clinit(org); break :jclinit_N71171 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71246: { Inheritance.clinit(org); break :jclinit_N71246 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").* }).?, "add", .{ self.greenJLabel }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71333: { Inheritance.clinit(org); break :jclinit_N71333 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.minGreenJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71385: { Inheritance.clinit(org); break :jclinit_N71385 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71425: { Inheritance.clinit(org); break :jclinit_N71425 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71465: { Inheritance.clinit(org); break :jclinit_N71465 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.maxGreenJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71517: { Inheritance.clinit(org); break :jclinit_N71517 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71557: { Inheritance.clinit(org); break :jclinit_N71557 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71597: { Inheritance.clinit(org); break :jclinit_N71597 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }) }) }).?, "addPreferredGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71645: { Inheritance.clinit(org); break :jclinit_N71645 org.jdesktop; }).?, "layout").*.?, "LayoutStyle").*.?, "RELATED").* }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71720: { Inheritance.clinit(org); break :jclinit_N71720 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "TRAILING").* }).?, "add", .{ self.blueJLabel }).?, "add", .{ Inheritance.call(Inheritance.call(Inheritance.call(analysisActionJDialogLayout.?, "createParallelGroup", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71807: { Inheritance.clinit(org); break :jclinit_N71807 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "BASELINE").* }).?, "add", .{ self.minBlueJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71859: { Inheritance.clinit(org); break :jclinit_N71859 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71899: { Inheritance.clinit(org); break :jclinit_N71899 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71939: { Inheritance.clinit(org); break :jclinit_N71939 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }).?, "add", .{ self.maxBlueJTextField, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N71991: { Inheritance.clinit(org); break :jclinit_N71991 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72031: { Inheritance.clinit(org); break :jclinit_N72031 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72071: { Inheritance.clinit(org); break :jclinit_N72071 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "PREFERRED_SIZE").* }) }) }).?, "add", .{ 16, 16, 16 }).?, "add", .{ self.okJButton }).?, "addContainerGap", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(Inheritance.fieldPointer((jclinit_N72147: { Inheritance.clinit(org); break :jclinit_N72147 org.jdesktop; }).?, "layout").*.?, "GroupLayout").*.?, "DEFAULT_SIZE").*, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(self, "setDefaultCloseOperation", .{ (jclinit_N72201: { Inheritance.clinit(WindowConstants); break :jclinit_N72201 Inheritance.Declaring(WindowConstants, "EXIT_ON_CLOSE").EXIT_ON_CLOSE; }) });
        _ = Inheritance.call(Inheritance.call(self, "getContentPane", .{  }).?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        _ = Inheritance.call(Inheritance.call(self, "getContentPane", .{  }).?, "add", .{ self.jPanel1 });
        _ = Inheritance.call(self.fileJMenu.?, "setText", .{ String.literal("File") });
        _ = Inheritance.call(self.fileJMenu.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.openImageJMenuItem.?, "setText", .{ String.literal("Open") });
        _ = Inheritance.call(self.openImageJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.fileJMenu.?, "add", .{ self.openImageJMenuItem });
        _ = Inheritance.call(self.mainJMenuBar.?, "add", .{ self.fileJMenu });
        _ = Inheritance.call(self.processingJMenu.?, "setText", .{ String.literal("Processing") });
        _ = Inheritance.call(self.processingJMenu.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.analyzeJMenuItem.?, "setText", .{ String.literal("Image Analyze") });
        _ = Inheritance.call(self.analyzeJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.analyzeJMenuItem });
        _ = Inheritance.call(self.generateMirrorSpriteMenuItem.?, "setText", .{ String.literal("Mirror Sprite Generator") });
        _ = Inheritance.call(self.generateMirrorSpriteMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.generateMirrorSpriteMenuItem });
        _ = Inheritance.call(self.generateRotationSpriteJMenuItem.?, "setText", .{ String.literal("Rotation Sprite Generator") });
        _ = Inheritance.call(self.generateRotationSpriteJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous7.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.generateRotationSpriteJMenuItem });
        _ = Inheritance.call(self.generateSpriteSplitterMenuItem.?, "setText", .{ String.literal("Sprite Splitter Generator") });
        _ = Inheritance.call(self.generateSpriteSplitterMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.generateSpriteSplitterMenuItem });
        _ = Inheritance.call(self.generateRotationMenuItem.?, "setText", .{ String.literal("Rotate Image Generator") });
        _ = Inheritance.call(self.generateRotationMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous9.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.generateRotationMenuItem });
        _ = Inheritance.call(self.createStripImageJMenuItem.?, "setText", .{ String.literal("Multi Image Unifier") });
        _ = Inheritance.call(self.createStripImageJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous10.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.createStripImageJMenuItem });
        _ = Inheritance.call(self.mirrorJMenuItem.?, "setText", .{ String.literal("Mirror Image(s)") });
        _ = Inheritance.call(self.mirrorJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous11.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.mirrorJMenuItem });
        _ = Inheritance.call(self.scaleImagesJMenuItem.?, "setText", .{ String.literal("Scale Image(s)") });
        _ = Inheritance.call(self.scaleImagesJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous12.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.scaleImagesJMenuItem });
        _ = Inheritance.call(self.canvasImagesJMenuItem.?, "setText", .{ String.literal("Canvas Image(s)") });
        _ = Inheritance.call(self.canvasImagesJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous13.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.canvasImagesJMenuItem });
        _ = Inheritance.call(self.createIconImagesJMenuItem.?, "setText", .{ String.literal("Create Icon Image(s)") });
        _ = Inheritance.call(self.createIconImagesJMenuItem.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous14.create(self)) });
        _ = Inheritance.call(self.processingJMenu.?, "add", .{ self.createIconImagesJMenuItem });
        _ = Inheritance.call(self.mainJMenuBar.?, "add", .{ self.processingJMenu });
        _ = Inheritance.call(self, "setJMenuBar", .{ self.mainJMenuBar });
        _ = Inheritance.call(self, "pack", .{  });
    }
    

    pub fn createStripImageJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const imageUnifierJPanel: ?*ImageUnifierJPanel = Inheritance.callStatic(ImageUnifierJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ imageUnifierJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), imageUnifierJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("createStripImageJMenuItemActionPerformed"), e });
    }
    

    pub fn okJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("okJButtonActionPerformed") });
            const imageAnalysisResultsArray: []?*ImageAnalysisResults = Inheritance.call(ImageAnalysis.getInstance().?, "process", .{ self.imageProcessorInput.?.getBufferedImageArray(), self.getColorRangeInterface() });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ Inheritance.callStatic(ImageAnalysisResultsJPanel, "create1", .{ imageAnalysisResultsArray }) });
            _ = self.jPanel1.?.updateUI();
            _ = Inheritance.call(self.analysisActionJDialog.?, "setVisible", .{ false });
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), null);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("okJButtonActionPerformed"), e });
    }
    

    pub fn processingJMenuActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn openImageJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("openImageJMenuItemActionPerformed") });
            _ = Inheritance.call(self.fileJDialog.?, "setVisible", .{ true });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("openImageJMenuItemActionPerformed"), e });
    }
    

    pub fn onFiles(self: *Self, files: []?*File) void {
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.literal("Reading "), @as(i32, @intCast(files.len))), String.literal(" files.")), self, String.literal("onFiles") });
            _ = Inheritance.callStatic(Arrays, "sort", .{ files, Inheritance.upcast(?*Comparator, Anonymous15.create(self)) });
            const bufferedImageArray: []?*BufferedImage = array_N76549: { const array_N76549_array = allocator.alloc(?*BufferedImage, @intCast(@as(i32, @intCast(files.len)))) catch unreachable; @memset(array_N76549_array, null); break :array_N76549 array_N76549_array; };
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(files.len))) : (index += 1) {
                bufferedImageArray[@intCast(index)] = Inheritance.upcast(@TypeOf(bufferedImageArray[@intCast(index)]), Inheritance.callStatic(ImageIO, "read", .{ files[@intCast(index)] }));
                if (Object.isNull(bufferedImageArray[@intCast(index)])) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Unable to read file: "), files[@intCast(index)].?.getPath()) }; break :exception error.Exception; }});
                }
                }
            }
            self.imageProcessorInput = Inheritance.callStatic(ImageProcessorInput, "create2", .{ files, bufferedImageArray });
            _ = Inheritance.call(self.fileJDialog.?, "setVisible", .{ false });
            if (!Object.isNull(ImageToolJFrame.imageProcessorInputCompositeInterface)) {
                _ = Inheritance.call(ImageToolJFrame.imageProcessorInputCompositeInterface.?, "setImageProcessorInput", .{ self.imageProcessorInput });
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("onFiles"), e });
    }
    

    pub fn fileJMenuActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = &self;
    }
    

    pub fn analyzeJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("analyzeJMenuItemActionPerformed") });
            _ = Inheritance.call(self.analysisActionJDialog.?, "setVisible", .{ true });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("analyzeJMenuItemActionPerformed"), e });
    }
    

    pub fn generateRotationSpriteJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("generateRotationSpriteJMenuItemActionPerformed") });
            const spriteImageJPanel: ?*RotationSpriteImageJPanel = Inheritance.callStatic(RotationSpriteImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ spriteImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), spriteImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("generateRotationSpriteJMenuItemActionPerformed"), e });
    }
    

    pub fn generateSpriteSplitterMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("generateRotationSpriteJMenuItemActionPerformed") });
            const imageJPanel: ?*SpriteSplitterImageJPanel = Inheritance.callStatic(SpriteSplitterImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ imageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), imageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("generateRotationMenuItemActionPerformed"), e });
    }
    

    pub fn generateRotationMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("generateRotationSpriteJMenuItemActionPerformed") });
            const rotationImageJPanel: ?*RotationImageJPanel = Inheritance.callStatic(RotationImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ rotationImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), rotationImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("generateRotationMenuItemActionPerformed"), e });
    }
    

    pub fn scaleImagesJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("scaleImagesJMenuItemActionPerformed") });
            const resizeImageJPanel: ?*ResizeImageJPanel = Inheritance.callStatic(ResizeImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ resizeImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), resizeImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("scaleImagesJMenuItemActionPerformed"), e });
    }
    

    pub fn createIconsJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("createIconsJMenuItemActionPerformed") });
            const createIconImagesJPanel: ?*CreateIconImagesJPanel = Inheritance.callStatic(CreateIconImagesJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ createIconImagesJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), createIconImagesJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("scaleImagesJMenuItemActionPerformed"), e });
    }
    

    pub fn canvasImagesJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("canvasImagesJMenuItemActionPerformed") });
            const resizeImageJPanel: ?*CanvasImageJPanel = Inheritance.callStatic(CanvasImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ resizeImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), resizeImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("scaleImagesJMenuItemActionPerformed"), e });
    }
    

    pub fn generateMirrorSpriteMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("generateMirrorSpriteJMenuItemActionPerformed") });
            const spriteImageJPanel: ?*MirrorSpriteImageJPanel = Inheritance.callStatic(MirrorSpriteImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ spriteImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), spriteImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("generateMirrorSpriteJMenuItemActionPerformed"), e });
    }
    

    pub fn mirrorJMenuItemActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("generateMirrorJMenuItemActionPerformed") });
            const mirrorImageJPanel: ?*MirrorImageJPanel = Inheritance.callStatic(MirrorImageJPanel, "create1", .{ self.imageProcessorInput });
            _ = self.jPanel1.?.removeAll();
            _ = Inheritance.call(self.jPanel1.?, "add", .{ mirrorImageJPanel });
            _ = self.jPanel1.?.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = Inheritance.upcast(@TypeOf(ImageToolJFrame.imageProcessorInputCompositeInterface), mirrorImageJPanel);
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("generateMirrorJMenuItemActionPerformed"), e });
    }
    

    pub fn getColorRangeInterface(self: *Self) ?*ColorRangeInterface {
        const colorRangeInterface: ?*ColorRangeInterface = Inheritance.upcast(?*ColorRangeInterface, Inheritance.cast(?*ColorRangeInterface, ColorRange.create()));
        _ = Inheritance.call(colorRangeInterface.?, "setMinRed", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMinRedJTextField().?, "getText").getText() }).intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxRed", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMaxRedJTextField().?, "getText").getText() }).intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMinGreen", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMinGreenJTextField().?, "getText").getText() }).intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxGreen", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMaxGreenJTextField().?, "getText").getText() }).intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMinBlue", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMinBlueJTextField().?, "getText").getText() }).intValue() });
        _ = Inheritance.call(colorRangeInterface.?, "setMaxBlue", .{ Inheritance.callStatic(Integer, "create1", .{ Inheritance.receiverOf(self.getMaxBlueJTextField().?, "getText").getText() }).intValue() });
        return Inheritance.upcast(?*ColorRangeInterface, colorRangeInterface);
    }
    

    pub fn getMaxBlueJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxBlueJTextField);
    }
    

    pub fn setMaxBlueJTextField(self: *Self, maxBlueJTextField: ?*JTextField) void {
        _ = maxBlueJTextField;
        self.maxBlueJTextField = self.maxBlueJTextField;
    }
    

    pub fn getMaxGreenJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxGreenJTextField);
    }
    

    pub fn setMaxGreenJTextField(self: *Self, maxGreenJTextField: ?*JTextField) void {
        _ = maxGreenJTextField;
        self.maxGreenJTextField = self.maxGreenJTextField;
    }
    

    pub fn getMaxRedJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.maxRedJTextField);
    }
    

    pub fn setMaxRedJTextField(self: *Self, maxRedJTextField: ?*JTextField) void {
        _ = maxRedJTextField;
        self.maxRedJTextField = self.maxRedJTextField;
    }
    

    pub fn getMinBlueJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minBlueJTextField);
    }
    

    pub fn setMinBlueJTextField(self: *Self, minBlueJTextField: ?*JTextField) void {
        _ = minBlueJTextField;
        self.minBlueJTextField = self.minBlueJTextField;
    }
    

    pub fn getMinGreenJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minGreenJTextField);
    }
    

    pub fn setMinGreenJTextField(self: *Self, minGreenJTextField: ?*JTextField) void {
        _ = minGreenJTextField;
        self.minGreenJTextField = self.minGreenJTextField;
    }
    

    pub fn getMinRedJTextField(self: *Self) ?*JTextField {
        return Inheritance.upcast(?*JTextField, self.minRedJTextField);
    }
    

    pub fn setMinRedJTextField(self: *Self, minRedJTextField: ?*JTextField) void {
        _ = minRedJTextField;
        self.minRedJTextField = self.minRedJTextField;
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$1";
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
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$2";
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
                _ = Inheritance.call(self, "fileJMenuActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$3";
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
                _ = Inheritance.call(self, "openImageJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$4";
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
                _ = Inheritance.call(self, "processingJMenuActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$5";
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
                _ = Inheritance.call(self, "analyzeJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$6";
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
                _ = Inheritance.call(self, "generateMirrorSpriteMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$7";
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
                _ = Inheritance.call(self, "generateRotationSpriteJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$8";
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
                _ = Inheritance.call(self, "generateSpriteSplitterMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$9";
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
                _ = Inheritance.call(self, "generateRotationMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous10 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$10";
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
                _ = Inheritance.call(self, "createStripImageJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous11 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$11";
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
                _ = Inheritance.call(self, "mirrorJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous12 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$12";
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
                _ = Inheritance.call(self, "scaleImagesJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous13 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$13";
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
                _ = Inheritance.call(self, "canvasImagesJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous14 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$14";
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
                _ = Inheritance.call(self, "createIconsJMenuItemActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new Comparator() { ... }
    pub const Anonymous15 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.image.gui.ImageToolJFrame$15";
        pub const java_interfaces = .{ Comparator };
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            return this;
        }
                

                pub fn compare(jself: *Self1, file1: ?*File, file2: ?*File) i32 {
                    const self = jself.jouter.?;
                    _ = &self;
                    _ = &jself;
                    _ = &self;
                    const fileNameIndexValue1: i32 = Inheritance.call(self, "extractIndexNumberIfAnyFromFileName", .{ file1.?.getName() });
                    const fileNameIndexValue2: i32 = Inheritance.call(self, "extractIndexNumberIfAnyFromFileName", .{ file2.?.getName() });
                    return fileNameIndexValue1 - fileNameIndexValue2;
                }
                

                pub fn extractIndexNumberIfAnyFromFileName(jself: *Self1, name: ?*String) i32 {
                    const self = jself.jouter.?;
                    _ = &self;
                    _ = &jself;
                    _ = &self;
                    var i: i32 = 0;
                    { // try
                        const start: i32 = Inheritance.call(name.?, "lastIndexOf", .{ '_' }) + 1;
                        const end: i32 = Inheritance.call(name.?, "lastIndexOf", .{ '.' });
                        const number: ?*String = Inheritance.upcast(?*String, name.?.substring2(start, end));
                        i = (std.fmt.parseInt(i32, number.?.bytes, 10) catch @panic("java.lang.NumberFormatException"));
                    }
                    // catch (Exception e):
//                         i = 0;
                    return i;
                }
    };
};

