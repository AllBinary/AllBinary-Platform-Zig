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
// package org.allbinary.input.automation.robot.osgi

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BundleContext = @import("org/osgi/framework/BundleContext.zig").BundleContext;
const InputAutomationRobotServiceInterface = @import("bundle/input/automation/robot/InputAutomationRobotServiceInterface.zig").InputAutomationRobotServiceInterface;
const InputAutomationServiceConsumer = @import("org/allbinary/osgi/service/InputAutomationServiceConsumer.zig").InputAutomationServiceConsumer;
const InputAutomationRobotOSGIServiceVisitor = @import("org/allbinary/input/automation/robot/osgi/InputAutomationRobotOSGIServiceVisitor.zig").InputAutomationRobotOSGIServiceVisitor;

pub const InputAutomationRobotServiceConsumer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer";
    base: InputAutomationServiceConsumer = undefined,
    

    pub fn create1(bundleContext: ?*BundleContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(bundleContext);
        return this;
    }

    pub fn jinit1(this: *Self, bundleContext: ?*BundleContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ @import("java/lang/Class.zig").Class.getName(@as(?*anyopaque, @ptrCast(@constCast(Object.classOf(InputAutomationRobotServiceInterface))))), bundleContext, InputAutomationRobotOSGIServiceVisitor.create() });
        Inheritance.bindOverrides(this);
    }
};

