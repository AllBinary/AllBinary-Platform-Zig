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
// package org.allbinary.logic.io.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;
const FileFilter = @import("java/io/FileFilter.zig").FileFilter;
const FilenameFilter = @import("java/io/FilenameFilter.zig").FilenameFilter;
const IOException = @import("java/io/IOException.zig").IOException;
const URI = @import("java/net/URI.zig").URI;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AbFileInterface = @import("org/allbinary/logic/io/file/AbFileInterface.zig").AbFileInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AbFile = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.AbFile";
    pub const java_virtual = true;
    pub const java_interfaces = .{ AbFileInterface };
    jdynamic: ?Object = null,
    file: ?*File = null,
    // Implements AbFileInterface
    pub var NULL_FILE: ?*AbFile = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_FILE = Inheritance.upcast(?*AbFile, Inheritance.callStatic(AbFile, "createAbFileFromRawPath", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }));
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
        _ = this;
        
    }
    

    // throws Exception
    pub fn createAbFileWithChild(file: ?*AbFile, childPathName: ?*String) ?*AbFile {
        Self.jclinit();
        return Inheritance.callStatic(AbFile, "create1", .{ Inheritance.callStatic(File, "create2", .{ Inheritance.call(file.?, "getFile", .{  }), childPathName }) });
    }
    

    // throws Exception
    pub fn createAbFile(filePath: ?*String) ?*AbFile {
        Self.jclinit();
        return Inheritance.callStatic(AbFile, "create1", .{ Inheritance.callStatic(File, "create1", .{ Inheritance.callStatic(AbPath, "create2", .{ filePath, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }).toFileSystemString() }) });
    }
    

    // throws Exception
    pub fn createAbFilePathAndName(filePath: ?*String, fileName: ?*String) ?*AbFile {
        Self.jclinit();
        return Inheritance.callStatic(AbFile, "create1", .{ Inheritance.callStatic(File, "create2", .{ Inheritance.callStatic(AbPath, "create2", .{ filePath, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* }).toFileSystemString(), fileName }) });
    }
    

    pub fn createAbFileFromAbPath(abPath: ?*AbPath) ?*AbFile {
        Self.jclinit();
        return Inheritance.callStatic(AbFile, "create1", .{ Inheritance.callStatic(File, "create1", .{ Inheritance.call(abPath.?, "toFileSystemString", .{  }) }) });
    }
    

    pub fn createAbFileFromRawPath(filePath: ?*String) ?*AbFile {
        Self.jclinit();
        return Inheritance.callStatic(AbFile, "create1", .{ Inheritance.callStatic(File, "create1", .{ filePath }) });
    }
    

    pub fn create1(file: ?*File) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(file);
        return this;
    }

    pub fn jinit1(this: *Self, file: ?*File) void {
        _ = &this;
        this.initFields();
        this.file = file;
    }
    

    pub fn getFile(self: *Self) ?*File {
        return Inheritance.upcast(?*File, self.file);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.file.?, "getName", .{  }));
    }
    

    pub fn getParent(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.file.?, "getParent", .{  }));
    }
    

    pub fn getParentFile(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call(self.file.?, "getParentFile", .{  })));
    }
    

    pub fn getPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.file.?, "getPath", .{  }));
    }
    

    pub fn isAbsolute(self: *Self) bool {
        return Inheritance.call(self.file.?, "isAbsolute", .{  });
    }
    

    pub fn getAbsolutePath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.file.?, "getAbsolutePath", .{  }));
    }
    

    pub fn getAbsoluteFile(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call(self.file.?, "getAbsoluteFile", .{  })));
    }
    

    // throws IOException
    pub fn getCanonicalPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(self.file.?, "getCanonicalPath", .{  }));
    }
    

    // throws IOException
    pub fn getCanonicalFile(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.call(self.file.?, "getCanonicalFile", .{  })));
    }
    

    pub fn toURI(self: *Self) ?*URI {
        return Inheritance.upcast(?*URI, Inheritance.call(self.file.?, "toURI", .{  }));
    }
    

    pub fn canRead(self: *Self) bool {
        return Inheritance.call(self.file.?, "canRead", .{  });
    }
    

    pub fn canWrite(self: *Self) bool {
        return Inheritance.call(self.file.?, "canWrite", .{  });
    }
    

    pub fn exists(self: *Self) bool {
        return Inheritance.call(self.file.?, "exists", .{  });
    }
    

    pub fn isDirectory(self: *Self) bool {
        return Inheritance.call(self.file.?, "isDirectory", .{  });
    }
    

    pub fn isFile(self: *Self) bool {
        return Inheritance.call(self.file.?, "isFile", .{  });
    }
    

    pub fn isHidden(self: *Self) bool {
        return Inheritance.call(self.file.?, "isHidden", .{  });
    }
    

    pub fn lastModified(self: *Self) i64 {
        return Inheritance.call(self.file.?, "lastModified", .{  });
    }
    

    pub fn length(self: *Self) i64 {
        return Inheritance.number(i64, Inheritance.call(self.file.?, "length", .{  }));
    }
    

    // throws IOException
    pub fn createNewFile(self: *Self) bool {
        return Inheritance.call(self.file.?, "createNewFile", .{  });
    }
    

    // throws IOException
    pub fn delete(self: *Self) bool {
        return Inheritance.call(self.file.?, "delete", .{  });
    }
    

    pub fn deleteOnExit(self: *Self) void {
        _ = Inheritance.call(self.file.?, "deleteOnExit", .{  });
    }
    

    pub fn list(self: *Self) []?*String {
        return Inheritance.call(self.file.?, "list", .{  });
    }
    

    pub fn listWithFilter(self: *Self, filter: ?*FilenameFilter) []?*String {
        return Inheritance.call(self.file.?, "list", .{ filter });
    }
    

    pub fn listFiles(self: *Self) []?Object {
        return Inheritance.cast([]?Object, Inheritance.call(self.file.?, "listFiles", .{  }));
    }
    

    pub fn listFilesFileNameFilter(self: *Self, filter: ?*FilenameFilter) []?Object {
        return Inheritance.cast([]?Object, Inheritance.call(self.file.?, "listFiles", .{ filter }));
    }
    

    pub fn listFilesFileFilter(self: *Self, filter: ?*FileFilter) []?Object {
        return Inheritance.cast([]?Object, Inheritance.call(self.file.?, "listFiles", .{ filter }));
    }
    

    pub fn mkdir(self: *Self) bool {
        return Inheritance.call(self.file.?, "mkdir", .{  });
    }
    

    pub fn mkdirs(self: *Self) bool {
        return Inheritance.call(self.file.?, "mkdirs", .{  });
    }
    

    pub fn renameTo(self: *Self, dest: ?*AbFile) bool {
        return Inheritance.call(self.file.?, "renameTo", .{ Inheritance.call(dest.?, "getFile", .{  }) });
    }
    

    pub fn setLastModified(self: *Self, time: i64) bool {
        return Inheritance.call(self.file.?, "setLastModified", .{ time });
    }
    

    pub fn setReadOnly(self: *Self) bool {
        return Inheritance.call(self.file.?, "setReadOnly", .{  });
    }
    

    pub fn setWritable2(self: *Self, writable: bool, ownerOnly: bool) bool {
        return Inheritance.call(self.file.?, "setExecutable", .{ writable, ownerOnly });
    }
    

    pub fn setWritable(self: *Self, writable: bool) bool {
        return Inheritance.call(self.file.?, "setWritable", .{ writable });
    }
    

    pub fn setReadable2(self: *Self, readable: bool, ownerOnly: bool) bool {
        return Inheritance.call(self.file.?, "setReadable", .{ readable, ownerOnly });
    }
    

    pub fn setReadable(self: *Self, readable: bool) bool {
        return Inheritance.call(self.file.?, "setReadable", .{ readable });
    }
    

    pub fn setExecutable2(self: *Self, executable: bool, ownerOnly: bool) bool {
        return Inheritance.call(self.file.?, "setExecutable", .{ executable, ownerOnly });
    }
    

    pub fn setExecutable(self: *Self, executable: bool) bool {
        return Inheritance.call(self.file.?, "setExecutable", .{ executable });
    }
    

    pub fn canExecute(self: *Self) bool {
        return Inheritance.call(self.file.?, "canExecute", .{  });
    }
    

    pub fn getTotalSpace(self: *Self) i64 {
        return Inheritance.call(self.file.?, "getTotalSpace", .{  });
    }
    

    pub fn getFreeSpace(self: *Self) i64 {
        return Inheritance.call(self.file.?, "getFreeSpace", .{  });
    }
    

    pub fn getUsableSpace(self: *Self) i64 {
        return Inheritance.call(self.file.?, "getUsableSpace", .{  });
    }
    

    pub fn compareTo(self: *Self, pathname: ?*File) i32 {
        return Inheritance.call(self.file.?, "compareTo", .{ pathname });
    }
    

    pub fn equals(self: *Self, obj: ?Object) bool {
        return Inheritance.call(TsUtil.getInstance().?, "equalsNotstring", .{ self.file, obj });
    }
    

    pub fn hashCode(self: *Self) i32 {
        return Object.hashCode(Object.of(self.file));
    }
    

    pub fn toString(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Object.toString(Object.of(self.file)));
    }
};

