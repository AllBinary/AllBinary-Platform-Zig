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
// package org.allbinary.data.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const InputStream = @import("java/io/InputStream.zig").InputStream;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Integer = @import("java/lang/Integer.zig").Integer;
const Thread = @import("java/lang/Thread.zig").Thread;
const Exception = @import("java/lang/Exception.zig").Exception;
const ClassLoader = @import("java/lang/ClassLoader.zig").ClassLoader;

//J2SE - J2ME
pub const ResourceUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.resource.ResourceUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    var classLoader: ?Object = null;
    var instance: ?*ResourceUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        classLoader = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
        instance = ResourceUtil.create();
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
    }
    

    pub fn getInstance() ?*ResourceUtil {
        Self.jclinit();
        return Inheritance.upcast(?*ResourceUtil, Inheritance.upcast(?*ResourceUtil, ResourceUtil.instance));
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
    

    pub fn setLoadingPaths(self: *Self, path: ?*String, ext: ?*String) void {
        _ = path;
        _ = ext;
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Inheritance.fieldPointer(CommonStrings.getInstance().?, "NOT_IMPLEMENTED").*, self, String.literal("setLoadingPaths") });
    }
    

    pub fn setClassLoader(self: *Self, classLoader_: ?*ClassLoader) void {
        _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Resource Loader: ") }).?, "append", .{ String.fromBytes(@as(*const Object.Class, @ptrCast(@alignCast(@as(?*anyopaque, @ptrCast(@constCast(Object.of(classLoader_).?.class))).?))).name) }))), self, String.literal("setClassLoader") });
        ResourceUtil.classLoader = Inheritance.upcast(@TypeOf(ResourceUtil.classLoader), classLoader_);
    }
    

    // throws Exception
    pub fn getResourceAsStream(self: *Self, resource: ?*String) ?*InputStream {
        var inputStream: ?*InputStream = Inheritance.upcast(?*InputStream, Inheritance.call(self, "getResourceAsStreamAtStart", .{ resource, 2 }));
        if (Object.isNull(inputStream)) {
            inputStream = Inheritance.upcast(@TypeOf(inputStream), Inheritance.call(self, "getResourceAsStreamAtStart", .{ resource, 1 }));
            if (Object.isNull(inputStream)) {
                { std.debug.print("java.lang.Exception: {s}\n", .{String.text(Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Unable to obtain: ") }).?, "append", .{ resource }))))}); return null; }
            }
        }
        return Inheritance.upcast(?*InputStream, inputStream);
    }
    

    // throws Exception
    pub fn getResourceAsStreamAtStart(self: *Self, resource: ?*String, startIndex: i32) ?*InputStream {
        _ = &self;
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const index: i32 = Inheritance.call(resource.?, "indexOf", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* });
        const resourcePath: ?*String = Inheritance.upcast(?*String, Inheritance.call(resource.?, "substring", .{ index + startIndex }));
        var inputStream: ?*InputStream = Inheritance.upcast(?*InputStream, @import("java/lang/ClassLoader.zig").ClassLoader.of(@as(?*anyopaque, @ptrCast(@constCast(Object.of(resource).?.class)))).?.getResourceAsStream(resourcePath));
        if (!Object.isNull(inputStream)) {
            return Inheritance.upcast(?*InputStream, inputStream);
        }
        const classLoader_: ?*ClassLoader = Inheritance.upcast(?*ClassLoader, Inheritance.cast(?*ClassLoader, ResourceUtil.classLoader));
        inputStream = Inheritance.upcast(@TypeOf(inputStream), Inheritance.call(classLoader_.?, "getResourceAsStream", .{ resourcePath }));
        if (!Object.isNull(inputStream)) {
            return Inheritance.upcast(?*InputStream, inputStream);
        }
        inputStream = Inheritance.upcast(@TypeOf(inputStream), Inheritance.call(Inheritance.call(Thread.currentThread().?, "getContextClassLoader", .{  }).?, "getResourceAsStream", .{ resourcePath }));
        if (!Object.isNull(inputStream)) {
            return Inheritance.upcast(?*InputStream, inputStream);
        }
        return Inheritance.upcast(?*InputStream, inputStream);
    }
    

    pub fn addResource(self: *Self, resource: ?*String, value: ?*Integer) void {
        _ = resource;
        _ = value;
        _ = &self;
    }
};

