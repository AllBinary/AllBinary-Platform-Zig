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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Dimension = @import("java/awt/Dimension.zig").Dimension;
// const GridLayout = @import("java/awt/GridLayout.zig").GridLayout;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const Short = @import("java/lang/Short.zig").Short;

pub const ActionScriptItemJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel";
    base: JPanel = undefined,
    childActionScriptConditionJPanel: ?*JPanel = null,
    newActionScriptConditionJPanel: ?*JPanel = null,
    newActionScriptInputJPanel: ?*JPanel = null,
    removeJPanel: ?*JPanel = null,
    scriptItemJPanel: ?*JPanel = null,

    fn initFields(this: *Self) void {
        this.childActionScriptConditionJPanel = null;
        this.newActionScriptConditionJPanel = null;
        this.newActionScriptInputJPanel = null;
        this.removeJPanel = null;
        this.scriptItemJPanel = null;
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
    

    pub fn getNewActionScriptInputJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.newActionScriptInputJPanel);
    }
    

    pub fn setNewActionScriptInputJPanel(self: *Self, newActionScriptInputJPanel: ?*JPanel) void {
        self.newActionScriptInputJPanel = newActionScriptInputJPanel;
    }
    

    pub fn getRemoveJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.removeJPanel);
    }
    

    pub fn setRemoveJPanel(self: *Self, removeJPanel: ?*JPanel) void {
        self.removeJPanel = removeJPanel;
    }
    

    pub fn getScriptItemJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.scriptItemJPanel);
    }
    

    pub fn setScriptItemJPanel(self: *Self, scriptItemJPanel: ?*JPanel) void {
        self.scriptItemJPanel = scriptItemJPanel;
    }
    

    pub fn getNewActionScriptConditionJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.newActionScriptConditionJPanel);
    }
    

    pub fn setNewActionScriptConditionJPanel(self: *Self, newActionScriptConditionJPanel: ?*JPanel) void {
        self.newActionScriptConditionJPanel = newActionScriptConditionJPanel;
    }
    

    pub fn getChildActionScriptConditionJPanel(self: *Self) ?*JPanel {
        return Inheritance.upcast(?*JPanel, self.childActionScriptConditionJPanel);
    }
    

    pub fn setChildActionScriptConditionJPanel(self: *Self, childActionScriptConditionJPanel: ?*JPanel) void {
        self.childActionScriptConditionJPanel = childActionScriptConditionJPanel;
    }
    

    pub fn initComponents(self: *Self) void {
        self.newActionScriptInputJPanel = JPanel.create();
        self.childActionScriptConditionJPanel = JPanel.create();
        self.newActionScriptConditionJPanel = JPanel.create();
        self.scriptItemJPanel = JPanel.create();
        self.removeJPanel = JPanel.create();
        _ = Inheritance.call(self.newActionScriptInputJPanel.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        const childActionScriptConditionJPanelLayout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self.childActionScriptConditionJPanel });
        _ = Inheritance.call(self.childActionScriptConditionJPanel.?, "setLayout", .{ childActionScriptConditionJPanelLayout });
        _ = Inheritance.call(childActionScriptConditionJPanelLayout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(childActionScriptConditionJPanelLayout.?, "createParallelGroup", .{ (jclinit_N66714: { Inheritance.clinit(GroupLayout); break :jclinit_N66714 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 229, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(childActionScriptConditionJPanelLayout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(childActionScriptConditionJPanelLayout.?, "createParallelGroup", .{ (jclinit_N66815: { Inheritance.clinit(GroupLayout); break :jclinit_N66815 GroupLayout.Alignment; }).LEADING }).?, "addGap", .{ 0, 8, @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(self.newActionScriptConditionJPanel.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 0 }) });
        _ = Inheritance.call(self.scriptItemJPanel.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 1 }) });
        _ = Inheritance.call(self.removeJPanel.?, "setLayout", .{ Inheritance.callStatic(GridLayout, "create2", .{ 1, 1 }) });
        _ = Inheritance.call(self.removeJPanel.?, "setMinimumSize", .{ Inheritance.callStatic(Dimension, "create2", .{ 30, 20 }) });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67204: { Inheritance.clinit(GroupLayout); break :jclinit_N67204 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.scriptItemJPanel, (jclinit_N67272: { Inheritance.clinit(GroupLayout); break :jclinit_N67272 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 167, (jclinit_N67292: { Inheritance.clinit(GroupLayout); break :jclinit_N67292 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N67319: { Inheritance.clinit(LayoutStyle); break :jclinit_N67319 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.removeJPanel, (jclinit_N67348: { Inheritance.clinit(GroupLayout); break :jclinit_N67348 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 56, @as(i16, std.math.maxInt(i16)) }) }).?, "addComponent", .{ self.newActionScriptInputJPanel, (jclinit_N67398: { Inheritance.clinit(GroupLayout); break :jclinit_N67398 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 229, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.newActionScriptConditionJPanel, (jclinit_N67446: { Inheritance.clinit(GroupLayout); break :jclinit_N67446 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 229, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.childActionScriptConditionJPanel, (jclinit_N67494: { Inheritance.clinit(GroupLayout); break :jclinit_N67494 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N67510: { Inheritance.clinit(GroupLayout); break :jclinit_N67510 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), @as(i16, std.math.maxInt(i16)) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67598: { Inheritance.clinit(GroupLayout); break :jclinit_N67598 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N67724: { Inheritance.clinit(GroupLayout); break :jclinit_N67724 GroupLayout.Alignment; }).LEADING }).?, "addComponent", .{ self.scriptItemJPanel, (jclinit_N67753: { Inheritance.clinit(GroupLayout); break :jclinit_N67753 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 31, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.removeJPanel, (jclinit_N67808: { Inheritance.clinit(GroupLayout); break :jclinit_N67808 GroupLayout.Alignment; }).TRAILING, (jclinit_N67825: { Inheritance.clinit(GroupLayout); break :jclinit_N67825 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), 31, @as(i16, std.math.maxInt(i16)) }) }).?, "addPreferredGap", .{ (jclinit_N67874: { Inheritance.clinit(LayoutStyle); break :jclinit_N67874 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.childActionScriptConditionJPanel, (jclinit_N67903: { Inheritance.clinit(GroupLayout); break :jclinit_N67903 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N67919: { Inheritance.clinit(GroupLayout); break :jclinit_N67919 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N67935: { Inheritance.clinit(GroupLayout); break :jclinit_N67935 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N67962: { Inheritance.clinit(LayoutStyle); break :jclinit_N67962 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.newActionScriptConditionJPanel, (jclinit_N67991: { Inheritance.clinit(GroupLayout); break :jclinit_N67991 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 28, (jclinit_N68011: { Inheritance.clinit(GroupLayout); break :jclinit_N68011 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }).?, "addPreferredGap", .{ (jclinit_N68038: { Inheritance.clinit(LayoutStyle); break :jclinit_N68038 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.newActionScriptInputJPanel, (jclinit_N68067: { Inheritance.clinit(GroupLayout); break :jclinit_N68067 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), 30, (jclinit_N68087: { Inheritance.clinit(GroupLayout); break :jclinit_N68087 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) });
    }
};

