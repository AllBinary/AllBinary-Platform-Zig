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
// package org.allbinary.input.automation.module.generic.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const GenericProfile = @import("org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile.zig").GenericProfile;
const GenericProfileDataWorkerType = @import("org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType.zig").GenericProfileDataWorkerType;
const GenericProfiles = @import("org/allbinary/input/automation/module/generic/configuration/profile/GenericProfiles.zig").GenericProfiles;
const GenericProfileActions = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions.zig").GenericProfileActions;
const GenericProfileActionsJPanel = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel.zig").GenericProfileActionsJPanel;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const Insets = @import("java/awt/Insets.zig").Insets;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const BorderFactory = @import("javax/swing/BorderFactory.zig").BorderFactory;
// const ButtonGroup = @import("javax/swing/ButtonGroup.zig").ButtonGroup;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JCheckBox = @import("javax/swing/JCheckBox.zig").JCheckBox;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JList = @import("javax/swing/JList.zig").JList;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JRadioButton = @import("javax/swing/JRadioButton.zig").JRadioButton;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const JTabbedPane = @import("javax/swing/JTabbedPane.zig").JTabbedPane;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
// const ListSelectionEvent = @import("javax/swing/event/ListSelectionEvent.zig").ListSelectionEvent;
// const ListSelectionListener = @import("javax/swing/event/ListSelectionListener.zig").ListSelectionListener;
const GenericModuleConfigurationInterface = @import("org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationInterface.zig").GenericModuleConfigurationInterface;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GenericModuleConfigurationJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel";
    pub const java_interfaces = .{ GenericModuleConfigurationInterface };
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    stringUtil: ?*StringUtil = null,
    commonStrings: ?*CommonStrings = null,
    genericProfiles: ?*GenericProfiles = null,
    selectedGenericProfile: ?*GenericProfile = null,
    blankGenericProfileActionsJPanel: ?*JPanel = null,
    buttonGroup2: ?*ButtonGroup = null,
    captureComparisonJCheckBox: ?*JCheckBox = null,
    captureMotionAnalysisJCheckBox: ?*JCheckBox = null,
    deleteProfileJButton: ?*JButton = null,
    genericJTabbedPane: ?*JTabbedPane = null,
    genericProfilesJList: ?*JList = null,
    genericProfilesJPanel: ?*JPanel = null,
    genericProfilesJScrollPane: ?*JScrollPane = null,
    jLabel1: ?*JLabel = null,
    jLabel2: ?*JLabel = null,
    jLabel3: ?*JLabel = null,
    jPanel1: ?*JPanel = null,
    newProfileJButton: ?*JButton = null,
    newProfileJDialog: ?*JDialog = null,
    newProfileNameJLabel: ?*JLabel = null,
    newProfileNameJTextField: ?*JTextField = null,
    okNewProfileJButton: ?*JButton = null,
    savedCaptureJRadioButton: ?*JRadioButton = null,
    screenCaptureJRadioButton: ?*JRadioButton = null,
    // Implements GenericModuleConfigurationInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.genericProfiles = null;
        this.selectedGenericProfile = null;
        this.blankGenericProfileActionsJPanel = null;
        this.buttonGroup2 = null;
        this.captureComparisonJCheckBox = null;
        this.captureMotionAnalysisJCheckBox = null;
        this.deleteProfileJButton = null;
        this.genericJTabbedPane = null;
        this.genericProfilesJList = null;
        this.genericProfilesJPanel = null;
        this.genericProfilesJScrollPane = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jPanel1 = null;
        this.newProfileJButton = null;
        this.newProfileJDialog = null;
        this.newProfileNameJLabel = null;
        this.newProfileNameJTextField = null;
        this.okNewProfileJButton = null;
        this.savedCaptureJRadioButton = null;
        this.screenCaptureJRadioButton = null;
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
        _ = Inheritance.call(this, "setGenericProfiles", .{ Inheritance.callStatic(GenericProfiles, "create1", .{ (jclinit_N66725: { Inheritance.clinit(GenericProfiles); break :jclinit_N66725 Inheritance.Declaring(GenericProfiles, "DEFAULT_FILE").DEFAULT_FILE; }) }) });
        _ = this.selectFirstElement();
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.newProfileJDialog = JDialog.create();
        self.okNewProfileJButton = JButton.create();
        self.newProfileNameJLabel = JLabel.create();
        self.newProfileNameJTextField = JTextField.create();
        self.buttonGroup2 = ButtonGroup.create();
        self.genericJTabbedPane = JTabbedPane.create();
        self.genericProfilesJPanel = JPanel.create();
        self.genericProfilesJScrollPane = JScrollPane.create();
        self.genericProfilesJList = JList.create();
        self.newProfileJButton = JButton.create();
        self.deleteProfileJButton = JButton.create();
        self.jPanel1 = JPanel.create();
        self.screenCaptureJRadioButton = JRadioButton.create();
        self.jLabel1 = JLabel.create();
        self.jLabel2 = JLabel.create();
        self.savedCaptureJRadioButton = JRadioButton.create();
        self.captureMotionAnalysisJCheckBox = JCheckBox.create();
        self.captureComparisonJCheckBox = JCheckBox.create();
        self.jLabel3 = JLabel.create();
        self.blankGenericProfileActionsJPanel = JPanel.create();
        _ = Inheritance.call(self.newProfileJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 250, 150 }) });
        _ = Inheritance.call(self.newProfileJDialog.?, "setResizable", .{ false });
        _ = Inheritance.call(self.okNewProfileJButton.?, "setText", .{ String.literal("Ok") });
        _ = Inheritance.call(self.okNewProfileJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.newProfileNameJLabel.?, "setText", .{ String.literal("New Profile Name") });
        const newProfileJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.newProfileJDialog.?.getContentPane() });
        _ = Inheritance.call(self.newProfileJDialog.?.getContentPane().?, "setLayout", .{ newProfileJDialogLayout });
        _ = Inheritance.call(newProfileJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?, "createParallelGroup", .{ (jclinit_N67836: { Inheritance.clinit(GroupLayout); break :jclinit_N67836 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(newProfileJDialogLayout.?, "createParallelGroup", .{ (jclinit_N67934: { Inheritance.clinit(GroupLayout); break :jclinit_N67934 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 80, 80, 80 }).?, "addComponent", .{ self.newProfileNameJLabel }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 30, 30, 30 }).?, "addComponent", .{ self.newProfileNameJTextField, (jclinit_N68073: { Inheritance.clinit(GroupLayout); break :jclinit_N68073 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 180, (jclinit_N68093: { Inheritance.clinit(GroupLayout); break :jclinit_N68093 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 100, 100, 100 }).?, "addComponent", .{ self.okNewProfileJButton }) }) }).?, "addContainerGap", .{ 35, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(newProfileJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(newProfileJDialogLayout.?, "createParallelGroup", .{ (jclinit_N68257: { Inheritance.clinit(GroupLayout); break :jclinit_N68257 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(newProfileJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 10, 10, 10 }).?, "addComponent", .{ self.newProfileNameJLabel }).?, "addGap", .{ 16, 16, 16 }).?, "addComponent", .{ self.newProfileNameJTextField, (jclinit_N68390: { Inheritance.clinit(GroupLayout); break :jclinit_N68390 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N68406: { Inheritance.clinit(GroupLayout); break :jclinit_N68406 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N68422: { Inheritance.clinit(GroupLayout); break :jclinit_N68422 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addGap", .{ 20, 20, 20 }).?, "addComponent", .{ self.okNewProfileJButton }) }) });
        _ = Inheritance.call(self, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 400, 300 }) });
        _ = Inheritance.call(self, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 700, 700 }) });
        _ = Inheritance.call(self.genericJTabbedPane.?, "setToolTipText", .{ Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").* });
        _ = Inheritance.call(self.genericJTabbedPane.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 800, 600 }) });
        _ = Inheritance.call(self.genericProfilesJPanel.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 400, 300 }) });
        _ = Inheritance.call(self.genericProfilesJPanel.?, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 0, 0 }) });
        _ = Inheritance.call(self.genericProfilesJList.?, "addListSelectionListener", .{ Inheritance.upcast(?*ListSelectionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.genericProfilesJScrollPane.?, "setViewportView", .{ self.genericProfilesJList });
        _ = Inheritance.call(self.newProfileJButton.?, "setText", .{ String.literal("New") });
        _ = Inheritance.call(self.newProfileJButton.?, "setToolTipText", .{ String.literal("Creates a new profile") });
        _ = Inheritance.call(self.newProfileJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.deleteProfileJButton.?, "setText", .{ String.literal("Delete") });
        _ = Inheritance.call(self.deleteProfileJButton.?, "setToolTipText", .{ String.literal("Deletes the selected profile") });
        _ = Inheritance.call(self.deleteProfileJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.jPanel1.?, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 1000, 100 }) });
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setText", .{ String.literal("Screen Captures") });
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setToolTipText", .{ String.literal("Records the screen into memory for logical processing") });
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Profile Options") });
        _ = Inheritance.call(self.jLabel2.?, "setText", .{ String.literal("Process From:") });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setText", .{ String.literal("Saved Images") });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setToolTipText", .{ String.literal("Loads images from files for logical processing.  Usually for debugging your profile actions") });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous6.create(self)) });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setText", .{ String.literal("Motion Analysis") });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setToolTipText", .{ String.literal("Uses image comparison and contraints to locate moving objects") });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous7.create(self)) });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setText", .{ String.literal("Comparison") });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setToolTipText", .{ String.literal("Compares the last two input images for multi image logic") });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setBorder", .{ Inheritance.callStatic(BorderFactory, "createEmptyBorder", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setMargin", .{ Inheritance.callStatic(Insets, "create4", .{ 0, 0, 0, 0 }) });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous8.create(self)) });
        _ = Inheritance.call(self.jLabel3.?, "setText", .{ String.literal("Image Processing:") });
        _ = Inheritance.call(self.jLabel3.?, "setToolTipText", .{ String.literal("Turns on/off various extended image processing") });
        const jPanel1Layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.jPanel1 });
        _ = Inheritance.call(self.jPanel1.?, "setLayout", .{ jPanel1Layout });
        _ = Inheritance.call(jPanel1Layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N70718: { Inheritance.clinit(GroupLayout); break :jclinit_N70718 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N70844: { Inheritance.clinit(GroupLayout); break :jclinit_N70844 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.screenCaptureJRadioButton }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.jLabel2 }).?, "addComponent", .{ self.savedCaptureJRadioButton }).?, "addComponent", .{ self.captureMotionAnalysisJCheckBox }).?, "addComponent", .{ self.captureComparisonJCheckBox }).?, "addComponent", .{ self.jLabel3 }) }).?, "addContainerGap", .{ 22, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(jPanel1Layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(jPanel1Layout.?, "createParallelGroup", .{ (jclinit_N71029: { Inheritance.clinit(GroupLayout); break :jclinit_N71029 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(jPanel1Layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N71185: { Inheritance.clinit(LayoutStyle); break :jclinit_N71185 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel2 }).?, "addGap", .{ 7, 7, 7 }).?, "addComponent", .{ self.screenCaptureJRadioButton }).?, "addPreferredGap", .{ (jclinit_N71253: { Inheritance.clinit(LayoutStyle); break :jclinit_N71253 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.savedCaptureJRadioButton }).?, "addPreferredGap", .{ (jclinit_N71293: { Inheritance.clinit(LayoutStyle); break :jclinit_N71293 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jLabel3 }).?, "addGap", .{ 7, 7, 7 }).?, "addComponent", .{ self.captureComparisonJCheckBox }).?, "addPreferredGap", .{ (jclinit_N71361: { Inheritance.clinit(LayoutStyle); break :jclinit_N71361 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.captureMotionAnalysisJCheckBox }).?, "addContainerGap", .{ 106, @as(i16, std.math.maxInt(i16)) }) }) });
        const genericProfilesJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.genericProfilesJPanel });
        _ = Inheritance.call(self.genericProfilesJPanel.?, "setLayout", .{ genericProfilesJPanelLayout });
        _ = Inheritance.call(genericProfilesJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?, "createParallelGroup", .{ (jclinit_N71559: { Inheritance.clinit(GroupLayout); break :jclinit_N71559 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(genericProfilesJPanelLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?, "createParallelGroup", .{ (jclinit_N71650: { Inheritance.clinit(GroupLayout); break :jclinit_N71650 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?.createSequentialGroup().?, "addComponent", .{ self.newProfileJButton }).?, "addPreferredGap", .{ (jclinit_N71729: { Inheritance.clinit(LayoutStyle); break :jclinit_N71729 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.deleteProfileJButton }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?.createSequentialGroup().?, "addComponent", .{ self.genericProfilesJScrollPane, (jclinit_N71811: { Inheritance.clinit(GroupLayout); break :jclinit_N71811 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N71827: { Inheritance.clinit(GroupLayout); break :jclinit_N71827 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N71843: { Inheritance.clinit(GroupLayout); break :jclinit_N71843 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N71870: { Inheritance.clinit(LayoutStyle); break :jclinit_N71870 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.jPanel1, (jclinit_N71899: { Inheritance.clinit(GroupLayout); break :jclinit_N71899 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 119, @as(i16, std.math.maxInt(i16)) }) }) }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(genericProfilesJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?, "createParallelGroup", .{ (jclinit_N71998: { Inheritance.clinit(GroupLayout); break :jclinit_N71998 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?, "createParallelGroup", .{ (jclinit_N72096: { Inheritance.clinit(GroupLayout); break :jclinit_N72096 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.newProfileJButton }).?, "addComponent", .{ self.deleteProfileJButton }) }).?, "addPreferredGap", .{ (jclinit_N72150: { Inheritance.clinit(LayoutStyle); break :jclinit_N72150 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfilesJPanelLayout.?, "createParallelGroup", .{ (jclinit_N72209: { Inheritance.clinit(GroupLayout); break :jclinit_N72209 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.jPanel1, (jclinit_N72238: { Inheritance.clinit(GroupLayout); break :jclinit_N72238 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 246, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.genericProfilesJScrollPane, (jclinit_N72286: { Inheritance.clinit(GroupLayout); break :jclinit_N72286 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 246, @as(i16, std.math.maxInt(i16)) }) }) }) });
        _ = Inheritance.call(self.genericJTabbedPane.?, "addTab", .{ String.literal("Profiles"), self.genericProfilesJPanel });
        const blankGenericProfileActionsJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.blankGenericProfileActionsJPanel });
        _ = Inheritance.call(self.blankGenericProfileActionsJPanel.?, "setLayout", .{ blankGenericProfileActionsJPanelLayout });
        _ = Inheritance.call(blankGenericProfileActionsJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(blankGenericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N72507: { Inheritance.clinit(GroupLayout); break :jclinit_N72507 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 395, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(blankGenericProfileActionsJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(blankGenericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N72608: { Inheritance.clinit(GroupLayout); break :jclinit_N72608 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 275, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.genericJTabbedPane.?, "addTab", .{ String.literal("Actions"), self.blankGenericProfileActionsJPanel });
        _ = Inheritance.call(self, "add", .{ self.genericJTabbedPane });
    }
    

    pub fn savedCaptureJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            if (self.savedCaptureJRadioButton.?.isSelected()) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Selected"), self, String.literal("savedCaptureJRadioButtonActionPerformed") });
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "add", .{ (jclinit_N72846: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N72846 Inheritance.Declaring(GenericProfileDataWorkerType, "SAVED_CAPTURE").SAVED_CAPTURE; }) });
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "remove", .{ (jclinit_N72888: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N72888 Inheritance.Declaring(GenericProfileDataWorkerType, "SCREEN_CAPTURE").SCREEN_CAPTURE; }) });
                _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setSelected", .{ false });
                _ = Inheritance.receiverOf(self.getGenericProfiles().?, "save").save();
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("savedCaptureJRadioButtonActionPerformed"), e });
    }
    

    pub fn screenCaptureJRadioButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            if (self.screenCaptureJRadioButton.?.isSelected()) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Selected"), self, String.literal("screenCaptureJRadioButtonActionPerformed") });
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "add", .{ (jclinit_N73219: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73219 Inheritance.Declaring(GenericProfileDataWorkerType, "SCREEN_CAPTURE").SCREEN_CAPTURE; }) });
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "remove", .{ (jclinit_N73261: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73261 Inheritance.Declaring(GenericProfileDataWorkerType, "SAVED_CAPTURE").SAVED_CAPTURE; }) });
                _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setSelected", .{ false });
                _ = Inheritance.receiverOf(self.getGenericProfiles().?, "save").save();
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("screenCaptureJRadioButtonActionPerformed"), e });
    }
    

    pub fn captureMotionAnalysisJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            if (self.captureMotionAnalysisJCheckBox.?.isSelected()) {
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "add", .{ (jclinit_N73604: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73604 Inheritance.Declaring(GenericProfileDataWorkerType, "MOTION").MOTION; }) });
            } else {
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "remove", .{ (jclinit_N73555: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73555 Inheritance.Declaring(GenericProfileDataWorkerType, "MOTION").MOTION; }) });
            }
            _ = Inheritance.receiverOf(self.getGenericProfiles().?, "save").save();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("captureComparisonJCheckBoxActionPerformed"), e });
    }
    

    pub fn captureComparisonJCheckBoxActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            if (self.captureComparisonJCheckBox.?.isSelected()) {
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "add", .{ (jclinit_N73917: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73917 Inheritance.Declaring(GenericProfileDataWorkerType, "COMPARISON").COMPARISON; }) });
            } else {
                _ = Inheritance.call(self.getSelectedGenericProfile().?, "remove", .{ (jclinit_N73868: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N73868 Inheritance.Declaring(GenericProfileDataWorkerType, "COMPARISON").COMPARISON; }) });
            }
            _ = Inheritance.receiverOf(self.getGenericProfiles().?, "save").save();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("captureComparisonJCheckBoxActionPerformed"), e });
    }
    

    // throws Exception
    pub fn updateProfileUI(self: *Self, profileNameString: ?*String) void {
        _ = Inheritance.receiverOf(self.getBlankGenericProfileActionsJPanel().?, "removeAll").removeAll();
        if (!Object.isNull(profileNameString)) {
            const genericProfileActionsJPanel: ?*GenericProfileActionsJPanel = GenericProfileActionsJPanel.create();
            _ = Inheritance.call(self, "setSelectedGenericProfile", .{ Inheritance.call(self.getGenericProfiles().?, "get", .{ profileNameString }) });
            _ = Inheritance.call(self.getSelectedGenericProfile().?, "setGenericProfileActions", .{ Inheritance.callStatic(GenericProfileActions, "create2", .{ genericProfileActionsJPanel, profileNameString }) });
            _ = Inheritance.call(genericProfileActionsJPanel.?, "setGenericProfileActions", .{ Inheritance.receiverOf(self.getSelectedGenericProfile().?, "getGenericProfileActions").getGenericProfileActions() });
            _ = Inheritance.receiver(genericProfileActionsJPanel.?, "selectFirstElement").selectFirstElement();
            const layout: ?*GroupLayout = Inheritance.upcast(?*GroupLayout, Inheritance.cast(?*GroupLayout, Inheritance.receiverOf(self.getBlankGenericProfileActionsJPanel().?, "getLayout").getLayout()));
            _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74544: { Inheritance.clinit(GroupLayout); break :jclinit_N74544 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 395, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ genericProfileActionsJPanel, (jclinit_N74601: { Inheritance.clinit(GroupLayout); break :jclinit_N74601 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N74617: { Inheritance.clinit(GroupLayout); break :jclinit_N74617 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N74633: { Inheritance.clinit(GroupLayout); break :jclinit_N74633 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
            _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N74712: { Inheritance.clinit(GroupLayout); break :jclinit_N74712 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 256, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ genericProfileActionsJPanel, (jclinit_N74769: { Inheritance.clinit(GroupLayout); break :jclinit_N74769 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N74785: { Inheritance.clinit(GroupLayout); break :jclinit_N74785 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N74801: { Inheritance.clinit(GroupLayout); break :jclinit_N74801 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
            _ = self.updateProfileOptions();
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Setting Configuration Profile JPanel"), self, String.literal("updateProfileUI") });
        } else {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Null Configuration Profile"), self, String.literal("updateProfileUI") });
        }
    }
    

    // throws Exception
    pub fn selectFirstElement(self: *Self) void {
        _ = Inheritance.call(self.genericProfilesJList.?, "setModel", .{ Inheritance.receiverOf(Inheritance.receiverOf(self.getGenericProfiles().?, "getDefaultListModelHelper").getDefaultListModelHelper().?, "getListModel").getListModel() });
        if (Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.genericProfilesJList.?.getModel().?, "getSize").getSize(), 0)) {
            _ = Inheritance.call(self.genericProfilesJList.?, "setSelectedValue", .{ Inheritance.call(self.genericProfilesJList.?.getModel().?, "getElementAt", .{ 0 }), true });
            _ = Inheritance.call(self, "updateProfileUI", .{ Inheritance.cast(?*String, Inheritance.call(self.genericProfilesJList.?.getModel().?, "getElementAt", .{ 0 })) });
        }
    }
    

    // throws Exception
    pub fn updateProfileOptions(self: *Self) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "START").*, self, String.literal("updateProfileOptions") });
        const genericProfile: ?*GenericProfile = Inheritance.upcast(?*GenericProfile, self.getSelectedGenericProfile());
        const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, genericProfile.?.getGenericProfileDataWorkerTypeVector());
        _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setSelected", .{ false });
        _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setSelected", .{ false });
        _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setSelected", .{ false });
        _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setSelected", .{ false });
        const size: i32 = vector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const genericProfileDataWorkerType: ?*GenericProfileDataWorkerType = Inheritance.upcast(?*GenericProfileDataWorkerType, Inheritance.cast(?*GenericProfileDataWorkerType, Inheritance.call(vector.?, "get", .{ index })));
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(genericProfile.?.getName(), String.literal(" has GenericProfileDataWorkerType: ")), Object.toString(Object.of(genericProfileDataWorkerType))), self, String.literal("updateProfileOptions") });
            if (Object.same(genericProfileDataWorkerType, (jclinit_N75672: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N75672 Inheritance.Declaring(GenericProfileDataWorkerType, "SCREEN_CAPTURE").SCREEN_CAPTURE; }))) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Screen Capture Selected"), self, String.literal("updateProfileOptions") });
                _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setSelected", .{ true });
            } else if (Object.same(genericProfileDataWorkerType, (jclinit_N75704: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N75704 Inheritance.Declaring(GenericProfileDataWorkerType, "SAVED_CAPTURE").SAVED_CAPTURE; }))) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Saved Capture Selected"), self, String.literal("updateProfileOptions") });
                _ = Inheritance.call(self.savedCaptureJRadioButton.?, "setSelected", .{ true });
            } else if (Object.same(genericProfileDataWorkerType, (jclinit_N75736: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N75736 Inheritance.Declaring(GenericProfileDataWorkerType, "COMPARISON").COMPARISON; }))) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Checking Comparison Box"), self, String.literal("updateProfileOptions") });
                _ = Inheritance.call(self.captureComparisonJCheckBox.?, "setSelected", .{ true });
            } else if (Object.same(genericProfileDataWorkerType, (jclinit_N75768: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N75768 Inheritance.Declaring(GenericProfileDataWorkerType, "MOTION").MOTION; }))) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Checking Motion Box"), self, String.literal("updateProfileOptions") });
                _ = Inheritance.call(self.captureMotionAnalysisJCheckBox.?, "setSelected", .{ true });
            }
            }
        }
        if (!self.screenCaptureJRadioButton.?.isSelected() and !self.savedCaptureJRadioButton.?.isSelected()) {
            _ = Inheritance.call(self.screenCaptureJRadioButton.?, "setSelected", .{ true });
            _ = Inheritance.call(self.getSelectedGenericProfile().?, "add", .{ (jclinit_N76265: { Inheritance.clinit(GenericProfileDataWorkerType); break :jclinit_N76265 Inheritance.Declaring(GenericProfileDataWorkerType, "SCREEN_CAPTURE").SCREEN_CAPTURE; }) });
        }
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(self.commonStrings.?, "END").*, self, String.literal("updateProfileOptions") });
    }
    

    pub fn getBlankGenericProfileActionsJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.blankGenericProfileActionsJPanel);
    }
    

    pub fn setBlankGenericProfileActionsJPanel(self: *Self, blankGenericProfileActionsJPanel: ?*JPanel) void {
        self.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel;
    }
    

    pub fn getGenericProfiles(self: *Self) ?*GenericProfiles {
        return Inheritance.upcast(?*GenericProfiles, self.genericProfiles);
    }
    

    pub fn setGenericProfiles(self: *Self, genericProfiles: ?*GenericProfiles) void {
        self.genericProfiles = genericProfiles;
    }
    

    pub fn getSelectedGenericProfile(self: *Self) ?*GenericProfile {
        return Inheritance.upcast(?*GenericProfile, self.selectedGenericProfile);
    }
    

    pub fn setSelectedGenericProfile(self: *Self, selectedGenericProfile: ?*GenericProfile) void {
        self.selectedGenericProfile = selectedGenericProfile;
    }
    

    pub fn genericProfilesJListValueChanged(self: *Self, evt: ?*ListSelectionEvent) void {
        _ = evt;
        { // try
            const profileNameString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, self.genericProfilesJList.?.getSelectedValue()));
            _ = Inheritance.call(self, "updateProfileUI", .{ profileNameString });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("genericProfilesJListValueChanged"), e });
    }
    

    pub fn deleteProfileJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const anyType: []?Object = self.genericProfilesJList.?.getSelectedValues();
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(anyType.len))) : (index += 1) {
                const nextSelectedValueString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, anyType[@intCast(index)]));
                _ = Inheritance.call(self.getGenericProfiles().?, "remove", .{ nextSelectedValueString });
                }
            }
            _ = self.selectFirstElement();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("deleteProfileJButtonActionPerformed"), e });
    }
    

    pub fn okNewProfileJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const newProfileName: ?*String = Inheritance.upcast(?*String, self.newProfileNameJTextField.?.getText());
            _ = Inheritance.call(self.getGenericProfiles().?, "add", .{ newProfileName });
            _ = Inheritance.call(self.genericProfilesJList.?, "setModel", .{ Inheritance.receiverOf(Inheritance.receiverOf(self.getGenericProfiles().?, "getDefaultListModelHelper").getDefaultListModelHelper().?, "getListModel").getListModel() });
            _ = Inheritance.call(self.genericProfilesJList.?, "setSelectedValue", .{ newProfileName, true });
            _ = Inheritance.call(self.newProfileJDialog.?, "setVisible", .{ false });
            _ = Inheritance.call(self, "updateProfileUI", .{ newProfileName });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("okNewProfileJButtonActionPerformed"), e });
    }
    

    pub fn newProfileJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.newProfileJDialog.?, "setVisible", .{ true });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$1";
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
                _ = Inheritance.call(self, "okNewProfileJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ListSelectionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$2";
        base: ListSelectionListener = undefined,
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
            

            pub fn valueChanged(jself: *Self1, evt: ?*ListSelectionEvent) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                _ = Inheritance.call(self, "genericProfilesJListValueChanged", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$3";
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
                _ = Inheritance.call(self, "newProfileJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$4";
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
                _ = Inheritance.call(self, "deleteProfileJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$5";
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
                _ = Inheritance.call(self, "screenCaptureJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$6";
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
                _ = Inheritance.call(self, "savedCaptureJRadioButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$7";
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
                _ = Inheritance.call(self, "captureMotionAnalysisJCheckBoxActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$8";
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
                _ = Inheritance.call(self, "captureComparisonJCheckBoxActionPerformed", .{ evt });
            }
    };
};

