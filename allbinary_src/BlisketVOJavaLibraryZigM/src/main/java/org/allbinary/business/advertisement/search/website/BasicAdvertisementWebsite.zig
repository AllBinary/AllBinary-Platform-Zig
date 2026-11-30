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
// package org.allbinary.business.advertisement.search.website

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AdvertisementWebsiteInterface = @import("org/allbinary/business/advertisement/search/website/AdvertisementWebsiteInterface.zig").AdvertisementWebsiteInterface;

pub const BasicAdvertisementWebsite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite";
    pub const java_interfaces = .{ AdvertisementWebsiteInterface };
    websiteId: ?*String = null,
    // Implements AdvertisementWebsiteInterface

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(websiteId: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(websiteId);
        return this;
    }

    pub fn jinit1(this: *Self, websiteId: ?*String) void {
        _ = &this;
        this.initFields();
        this.websiteId = websiteId;
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.websiteId);
    }
};

