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
// package org.allbinary.input.automation.module.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const GroupLayout = @import("javax/swing/GroupLayout.zig").GroupLayout;
// const JLabel = @import("javax/swing/JLabel.zig").JLabel;
// const JPanel = @import("javax/swing/JPanel.zig").JPanel;
const Short = @import("java/lang/Short.zig").Short;

pub const BlankModuleConfigurationJPanel = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel";
    base: JPanel = undefined,
    jLabel1: ?*JLabel = null,

    fn initFields(this: *Self) void {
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
    

    pub fn initComponents(self: *Self) void {
        self.jLabel1 = JLabel.create();
        _ = Inheritance.call(self.jLabel1.?, "setText", .{ String.literal("No Configuration Available") });
        const layout: ?*GroupLayout = Inheritance.callStatic(GroupLayout, "create1", .{ self });
        _ = Inheritance.call(self, "setLayout", .{ layout });
        _ = Inheritance.call(layout.?, "setHorizontalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N65893: { Inheritance.clinit(GroupLayout); break :jclinit_N65893 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ (jclinit_N65921: { Inheritance.clinit(GroupLayout); break :jclinit_N65921 GroupLayout.Alignment; }).TRAILING, Inheritance.call(Inheritance.call(Inheritance.call(layout.?.createSequentialGroup().?, "addContainerGap", .{ 231, @as(i16, std.math.maxInt(i16)) }).?, "addComponent", .{ self.jLabel1 }).?, "addGap", .{ 225, 225, 225 }) }) });
        _ = Inheritance.call(layout.?, "setVerticalGroup", .{ Inheritance.call(Inheritance.call(layout.?, "createParallelGroup", .{ (jclinit_N66083: { Inheritance.clinit(GroupLayout); break :jclinit_N66083 GroupLayout.Alignment; }).LEADING }).?, "addGroup", .{ Inheritance.call(Inheritance.call(Inheritance.receiverOf(layout.?.createSequentialGroup().?, "addContainerGap").addContainerGap().?, "addComponent", .{ self.jLabel1 }).?, "addContainerGap", .{ 362, @as(i16, std.math.maxInt(i16)) }) }) });
    }
};

