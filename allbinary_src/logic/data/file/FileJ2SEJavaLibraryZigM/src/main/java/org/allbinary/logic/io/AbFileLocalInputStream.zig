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
// package org.allbinary.logic.io

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const FileNotFoundException = @import("java/io/FileNotFoundException.zig").FileNotFoundException;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const AbFileNativeUtil = @import("org/allbinary/logic/io/file/AbFileNativeUtil.zig").AbFileNativeUtil;
const AbFileInputStream = @import("org/allbinary/logic/io/AbFileInputStream.zig").AbFileInputStream;

pub const AbFileLocalInputStream = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.AbFileLocalInputStream";
    base: AbFileInputStream = undefined,
    

    pub fn create1(file: ?*AbFile) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(file);
        return this;
    }

    pub fn jinit1(this: *Self, file: ?*AbFile) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ Inheritance.receiverOf(Inheritance.callStatic(AbFileNativeUtil, "get", .{ file }).?, "getPath").getPath() });
        Inheritance.bindOverrides(this);
    }
};

