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
// package org.allbinary.input.automation.actions.script.condition.processors.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const DefaultComboBoxModel = @import("javax/swing/DefaultComboBoxModel.zig").DefaultComboBoxModel;
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JComboBox = @import("javax/swing/JComboBox.zig").JComboBox;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
// const LayoutStyle = @import("javax/swing/LayoutStyle.zig").LayoutStyle;
const Short = @import("java/lang/Short.zig").Short;

pub const InputAutomationTypeJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel";
    base: JPanel = undefined,
    inputAutomationTypeJComboBox: ?*JComboBox = null,
    jLabel1: ?*JLabel = null,

    fn initFields(this: *Self) void {
        this.inputAutomationTypeJComboBox = null;
        this.jLabel1 = null;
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
    

    pub fn getInputAutomationTypeJComboBox(self: *Self) ?*JComboBox {
        return Inheritance.upcast(?*JComboBox, self.inputAutomationTypeJComboBox);
    }
    

    pub fn setInputAutomationTypeJComboBox(self: *Self, inputAutomationTypeJComboBox: ?*JComboBox) void {
        self.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox;
    }
    

    pub fn initComponents(self: *Self) void {
        self.inputAutomationTypeJComboBox = JComboBox.create();
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.inputAutomationTypeJComboBox.?, "setModel", .{ Inheritance.callStatic(DefaultComboBoxModel, "create1", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.literal("DirectX")), Inheritance.upcast(?*String, String.literal("DirectX 8")), Inheritance.upcast(?*String, String.literal("Low Level")), Inheritance.upcast(?*String, String.literal("Java Robot")) })[0..] }) });
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("Input Type:") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66208: { Inheritance.clinit(GroupLayout); break :jclinit_N66208 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addComponent", .{ self.jLabel1 }).?, "addPreferredGap", .{ (jclinit_N66287: { Inheritance.clinit(LayoutStyle); break :jclinit_N66287 LayoutStyle.ComponentPlacement; }).RELATED }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, 0, 98, @as(i16, std.math.maxInt(i16)) }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66398: { Inheritance.clinit(GroupLayout); break :jclinit_N66398 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66457: { Inheritance.clinit(GroupLayout); break :jclinit_N66457 GroupLayout.Alignment; }).BASELINE }).?, "addComponent", .{ self.jLabel1 }).?, "addComponent", .{ self.inputAutomationTypeJComboBox, (jclinit_N66498: { Inheritance.clinit(GroupLayout); break :jclinit_N66498 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }), (jclinit_N66514: { Inheritance.clinit(GroupLayout); break :jclinit_N66514 Inheritance.Declaring(GroupLayout, "DEFAULT_SIZE").DEFAULT_SIZE; }), (jclinit_N66530: { Inheritance.clinit(GroupLayout); break :jclinit_N66530 Inheritance.Declaring(GroupLayout, "PREFERRED_SIZE").PREFERRED_SIZE; }) }) }) });
    }
};

