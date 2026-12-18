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
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const AbFileInputStream = @import("org/allbinary/logic/io/AbFileInputStream.zig").AbFileInputStream;
const AbFileOutputStream = @import("org/allbinary/logic/io/AbFileOutputStream.zig").AbFileOutputStream;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const FileStreamFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.FileStreamFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var SINGLETON: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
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
    

    pub fn getInstance() ?*FileStreamFactory {
        Self.jclinit();
        if (Object.same(FileStreamFactory.SINGLETON, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            FileStreamFactory.SINGLETON = Inheritance.upcast(@TypeOf(FileStreamFactory.SINGLETON), FileStreamFactory.create());
        }
        return Inheritance.upcast(?*FileStreamFactory, Inheritance.upcast(?*FileStreamFactory, Inheritance.cast(?*FileStreamFactory, FileStreamFactory.SINGLETON)));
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
    }
    

    // throws Exception
    pub fn getFileInputStreamInstance(self: *Self, path: ?*String, fileName: ?*String) ?*AbFileInputStream {
        _ = &self;
        const FILEABPATH: ?*AbPath = Inheritance.callStatic(AbPath, "create2", .{ path, fileName });
        const file: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFileFromAbPath", .{ FILEABPATH }));
        return Inheritance.upcast(?*AbFileInputStream, Inheritance.callStatic(AbFileInputStream, "createFromAbFile", .{ file }));
    }
    

    // throws Exception
    pub fn getFileOutputStreamInstance(self: *Self, path: ?*String, fileName: ?*String) ?*AbFileOutputStream {
        _ = &self;
        const FILEABPATH: ?*AbPath = Inheritance.callStatic(AbPath, "create2", .{ path, fileName });
        const file: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFileFromAbPath", .{ FILEABPATH }));
        if (Inheritance.call(file.?, "exists", .{  })) {
            _ = Inheritance.call(file.?, "delete", .{  });
            _ = Inheritance.call(file.?, "createNewFile", .{  });
        }
        return Inheritance.upcast(?*AbFileOutputStream, Inheritance.callStatic(AbFileOutputStream, "createFromAbFile", .{ file }));
    }
    

    // throws Exception
    pub fn delete(self: *Self, path: ?*String, fileName: ?*String) void {
        _ = &self;
        const FILEABPATH: ?*AbPath = Inheritance.callStatic(AbPath, "create2", .{ path, fileName });
        const file: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFileFromAbPath", .{ FILEABPATH }));
        _ = Inheritance.call(file.?, "delete", .{  });
    }
};

