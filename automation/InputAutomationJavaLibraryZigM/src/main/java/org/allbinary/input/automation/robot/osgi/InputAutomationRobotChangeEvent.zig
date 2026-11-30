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
const InputAutomationRobotInterfaceWrapper = @import("org/allbinary/input/automation/robot/osgi/InputAutomationRobotInterfaceWrapper.zig").InputAutomationRobotInterfaceWrapper;

pub const InputAutomationRobotChangeEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent";
    inputAutomationRobotInterfaceWrapper: ?*InputAutomationRobotInterfaceWrapper = null,

    fn initFields(this: *Self) void {
        this.inputAutomationRobotInterfaceWrapper = null;
    }
    

    pub fn create1(inputAutomationRobotInterfaceWrapper: ?*InputAutomationRobotInterfaceWrapper) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(inputAutomationRobotInterfaceWrapper);
        return this;
    }

    pub fn jinit1(this: *Self, inputAutomationRobotInterfaceWrapper: ?*InputAutomationRobotInterfaceWrapper) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setInputAutomationRobotInterfaceWrapper", .{ inputAutomationRobotInterfaceWrapper });
    }
    

    pub fn getInputAutomationRobotInterfaceWrapper(self: *Self) ?*InputAutomationRobotInterfaceWrapper {
        return Inheritance.upcast(?*InputAutomationRobotInterfaceWrapper, self.inputAutomationRobotInterfaceWrapper);
    }
    

    pub fn setInputAutomationRobotInterfaceWrapper(self: *Self, inputAutomationRobotInterfaceWrapper: ?*InputAutomationRobotInterfaceWrapper) void {
        self.inputAutomationRobotInterfaceWrapper = inputAutomationRobotInterfaceWrapper;
    }
};

