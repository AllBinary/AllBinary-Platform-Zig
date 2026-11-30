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
const JTreeInterfaceFactory = @import("org/allbinary/input/automation/actions/script/JTreeInterfaceFactory.zig").JTreeInterfaceFactory;
const AlwaysActionScriptCondition = @import("org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptCondition.zig").AlwaysActionScriptCondition;
const ColorAtActionScriptCondition = @import("org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptCondition.zig").ColorAtActionScriptCondition;
const ProfileActionScriptConditionInterface = @import("org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface.zig").ProfileActionScriptConditionInterface;
const TimeIntervalActionScriptCondition = @import("org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptCondition.zig").TimeIntervalActionScriptCondition;
const GenericProfileActionScriptJPanel = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/script/GenericProfileActionScriptJPanel.zig").GenericProfileActionScriptJPanel;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const ActionEvent = @import("java/awt/event/ActionEvent.zig").ActionEvent;
// const ActionListener = @import("java/awt/event/ActionListener.zig").ActionListener;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JButton = @import("javax/swing/JButton.zig").JButton;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const JScrollPane = @import("javax/swing/JScrollPane.zig").JScrollPane;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const GenericProfileAction = @import("org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction.zig").GenericProfileAction;
const Short = @import("java/lang/Short.zig").Short;

