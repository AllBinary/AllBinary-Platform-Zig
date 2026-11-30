// Generated Code Do Not Modify
// package org.allbinary.business.advertisement

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AdConfiguration = @import("org/allbinary/business/advertisement/AdConfiguration.zig").AdConfiguration;

pub const AppNameLicensingAdConfiguration = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.advertisement.AppNameLicensingAdConfiguration";
    base: AdConfiguration = undefined,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ (allocator.dupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*), Inheritance.upcast(?Object, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*), Inheritance.upcast(?Object, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*) }) catch unreachable) });
        Inheritance.bindOverrides(this);
    }
};

