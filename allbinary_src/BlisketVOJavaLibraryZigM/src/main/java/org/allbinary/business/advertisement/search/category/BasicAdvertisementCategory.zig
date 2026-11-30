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
// package org.allbinary.business.advertisement.search.category

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AdvertisementCategoryInterface = @import("org/allbinary/business/advertisement/search/category/AdvertisementCategoryInterface.zig").AdvertisementCategoryInterface;

pub const BasicAdvertisementCategory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory";
    pub const java_interfaces = .{ AdvertisementCategoryInterface };
    categoryId: ?*String = null,
    // Implements AdvertisementCategoryInterface

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(categoryId: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(categoryId);
        return this;
    }

    pub fn jinit1(this: *Self, categoryId: ?*String) void {
        _ = &this;
        this.initFields();
        this.categoryId = categoryId;
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.categoryId);
    }
};

