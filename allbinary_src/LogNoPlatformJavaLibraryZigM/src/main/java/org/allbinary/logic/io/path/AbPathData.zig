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
// package org.allbinary.logic.io.path

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FilePathData = @import("org/allbinary/logic/io/file/FilePathData.zig").FilePathData;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;

pub const AbPathData = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.path.AbPathData";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    EXTENSION_SEP: ?*String = null,
    SEPARATORCHAR: u16 = 0,
    SEPARATOR: ?*String = null,
    var instance: ?*AbPathData = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AbPathData.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.EXTENSION_SEP = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonSeps.getInstance().?, "PERIOD").*);
        this.SEPARATORCHAR = '/';
        this.SEPARATOR = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonSeps.getInstance().?, "FORWARD_SLASH").*);
    }
    

    pub fn getInstance() ?*AbPathData {
        Self.jclinit();
        return Inheritance.upcast(?*AbPathData, Inheritance.upcast(?*AbPathData, AbPathData.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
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
    

    pub fn getExtensionIndex(self: *Self, filePath: ?*String) i32 {
        const indexOfFileExtensionDelmiter: i32 = Inheritance.call(filePath.?, "lastIndexOf", .{ self.EXTENSION_SEP });
        const indexOfLatDelimiter: i32 = Inheritance.call(filePath.?, "lastIndexOf", .{ self.SEPARATORCHAR });
        if (indexOfFileExtensionDelmiter < 0) {
            return -1;
        }
        if (indexOfFileExtensionDelmiter < indexOfLatDelimiter) {
            return -1;
        }
        return indexOfFileExtensionDelmiter;
    }
    

    pub fn getExtensionWithDot(self: *Self, filePath: ?*String) ?*String {
        const indexOfFileExtensionDelmiter: i32 = Inheritance.call(self, "getExtensionIndex", .{ filePath });
        var extension: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = Inheritance.upcast(@TypeOf(extension), Inheritance.call(filePath.?, "substring", .{ indexOfFileExtensionDelmiter }));
        }
        return Inheritance.upcast(?*String, extension);
    }
    

    pub fn getExtension(self: *Self, filePath: ?*String) ?*String {
        const indexOfFileExtensionDelmiter: i32 = Inheritance.call(self, "getExtensionIndex", .{ filePath });
        var extension: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = Inheritance.upcast(@TypeOf(extension), Inheritance.call(filePath.?, "substring", .{ indexOfFileExtensionDelmiter + 1 }));
        }
        return Inheritance.upcast(?*String, extension);
    }
    

    pub fn getNameFromPath(self: *Self, path: ?*String) ?*String {
        var endIndex: i32 = Inheritance.call(path.?, "lastIndexOf", .{ self.SEPARATORCHAR });
        if (endIndex < 0) {
            endIndex = Inheritance.call(path.?, "lastIndexOf", .{ FilePathData.getInstance().?.SEPARATORCHAR });
        }
        if (endIndex < 0) {
            return Inheritance.upcast(?*String, path);
        }
        if (Inheritance.call(path.?, "length", .{  }) == endIndex + 1) {
            const categoryName: ?*String = Inheritance.upcast(?*String, path.?.substring2(0, endIndex));
            return Inheritance.upcast(?*String, Inheritance.call(self, "getNameFromPath", .{ categoryName }));
        } else {
            const categoryName: ?*String = Inheritance.upcast(?*String, Inheritance.call(path.?, "substring", .{ endIndex + 1 }));
            return Inheritance.upcast(?*String, categoryName);
        }
    }
    

    pub fn removeNameFromPath(self: *Self, path: ?*String) ?*String {
        var endIndex: i32 = Inheritance.call(path.?, "lastIndexOf", .{ self.SEPARATORCHAR });
        if (endIndex < 0) {
            endIndex = Inheritance.call(path.?, "lastIndexOf", .{ FilePathData.getInstance().?.SEPARATORCHAR });
        }
        if (endIndex < 0) {
            return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
        }
        if (Inheritance.call(path.?, "length", .{  }) == endIndex + 1) {
            return Inheritance.upcast(?*String, Inheritance.call(self, "removeNameFromPath", .{ path.?.substring2(0, endIndex - 1) }));
        } else {
            const pathWithoutName: ?*String = Inheritance.upcast(?*String, path.?.substring2(0, endIndex));
            return Inheritance.upcast(?*String, pathWithoutName);
        }
    }
};

