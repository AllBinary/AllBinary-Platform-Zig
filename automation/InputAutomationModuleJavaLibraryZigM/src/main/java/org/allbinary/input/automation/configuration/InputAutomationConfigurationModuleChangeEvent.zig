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
// package org.allbinary.input.automation.configuration

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputAutomationModuleConfiguration = @import("org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration.zig").InputAutomationModuleConfiguration;

pub const InputAutomationConfigurationModuleChangeEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent";
    inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration = null,

    fn initFields(this: *Self) void {
        this.inputAutomationModuleConfiguration = null;
    }
    

    pub fn create1(inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(inputAutomationModuleConfiguration);
        return this;
    }

    pub fn jinit1(this: *Self, inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "setInputAutomationModuleConfiguration", .{ inputAutomationModuleConfiguration });
    }
    

    pub fn getInputAutomationModuleConfiguration(self: *Self) ?*InputAutomationModuleConfiguration {
        return Inheritance.upcast(?*InputAutomationModuleConfiguration, self.inputAutomationModuleConfiguration);
    }
    

    pub fn setInputAutomationModuleConfiguration(self: *Self, inputAutomationModuleConfiguration: ?*InputAutomationModuleConfiguration) void {
        self.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration;
    }
};

