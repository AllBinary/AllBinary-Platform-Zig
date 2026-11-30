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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const DefaultListModelHelper = @import("org/allbinary/input/automation/module/DefaultListModelHelper.zig").DefaultListModelHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JDialog = @import("javax/swing/JDialog.zig").JDialog;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JList = @import("javax/swing/JList.zig").JList;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const JTextField = @import("javax/swing/JTextField.zig").JTextField;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
// const ListSelectionEvent = @import("javax/swing/event/ListSelectionEvent.zig").ListSelectionEvent;
// const ListSelectionListener = @import("javax/swing/event/ListSelectionListener.zig").ListSelectionListener;
const GenericProfileAction = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction.zig").GenericProfileAction;
const GenericProfileActionJPanel = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel.zig").GenericProfileActionJPanel;
const GenericProfileActions = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions.zig").GenericProfileActions;
const Short = @import("java/lang/Short.zig").Short;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GenericProfileActionsJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    genericProfileActions: ?*GenericProfileActions = null,
    genericProfileActionJPanel: ?*GenericProfileActionJPanel = null,
    blankGenericProfileActionJPanel: ?*JPanel = null,
    deleteActionJButton: ?*JButton = null,
    genericProfileActionsJList: ?*JList = null,
    genericProfileActionsJPanel: ?*JPanel = null,
    genericProfileActionsJScrollPane: ?*JScrollPane = null,
    newActionJButton: ?*JButton = null,
    newProfileActionJDialog: ?*JDialog = null,
    newProfileActionJLabel: ?*JLabel = null,
    newProfileActionJTextField: ?*JTextField = null,
    okNewProfileActionJButton: ?*JButton = null,
    saveJButton: ?*JButton = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.genericProfileActions = null;
        this.genericProfileActionJPanel = null;
        this.blankGenericProfileActionJPanel = null;
        this.deleteActionJButton = null;
        this.genericProfileActionsJList = null;
        this.genericProfileActionsJPanel = null;
        this.genericProfileActionsJScrollPane = null;
        this.newActionJButton = null;
        this.newProfileActionJDialog = null;
        this.newProfileActionJLabel = null;
        this.newProfileActionJTextField = null;
        this.okNewProfileActionJButton = null;
        this.saveJButton = null;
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn initComponents(self: *Self) void {
        self.newProfileActionJDialog = JDialog.create();
        self.newProfileActionJLabel = JLabel.create();
        self.okNewProfileActionJButton = JButton.create();
        self.newProfileActionJTextField = JTextField.create();
        self.genericProfileActionsJPanel = JPanel.create();
        self.genericProfileActionsJScrollPane = JScrollPane.create();
        self.genericProfileActionsJList = JList.create();
        self.newActionJButton = JButton.create();
        self.deleteActionJButton = JButton.create();
        self.saveJButton = JButton.create();
        self.blankGenericProfileActionJPanel = JPanel.create();
        _ = Inheritance.call(self.newProfileActionJDialog.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 250, 150 }) });
        _ = Inheritance.call(self.newProfileActionJDialog.?, "setResizable", .{ false });
        _ = Inheritance.call(self.newProfileActionJLabel.?, "setText", .{ String.literal("New Action Name") });
        _ = Inheritance.call(self.okNewProfileActionJButton.?, "setText", .{ String.literal("Ok") });
        _ = Inheritance.call(self.okNewProfileActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        const newProfileActionJDialogLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.newProfileActionJDialog.?.getContentPane() });
        _ = Inheritance.call(self.newProfileActionJDialog.?.getContentPane().?, "setLayout", .{ newProfileActionJDialogLayout });
        _ = Inheritance.call(newProfileActionJDialogLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N66992: { Inheritance.clinit(GroupLayout); break :jclinit_N66992 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N67090: { Inheritance.clinit(GroupLayout); break :jclinit_N67090 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 93, 93, 93 }).?, "addComponent", .{ self.okNewProfileActionJButton }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 75, 75, 75 }).?, "addComponent", .{ self.newProfileActionJLabel }) }).?, "addGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?.createSequentialGroup().?, "addGap", .{ 29, 29, 29 }).?, "addComponent", .{ self.newProfileActionJTextField, (jclinit_N67291: { Inheritance.clinit(GroupLayout); break :jclinit_N67291 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 178, (jclinit_N67311: { Inheritance.clinit(GroupLayout); break :jclinit_N67311 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) }).?, "addContainerGap", .{ 34, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(newProfileActionJDialogLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(newProfileActionJDialogLayout.?, "createParallelGroup", .{ (jclinit_N67413: { Inheritance.clinit(GroupLayout); break :jclinit_N67413 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N67441: { Inheritance.clinit(GroupLayout); break :jclinit_N67441 GroupLayout.Alignment; }).TRAILING, Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.receiverOf(newProfileActionJDialogLayout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.newProfileActionJLabel }).?, "addGap", .{ 21, 21, 21 }).?, "addComponent", .{ self.newProfileActionJTextField, (jclinit_N67562: { Inheritance.clinit(GroupLayout); break :jclinit_N67562 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N67578: { Inheritance.clinit(GroupLayout); break :jclinit_N67578 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N67594: { Inheritance.clinit(GroupLayout); break :jclinit_N67594 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N67621: { Inheritance.clinit(LayoutStyle); break :jclinit_N67621 LayoutStyle.ComponentPlacement; }).RELATED, 20, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.okNewProfileActionJButton }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(self.genericProfileActionsJPanel.?, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 10000, 10000 }) });
        _ = Inheritance.call(self.genericProfileActionsJList.?, "addListSelectionListener", .{ Inheritance.upcast(?*ListSelectionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.genericProfileActionsJScrollPane.?, "setViewportView", .{ self.genericProfileActionsJList });
        _ = Inheritance.call(self.newActionJButton.?, "setText", .{ String.literal("New") });
        _ = Inheritance.call(self.newActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        _ = Inheritance.call(self.deleteActionJButton.?, "setText", .{ String.literal("Delete") });
        _ = Inheritance.call(self.deleteActionJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous4.create(self)) });
        _ = Inheritance.call(self.saveJButton.?, "setText", .{ String.literal("Save") });
        _ = Inheritance.call(self.saveJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous5.create(self)) });
        _ = Inheritance.call(self.blankGenericProfileActionJPanel.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 500, 300 }) });
        const blankGenericProfileActionJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.blankGenericProfileActionJPanel });
        _ = Inheritance.call(self.blankGenericProfileActionJPanel.?, "setLayout", .{ blankGenericProfileActionJPanelLayout });
        _ = Inheritance.call(blankGenericProfileActionJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(blankGenericProfileActionJPanelLayout.?, "createParallelGroup", .{ (jclinit_N68477: { Inheritance.clinit(GroupLayout); break :jclinit_N68477 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 500, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(blankGenericProfileActionJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(blankGenericProfileActionJPanelLayout.?, "createParallelGroup", .{ (jclinit_N68578: { Inheritance.clinit(GroupLayout); break :jclinit_N68578 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 296, @as(i16, std.math.maxInt(i16)) }) });
        const genericProfileActionsJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.genericProfileActionsJPanel });
        _ = Inheritance.call(self.genericProfileActionsJPanel.?, "setLayout", .{ genericProfileActionsJPanelLayout });
        _ = Inheritance.call(genericProfileActionsJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N68773: { Inheritance.clinit(GroupLayout); break :jclinit_N68773 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?.createSequentialGroup().?, "addComponent", .{ self.genericProfileActionsJScrollPane, (jclinit_N68841: { Inheritance.clinit(GroupLayout); break :jclinit_N68841 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 95, (jclinit_N68861: { Inheritance.clinit(GroupLayout); break :jclinit_N68861 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N68888: { Inheritance.clinit(LayoutStyle); break :jclinit_N68888 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.blankGenericProfileActionJPanel, (jclinit_N68917: { Inheritance.clinit(GroupLayout); break :jclinit_N68917 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N68933: { Inheritance.clinit(GroupLayout); break :jclinit_N68933 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }).?, "addGroup", .{ Inheritance.receiverOf(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?.createSequentialGroup().?, "addComponent", .{ self.newActionJButton }).?, "addPreferredGap", .{ (jclinit_N69050: { Inheritance.clinit(LayoutStyle); break :jclinit_N69050 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.deleteActionJButton }).?, "addPreferredGap", .{ (jclinit_N69090: { Inheritance.clinit(LayoutStyle); break :jclinit_N69090 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.saveJButton }).?, "addContainerGap").addContainerGap() }) });
        _ = Inheritance.call(genericProfileActionsJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N69178: { Inheritance.clinit(GroupLayout); break :jclinit_N69178 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N69290: { Inheritance.clinit(GroupLayout); break :jclinit_N69290 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.newActionJButton }).?, "addComponent", .{ self.deleteActionJButton }).?, "addComponent", .{ self.saveJButton }) }).?, "addPreferredGap", .{ (jclinit_N69356: { Inheritance.clinit(LayoutStyle); break :jclinit_N69356 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(genericProfileActionsJPanelLayout.?, "createParallelGroup", .{ (jclinit_N69415: { Inheritance.clinit(GroupLayout); break :jclinit_N69415 GroupLayout.Alignment; }).LEADING, false }).?, "addComponent", .{ self.blankGenericProfileActionJPanel, 0, 296, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.genericProfileActionsJScrollPane, (jclinit_N69484: { Inheritance.clinit(GroupLayout); break :jclinit_N69484 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 296, @as(i16, std.math.maxInt(i16)) }) }).?, "addContainerGap", .{ (jclinit_N69526: { Inheritance.clinit(GroupLayout); break :jclinit_N69526 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69687: { Inheritance.clinit(GroupLayout); break :jclinit_N69687 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.genericProfileActionsJPanel, (jclinit_N69748: { Inheritance.clinit(GroupLayout); break :jclinit_N69748 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 596, (jclinit_N69768: { Inheritance.clinit(GroupLayout); break :jclinit_N69768 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addContainerGap", .{ (jclinit_N69788: { Inheritance.clinit(GroupLayout); break :jclinit_N69788 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N69878: { Inheritance.clinit(GroupLayout); break :jclinit_N69878 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.genericProfileActionsJPanel, (jclinit_N69907: { Inheritance.clinit(GroupLayout); break :jclinit_N69907 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 336, (jclinit_N69927: { Inheritance.clinit(GroupLayout); break :jclinit_N69927 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
    }
    

    pub fn setModel(self: *Self) void {
        const defaultListModelHelper: ?*DefaultListModelHelper = Inheritance.upcast(?*DefaultListModelHelper, Inheritance.receiverOf(self.getGenericProfileActions().?, "getDefaultListModelHelper").getDefaultListModelHelper());
        if (Inheritance.arithmetic(.greater, Inheritance.receiverOf(defaultListModelHelper.?.getListModel().?, "getSize").getSize(), 0)) {
            _ = Inheritance.call(self.genericProfileActionsJList.?, "setModel", .{ defaultListModelHelper.?.getListModel() });
        }
    }
    

    pub fn saveJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            _ = Inheritance.receiverOf(self.getGenericProfileActions().?, "save").save();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("saveJButtonActionPerformed"), e });
    }
    

    pub fn updateProfileActionUI(self: *Self, profileActionNameString: ?*String) void {
        _ = self.blankGenericProfileActionJPanel.?.removeAll();
        if (!Object.isNull(profileActionNameString)) {
            const genericProfileAction: ?*GenericProfileAction = Inheritance.upcast(?*GenericProfileAction, Inheritance.call(self.getGenericProfileActions().?, "getAction", .{ profileActionNameString }));
            _ = Inheritance.call(self, "setGenericProfileActionJPanel", .{ GenericProfileActionJPanel.create() });
            _ = Inheritance.call(self.getGenericProfileActionJPanel().?, "setGenericProfileAction", .{ genericProfileAction });
            _ = Inheritance.receiverOf(self.getGenericProfileActionJPanel().?, "updateProfileActionUI").updateProfileActionUI();
            const layout: ?*GroupLayout = Inheritance.upcast(?*GroupLayout, Inheritance.cast(?*GroupLayout, self.blankGenericProfileActionJPanel.?.getLayout()));
            _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70633: { Inheritance.clinit(GroupLayout); break :jclinit_N70633 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 395, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.getGenericProfileActionJPanel(), (jclinit_N70693: { Inheritance.clinit(GroupLayout); break :jclinit_N70693 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70709: { Inheritance.clinit(GroupLayout); break :jclinit_N70709 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70725: { Inheritance.clinit(GroupLayout); break :jclinit_N70725 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
            _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N70804: { Inheritance.clinit(GroupLayout); break :jclinit_N70804 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 256, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.getGenericProfileActionJPanel(), (jclinit_N70864: { Inheritance.clinit(GroupLayout); break :jclinit_N70864 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N70880: { Inheritance.clinit(GroupLayout); break :jclinit_N70880 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N70896: { Inheritance.clinit(GroupLayout); break :jclinit_N70896 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Setting Configuration Profile Actions JPanel"), self, String.literal("genericProfileActionsJListValueChanged") });
        }
    }
    

    pub fn genericProfileActionsJListValueChanged(self: *Self, evt: ?*ListSelectionEvent) void {
        _ = evt;
        { // try
            const profileActionNameString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, self.genericProfileActionsJList.?.getSelectedValue()));
            _ = Inheritance.call(self, "updateProfileActionUI", .{ profileActionNameString });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("genericProfileActionsJListValueChanged"), e });
    }
    

    pub fn okNewProfileActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const newActionName: ?*String = Inheritance.upcast(?*String, self.newProfileActionJTextField.?.getText());
            _ = Inheritance.call(self.getGenericProfileActions().?, "add", .{ newActionName });
            _ = self.setModel();
            _ = Inheritance.call(self.genericProfileActionsJList.?, "setSelectedValue", .{ newActionName, true });
            _ = Inheritance.call(self.newProfileActionJDialog.?, "setVisible", .{ false });
            _ = Inheritance.call(self, "updateProfileActionUI", .{ newActionName });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("okNewProfileActionJButtonActionPerformed"), e });
    }
    

    pub fn deleteActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        { // try
            const anyType: []?Object = self.genericProfileActionsJList.?.getSelectedValues();
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(anyType.len))) : (index += 1) {
                const nextSelectedValueString: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, anyType[@intCast(index)]));
                _ = Inheritance.call(self.getGenericProfileActions().?, "remove", .{ nextSelectedValueString });
                }
            }
            _ = self.selectFirstElement();
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("deleteActionJButtonActionPerformed"), e });
    }
    

    // throws Exception
    pub fn selectFirstElement(self: *Self) void {
        _ = self.setModel();
        if (Inheritance.arithmetic(.greater, Inheritance.receiverOf(self.genericProfileActionsJList.?.getModel().?, "getSize").getSize(), 0)) {
            _ = Inheritance.call(self.genericProfileActionsJList.?, "setSelectedValue", .{ Inheritance.call(self.genericProfileActionsJList.?.getModel().?, "getElementAt", .{ 0 }), true });
            _ = Inheritance.call(self, "updateProfileActionUI", .{ Inheritance.cast(?*String, Inheritance.call(self.genericProfileActionsJList.?.getModel().?, "getElementAt", .{ 0 })) });
        } else {
            _ = self.blankGenericProfileActionJPanel.?.removeAll();
            _ = self.blankGenericProfileActionJPanel.?.repaint();
        }
    }
    

    pub fn getGenericProfileActionJPanel(self: *Self) ?*GenericProfileActionJPanel {
        return Inheritance.upcast(?*GenericProfileActionJPanel, self.genericProfileActionJPanel);
    }
    

    pub fn setGenericProfileActionJPanel(self: *Self, genericProfileActionJPanel: ?*GenericProfileActionJPanel) void {
        self.genericProfileActionJPanel = genericProfileActionJPanel;
    }
    

    pub fn getGenericProfileActions(self: *Self) ?*GenericProfileActions {
        return Inheritance.upcast(?*GenericProfileActions, self.genericProfileActions);
    }
    

    pub fn setGenericProfileActions(self: *Self, genericProfileActions: ?*GenericProfileActions) void {
        self.genericProfileActions = genericProfileActions;
    }
    

    pub fn newActionJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.newProfileActionJDialog.?, "setVisible", .{ true });
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$1";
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
                _ = Inheritance.call(self, "okNewProfileActionJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ListSelectionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$2";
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
                _ = Inheritance.call(self, "genericProfileActionsJListValueChanged", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$3";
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
                _ = Inheritance.call(self, "newActionJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$4";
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
                _ = Inheritance.call(self, "deleteActionJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$5";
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
                _ = Inheritance.call(self, "saveJButtonActionPerformed", .{ evt });
            }
    };
};

