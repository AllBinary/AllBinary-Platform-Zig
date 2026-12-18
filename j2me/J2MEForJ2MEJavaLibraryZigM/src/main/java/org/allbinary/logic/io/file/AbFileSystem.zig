// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.io.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputStream = @import("java/io/InputStream.zig").InputStream;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Exception = @import("java/lang/Exception.zig").Exception;

//J2MEForJ2ME
pub const AbFileSystem = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.AbFileSystem";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    var instance: ?*AbFileSystem = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AbFileSystem.create();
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
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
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
    

    pub fn getInstance() ?*AbFileSystem {
        Self.jclinit();
        return Inheritance.upcast(?*AbFileSystem, Inheritance.upcast(?*AbFileSystem, AbFileSystem.instance));
    }
    

    pub fn isDirectoryOrFile(self: *Self, path: ?*String) bool {
        _ = path;
        _ = &self;
        return false;
    }
    

    pub fn isDirectory(self: *Self, path: ?*String) bool {
        _ = path;
        _ = &self;
        return false;
    }
    

    pub fn getFilesAsStringArrayForPath(self: *Self, currentDirPath: ?*String) []?*String {
        _ = currentDirPath;
        _ = &self;
        return Inheritance.call(StringUtil.getInstance().?, "getArrayInstance", .{  });
    }
    

    pub fn readAsString(self: *Self, fileName: ?*String) ?*String {
        const bytes: []i8 = array_N66181: { const array_N66181_array = Inheritance.allocateArray(i8, @intCast(1000000)) catch unreachable; @memset(array_N66181_array, 0); break :array_N66181 array_N66181_array; };
        return Inheritance.upcast(?*String, Inheritance.call(self, "readAsString", .{ fileName, bytes }));
    }
    

    pub fn readAsString2(self: *Self, fileName: ?*String, bytes: []i8) ?*String {
        _ = fileName;
        _ = bytes;
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
    

    pub fn close(self: *Self, closeable: ?Object) bool {
        _ = &self;
        { // try
            if (!Object.isNull(closeable)) {
                const inputStream: ?*InputStream = Inheritance.upcast(?*InputStream, (Inheritance.cast(?*InputStream, closeable)));
                _ = Inheritance.call(inputStream.?, "close", .{  });
            }
            return true;
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "CLOSE").*, e });
//             return false;
    }
};

