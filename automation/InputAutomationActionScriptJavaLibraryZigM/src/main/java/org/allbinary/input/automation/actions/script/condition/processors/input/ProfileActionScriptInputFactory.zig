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
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const Node = @import("org/w3c/dom/Node.zig").Node;
const KeyboardActionScriptInput = @import("org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInput.zig").KeyboardActionScriptInput;
const KeyboardActionScriptInputData = @import("org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputData.zig").KeyboardActionScriptInputData;
const MouseActionScriptInput = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInput.zig").MouseActionScriptInput;
const MouseActionScriptInputData = @import("org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputData.zig").MouseActionScriptInputData;
const ProfileActionScriptInputInterface = @import("org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface.zig").ProfileActionScriptInputInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ProfileActionScriptInputFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory";
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    // throws Exception
    pub fn getInstance(node: ?*Node) ?*ProfileActionScriptInputInterface {
        var profileActionScriptInputInterface: ?*ProfileActionScriptInputInterface = null;
        if (!Object.isNull(Inheritance.callStatic(DomSearchHelper, "getNodeNoThrow", .{ (jclinit_N65748: { Inheritance.clinit(KeyboardActionScriptInputData); break :jclinit_N65748 Inheritance.Declaring(KeyboardActionScriptInputData, "NAME").NAME; }), node.?.getChildNodes() }))) {
            profileActionScriptInputInterface = Inheritance.upcast(@TypeOf(profileActionScriptInputInterface), Inheritance.callStatic(KeyboardActionScriptInput, "create1", .{ node }));
        } else if (!Object.isNull(Inheritance.callStatic(DomSearchHelper, "getNodeNoThrow", .{ (jclinit_N65810: { Inheritance.clinit(MouseActionScriptInputData); break :jclinit_N65810 Inheritance.Declaring(MouseActionScriptInputData, "NAME").NAME; }), node.?.getChildNodes() }))) {
            profileActionScriptInputInterface = Inheritance.upcast(@TypeOf(profileActionScriptInputInterface), Inheritance.callStatic(MouseActionScriptInput, "create1", .{ node }));
        } else {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Such ActionScript Input") }; break :exception error.Exception; }});
        }
        return Inheritance.upcast(?*ProfileActionScriptInputInterface, profileActionScriptInputInterface);
    }
};

