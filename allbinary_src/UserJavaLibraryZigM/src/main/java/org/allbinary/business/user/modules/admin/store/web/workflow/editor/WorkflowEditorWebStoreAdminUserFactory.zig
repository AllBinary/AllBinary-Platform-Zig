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
// package org.allbinary.business.user.modules.admin.store.web.workflow.editor

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const UserFactoryInterface = @import("org/allbinary/business/user/UserFactoryInterface.zig").UserFactoryInterface;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const WorkflowEditorWebStoreAdminUser = @import("org/allbinary/business/user/modules/admin/store/web/workflow/editor/WorkflowEditorWebStoreAdminUser.zig").WorkflowEditorWebStoreAdminUser;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WorkflowEditorWebStoreAdminUserFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory";
    // Implements UserFactoryInterface
    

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
    pub fn getInstance(self: *Self) ?*UserInterface {
        _ = &self;
        return Inheritance.upcast(?*UserInterface, WorkflowEditorWebStoreAdminUser.create());
    }
    

    // throws Exception
    pub fn getInstance1(self: *Self, hashMap: ?*HashMap) ?*UserInterface {
        _ = &self;
        return Inheritance.upcast(?*UserInterface, Inheritance.callStatic(WorkflowEditorWebStoreAdminUser, "create1", .{ hashMap }));
    }
};

