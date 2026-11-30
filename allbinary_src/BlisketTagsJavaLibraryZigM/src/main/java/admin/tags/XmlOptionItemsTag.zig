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
// package admin.tags

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const XmlOptionItemsHelperFactory = @import("admin/taghelpers/XmlOptionItemsHelperFactory.zig").XmlOptionItemsHelperFactory;
const XmlOptionItemsRequestHelperFactory = @import("admin/taghelpers/XmlOptionItemsRequestHelperFactory.zig").XmlOptionItemsRequestHelperFactory;
const TableTag = @import("admin/tags/TableTag.zig").TableTag;

pub const XmlOptionItemsTag = struct {
    const Self = @This();
    pub const java_name = "admin.tags.XmlOptionItemsTag";
    base: TableTag = undefined,
    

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
        _ = Inheritance.call(this, "setTagHelperFactory", .{ XmlOptionItemsHelperFactory.create() });
        _ = Inheritance.call(this, "setTagRequestHelperFactory", .{ XmlOptionItemsRequestHelperFactory.create() });
        Inheritance.bindOverrides(this);
    }
};

