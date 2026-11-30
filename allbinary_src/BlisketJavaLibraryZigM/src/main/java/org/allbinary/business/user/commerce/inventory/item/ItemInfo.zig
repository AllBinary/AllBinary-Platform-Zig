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
// package org.allbinary.business.user.commerce.inventory.item

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const ItemInfo = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.inventory.item.ItemInfo";
    @"type": []?*String = &.{},
    view: []?*String = &.{},
    data: []?*String = &.{},
    creationDate: []?*String = &.{},
    lastModified: []?*String = &.{},

    fn initFields(this: *Self) void {
        this.@"type" = &.{};
        this.view = &.{};
        this.data = &.{};
        this.creationDate = &.{};
        this.lastModified = &.{};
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
        this.initFields();
    }
};