pub const GenericProfileActionJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel";
    base: JPanel = undefined,
    logUtil: ?*LogUtil = null,
    genericProfileAction: ?*GenericProfileAction = null,
    genericProfileActionScriptJPanel: ?*GenericProfileActionScriptJPanel = null,
    blankProfileActionScriptJPanel: ?*JPanel = null,
    genericProfileActionScriptJScrollPane: ?*JScrollPane = null,
    ifJLabel: ?*JLabel = null,
    newAlwaysJButton: ?*JButton = null,
    newColorAtJButton: ?*JButton = null,
    newTimeIntervalJButton: ?*JButton = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.genericProfileAction = null;
        this.genericProfileActionScriptJPanel = null;
        this.blankProfileActionScriptJPanel = null;
        this.genericProfileActionScriptJScrollPane = null;
        this.ifJLabel = null;
        this.newAlwaysJButton = null;
        this.newColorAtJButton = null;
        this.newTimeIntervalJButton = null;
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
    

    pub fn updateProfileActionUI(self: *Self) void {
        _ = self.blankProfileActionScriptJPanel.?.removeAll();
        const genericProfileActionScriptJPanel: ?*GenericProfileActionScriptJPanel = GenericProfileActionScriptJPanel.create();
        _ = Inheritance.call(JTreeInterfaceFactory.getInstance().?, "set", .{ genericProfileActionScriptJPanel });
        _ = Inheritance.call(self, "setGenericProfileActionScriptJPanel", .{ genericProfileActionScriptJPanel });
        _ = Inheritance.call(self.getGenericProfileActionScriptJPanel().?, "setGenericProfileActionScript", .{ Inheritance.receiverOf(self.getGenericProfileAction().?, "getGenericProfileActionScript").getGenericProfileActionScript() });
        _ = Inheritance.receiverOf(self.getGenericProfileActionScriptJPanel().?, "updateJTree").updateJTree();
        const layout: ?*GroupLayout = Inheritance.upcast(?*GroupLayout, Inheritance.cast(?*GroupLayout, self.blankProfileActionScriptJPanel.?.getLayout()));
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66605: { Inheritance.clinit(GroupLayout); break :jclinit_N66605 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 395, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.getGenericProfileActionScriptJPanel(), (jclinit_N66665: { Inheritance.clinit(GroupLayout); break :jclinit_N66665 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N66681: { Inheritance.clinit(GroupLayout); break :jclinit_N66681 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N66697: { Inheritance.clinit(GroupLayout); break :jclinit_N66697 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66776: { Inheritance.clinit(GroupLayout); break :jclinit_N66776 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 256, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.getGenericProfileActionScriptJPanel(), (jclinit_N66836: { Inheritance.clinit(GroupLayout); break :jclinit_N66836 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N66852: { Inheritance.clinit(GroupLayout); break :jclinit_N66852 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N66868: { Inheritance.clinit(GroupLayout); break :jclinit_N66868 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) });
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Updated UI"), self, String.literal("updateUI") });
    }
    

    pub fn getGenericProfileAction(self: *Self) ?*GenericProfileAction {
        return Inheritance.upcast(?*GenericProfileAction, self.genericProfileAction);
    }
    

    pub fn setGenericProfileAction(self: *Self, genericProfileAction: ?*GenericProfileAction) void {
        self.genericProfileAction = genericProfileAction;
    }
    

    pub fn getGenericProfileActionScriptJPanel(self: *Self) ?*GenericProfileActionScriptJPanel {
        return Inheritance.upcast(?*GenericProfileActionScriptJPanel, self.genericProfileActionScriptJPanel);
    }
    

    pub fn setGenericProfileActionScriptJPanel(self: *Self, genericProfileActionScriptJPanel: ?*GenericProfileActionScriptJPanel) void {
        self.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel;
    }
    

    pub fn initComponents(self: *Self) void {
        self.genericProfileActionScriptJScrollPane = JScrollPane.create();
        self.blankProfileActionScriptJPanel = JPanel.create();
        self.ifJLabel = JLabel.create();
        self.newColorAtJButton = JButton.create();
        self.newTimeIntervalJButton = JButton.create();
        self.newAlwaysJButton = JButton.create();
        _ = Inheritance.call(self, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 440, 275 }) });
        _ = Inheritance.call(self, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 440, 275 }) });
        _ = Inheritance.call(self.genericProfileActionScriptJScrollPane.?, "setPreferredSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 474, 270 }) });
        _ = Inheritance.call(self.blankProfileActionScriptJPanel.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 400, 200 }) });
        const blankProfileActionScriptJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.blankProfileActionScriptJPanel });
        _ = Inheritance.call(self.blankProfileActionScriptJPanel.?, "setLayout", .{ blankProfileActionScriptJPanelLayout });
        _ = Inheritance.call(blankProfileActionScriptJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(blankProfileActionScriptJPanelLayout.?, "createParallelGroup", .{ (jclinit_N67691: { Inheritance.clinit(GroupLayout); break :jclinit_N67691 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 9996, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(blankProfileActionScriptJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(blankProfileActionScriptJPanelLayout.?, "createParallelGroup", .{ (jclinit_N67792: { Inheritance.clinit(GroupLayout); break :jclinit_N67792 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 9967, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.genericProfileActionScriptJScrollPane.?, "setViewportView", .{ self.blankProfileActionScriptJPanel });
        _ = Inheritance.call(self.ifJLabel.?, "setText", .{ String.literal("Conditions:") });
        _ = Inheritance.call(self.newColorAtJButton.?, "setText", .{ String.literal("Color Range At") });
        _ = Inheritance.call(self.newColorAtJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous1.create(self)) });
        _ = Inheritance.call(self.newTimeIntervalJButton.?, "setText", .{ String.literal("Time Interval") });
        _ = Inheritance.call(self.newTimeIntervalJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous2.create(self)) });
        _ = Inheritance.call(self.newAlwaysJButton.?, "setText", .{ String.literal("Always On/Off") });
        _ = Inheritance.call(self.newAlwaysJButton.?, "addActionListener", .{ Inheritance.upcast(?*ActionListener, Anonymous3.create(self)) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68455: { Inheritance.clinit(GroupLayout); break :jclinit_N68455 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.ifJLabel }).?, "addPreferredGap", .{ (jclinit_N68569: { Inheritance.clinit(LayoutStyle); break :jclinit_N68569 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.newColorAtJButton }).?, "addPreferredGap", .{ (jclinit_N68609: { Inheritance.clinit(LayoutStyle); break :jclinit_N68609 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.newTimeIntervalJButton }).?, "addPreferredGap", .{ (jclinit_N68649: { Inheritance.clinit(LayoutStyle); break :jclinit_N68649 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.newAlwaysJButton }).?, "addContainerGap", .{ 61, @as(i16, std.math.maxInt(i16)) }) }).?, "addComponent", .{ self.genericProfileActionScriptJScrollPane, (jclinit_N68716: { Inheritance.clinit(GroupLayout); break :jclinit_N68716 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 440, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68808: { Inheritance.clinit(GroupLayout); break :jclinit_N68808 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N68920: { Inheritance.clinit(GroupLayout); break :jclinit_N68920 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.ifJLabel, (jclinit_N68949: { Inheritance.clinit(GroupLayout); break :jclinit_N68949 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 14, (jclinit_N68969: { Inheritance.clinit(GroupLayout); break :jclinit_N68969 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addComponent", .{ self.newColorAtJButton }).?, "addComponent", .{ self.newTimeIntervalJButton }).?, "addComponent", .{ self.newAlwaysJButton }) }).?, "addPreferredGap", .{ (jclinit_N69034: { Inheritance.clinit(LayoutStyle); break :jclinit_N69034 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.genericProfileActionScriptJScrollPane, (jclinit_N69063: { Inheritance.clinit(GroupLayout); break :jclinit_N69063 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 246, @as(i16, std.math.maxInt(i16)) }) }) });
    }
    

    pub fn newTimeIntervalJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("New Time Interval Action Condition"), self, String.literal("newTimeIntervalJButtonActionPerformed") });
        _ = Inheritance.call(Inheritance.receiverOf(self.getGenericProfileAction().?, "getGenericProfileActionScript").getGenericProfileActionScript().?, "addCondition", .{ Inheritance.cast(?*ProfileActionScriptConditionInterface, TimeIntervalActionScriptCondition.create()) });
        _ = self.updateProfileActionUI();
    }
    

    pub fn newAlwaysJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("New EveryTime Action Condition"), self, String.literal("newEveryTimeJButtonActionPerformed") });
        _ = Inheritance.call(Inheritance.receiverOf(self.getGenericProfileAction().?, "getGenericProfileActionScript").getGenericProfileActionScript().?, "addCondition", .{ Inheritance.cast(?*ProfileActionScriptConditionInterface, AlwaysActionScriptCondition.create()) });
        _ = self.updateProfileActionUI();
    }
    

    pub fn newColorAtJButtonActionPerformed(self: *Self, evt: ?*ActionEvent) void {
        _ = evt;
        _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("New Color At Action Condition"), self, String.literal("newColorAtJButtonActionPerformed") });
        _ = Inheritance.call(Inheritance.receiverOf(self.getGenericProfileAction().?, "getGenericProfileActionScript").getGenericProfileActionScript().?, "addCondition", .{ Inheritance.cast(?*ProfileActionScriptConditionInterface, ColorAtActionScriptCondition.create()) });
        _ = self.updateProfileActionUI();
    }

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$1";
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
                _ = Inheritance.call(self, "newColorAtJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$2";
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
                _ = Inheritance.call(self, "newTimeIntervalJButtonActionPerformed", .{ evt });
            }
    };

    // Java anonymous class body: new ActionListener() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$3";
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
                _ = Inheritance.call(self, "newAlwaysJButtonActionPerformed", .{ evt });
            }
    };
};

