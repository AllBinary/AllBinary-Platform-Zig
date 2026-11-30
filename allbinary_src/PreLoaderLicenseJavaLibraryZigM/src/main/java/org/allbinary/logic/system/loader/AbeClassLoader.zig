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
// package org.allbinary.logic.system.loader

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FileInputStream = @import("java/io/FileInputStream.zig").FileInputStream;
const IOException = @import("java/io/IOException.zig").IOException;
const Map = @import("java/util/Map.zig").Map;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogBuffer = @import("org/allbinary/logic/communication/log/LogBuffer.zig").LogBuffer;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StreamUtil = @import("org/allbinary/logic/io/StreamUtil.zig").StreamUtil;
const AbPathData = @import("org/allbinary/logic/io/path/AbPathData.zig").AbPathData;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AbCryptUtil = @import("org/allbinary/logic/system/security/AbCryptUtil.zig").AbCryptUtil;
const URLGLOBALS = @import("org/allbinary/globals/URLGLOBALS.zig").URLGLOBALS;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;
const ClassLoader = @import("java/lang/ClassLoader.zig").ClassLoader;
const Class = @import("java/lang/Class.zig").Class;

pub const AbeClassLoader = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.loader.AbeClassLoader";
    base: ClassLoader = undefined,
    logUtil: ?*LogUtil = null,
    abCryptUtil: ?*AbCryptUtil = null,
    LOAD_CLASS: ?*String = null,
    ENCRYPTED_EXTENSION: ?*String = null,
    key: ?*String = null,
    var classes: ?*Map = null;
    var PATH: ?*String = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        classes = Inheritance.upcast(?*Map, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(ClassLoader);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.abCryptUtil = Inheritance.upcast(?*AbCryptUtil, AbCryptUtil.getInstance());
        this.LOAD_CLASS = String.literal("loadClass");
        this.ENCRYPTED_EXTENSION = Inheritance.upcast(?*String, String.plus(Inheritance.fieldPointer(AbPathData.getInstance().?, "EXTENSION_SEP").*, String.literal("abc")));
        
    }
    

    pub fn create2(parent: ?*ClassLoader, key: ?*String) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(parent, key);
        return this;
    }

    pub fn jinit2(this: *Self, parent: ?*ClassLoader, key: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ parent });
        this.initFields();
        this.key = key;
        AbeClassLoader.PATH = Inheritance.upcast(@TypeOf(AbeClassLoader.PATH), String.plus(URLGLOBALS.getWebappPath(), String.literal("WEB-INF/classes/")));
        Inheritance.bindOverrides(this);
    }
    

    pub fn findLoadedClass1(self: *Self, name: ?*String) ?*anyopaque {
        _ = &self;
        return Inheritance.upcast(?*anyopaque, Inheritance.upcast(?*anyopaque, Inheritance.cast(?*anyopaque, Inheritance.call(AbeClassLoader.classes.?, "get", .{ name }))));
    }
    

    // throws ClassNotFoundException
    pub fn loadClass(self: *Self, name: ?*String) ?*anyopaque {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        return Inheritance.upcast(?*anyopaque, Inheritance.call(self, "loadClass", .{ name, false }));
    }
    

    // throws ClassNotFoundException
    pub fn loadClass2(self: *Self, name: ?*String, resolve: bool) ?*anyopaque {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var loadedWith: ?*String = String.literal("findLoadedClass1");
        const logBuffer: ?*LogBuffer = LogBuffer.create();
        { // try
            var myClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, Inheritance.call(self, "findLoadedClass1", .{ name }));
            if (Object.isNull(myClass)) {
                { // try
                    loadedWith = String.literal("super.loadClass");
                    const normalClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, Inheritance.callSuper(&self.base, "loadClass", .{ name, resolve }));
                    if (!Object.isNull(normalClass)) {
                        return Inheritance.upcast(?*anyopaque, normalClass);
                    }
                }
                // catch (ClassNotFoundException e):
//                     _ = Inheritance.call(logBuffer.?, "add", .{ Inheritance.callStatic(LogFactory, "getInstance", .{ String.plus(String.plus(String.plus(String.literal("Failed to Load Class: "), name), String.literal("\nwith: ")), loadedWith), self, self.LOAD_CLASS, e }) });
                // catch (Exception e):
//                     _ = Inheritance.call(logBuffer.?, "add", .{ Inheritance.callStatic(LogFactory, "getInstance", .{ String.plus(String.plus(String.plus(String.literal("Failed to Load Class: "), name), String.literal("\nwith: ")), loadedWith), self, self.LOAD_CLASS, e }) });
                // catch (NoClassDefFoundError e):
//                     _ = Inheritance.call(logBuffer.?, "add", .{ Inheritance.callStatic(LogFactory, "getInstanceF", .{ String.plus(String.plus(String.plus(String.literal("NoClassDefFoundError Failed Loaded Class: "), name), String.literal("\nwith: ")), loadedWith), self, self.LOAD_CLASS }) });
                const classBytes: []i8 = Inheritance.call(self, "loadClassBytesFromFile", .{ name });
                if (Object.isNull(classBytes)) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.plus(String.plus(String.literal("My Bytes not loaded for: "), name), String.literal("\nwith: ")), String.literal("loadClassBytes")) }; break :exception error.ClassNotFoundException; }});
                }
                myClass = Inheritance.upcast(@TypeOf(myClass), Inheritance.call(self, "defineClass", .{ name, classBytes, 0, @as(i32, @intCast(classBytes.len)) }));
                if (Object.isNull(myClass)) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.plus(String.plus(String.literal("My Class Not Defineable for: "), name), String.literal("\nwith: ")), String.literal("loadClassBytes")) }; break :exception error.ClassNotFoundException; }});
                }
                _ = Inheritance.call(AbeClassLoader.classes.?, "put", .{ name, myClass });
            } else {
                _ = Inheritance.call(logBuffer.?, "add", .{ Inheritance.callStatic(LogFactory, "getInstanceF", .{ String.plus(String.plus(String.plus(String.literal("Already Loaded: "), name), String.literal("\nwith: ")), loadedWith), self, self.LOAD_CLASS }) });
            }
            _ = Inheritance.call(self, "resolveClass", .{ myClass });
            return Inheritance.upcast(?*anyopaque, myClass);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67906: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67906 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADERERROR").* })) {
//                 _ = logBuffer.?.logAll();
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.plus(String.plus(String.plus(String.literal("Failure loading: "), name), String.literal("\nwith: ")), loadedWith), self, self.LOAD_CLASS, e });
//             }
//             return null;
    }
    

    pub fn loadClassBytesFromFile(self: *Self, name: ?*String) []i8 {
        var in: ?*FileInputStream = null;
        var cname: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        { // try
            cname = Inheritance.upcast(@TypeOf(cname), String.plus(String.plus(AbeClassLoader.PATH, Inheritance.call(name.?, "replace", .{ '.', Inheritance.fieldPointer(AbPathData.getInstance().?, "SEPARATORCHAR").* })), self.ENCRYPTED_EXTENSION));
            in = Inheritance.callStatic(FileInputStream, "create1", .{ cname });
            const decrypted: []i8 = Inheritance.call(self.abCryptUtil.?, "decrypt", .{ in, self.key });
            return decrypted;
        }
        // catch (IOException e):
//             if (Inheritance.call((jclinit_N68524: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68524 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.plus(String.plus(String.plus(String.literal("(Before LogBuffer Output) Failure loading Encrypted: "), name), String.literal(" File: ")), cname), String.literal("AbeClassLoader"), String.literal("loadClassBytes"), e });
//             }
//             _ = Inheritance.call(StreamUtil.getInstance().?, "close", .{ in });
        // catch (Exception e):
//             const loadedWith: ?*String = String.literal("loadClassBytes"); _ = loadedWith;
//             if (Inheritance.call((jclinit_N68772: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68772 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.plus(String.plus(String.plus(String.plus(String.plus(String.literal("(Before LogBuffer Output) Failed to Loaded Class: "), name), String.literal(" File: ")), cname), String.literal("\nwith: ")), loadedWith), self, String.literal("loadClassBytes"), e });
//             }
        // catch (NoClassDefFoundError e):
//             const loadedWith: ?*String = String.literal("loadClassBytes"); _ = loadedWith;
//             if (Inheritance.call((jclinit_N69002: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69002 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.plus(String.plus(String.literal("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: "), name), String.literal(" File: ")), cname), String.literal("\nwith: ")), loadedWith), self, String.literal("loadClassBytes") });
//             }
        return &.{};
    }
    

    // throws ClassNotFoundException
    pub fn oldLoadClass(self: *Self, name: ?*String, resolve: bool) ?*anyopaque {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        var loadedWith: ?*String = String.literal("findLoadedClass1");
        { // try
            var myClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, Inheritance.call(self, "findLoadedClass1", .{ name }));
            if (Object.isNull(myClass)) {
                { // try
                    loadedWith = String.literal("super.loadClass");
                    const normalClass: ?*anyopaque = Inheritance.upcast(?*anyopaque, Inheritance.callSuper(&self.base, "loadClass", .{ name, resolve }));
                    if (!Object.isNull(normalClass)) {
                        return Inheritance.upcast(?*anyopaque, normalClass);
                    }
                }
                // catch (ClassNotFoundException e):
//                     if (Inheritance.call((jclinit_N69647: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69647 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADER").* })) {
//                         _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("Failed Loaded Class: "), name), String.literal(" with: ")), loadedWith), self, self.LOAD_CLASS });
//                     }
                // catch (Exception e):
//                     if (Inheritance.call((jclinit_N69816: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69816 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADER").* })) {
//                         _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("Failed Loaded Class: "), name), String.literal(" with: ")), loadedWith), self, self.LOAD_CLASS });
//                     }
                // catch (NoClassDefFoundError e):
//                     if (Inheritance.call((jclinit_N69985: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69985 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADER").* })) {
//                         _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("Failed Loaded Class: "), name), String.literal(" with: ")), loadedWith), self, self.LOAD_CLASS });
//                     }
                loadedWith = String.literal("loadClassBytes");
                const classBytes: []i8 = Inheritance.call(self, "loadClassBytesFromFile", .{ name });
                if (Object.isNull(classBytes)) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Bytes not loaded for: "), name) }; break :exception error.ClassNotFoundException; }});
                }
                myClass = Inheritance.upcast(@TypeOf(myClass), Inheritance.call(self, "defineClass", .{ name, classBytes, 0, @as(i32, @intCast(classBytes.len)) }));
                if (Object.isNull(myClass)) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Class Not Defineable for: "), name) }; break :exception error.ClassNotFoundException; }});
                }
                _ = Inheritance.call(AbeClassLoader.classes.?, "put", .{ name, myClass });
            } else {
                if (Inheritance.call((jclinit_N69354: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69354 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADER").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.plus(String.plus(String.literal("Already Loaded: "), name), String.literal(" with: ")), loadedWith), self, self.LOAD_CLASS });
                }
            }
            _ = Inheritance.call(self, "resolveClass", .{ myClass });
            return Inheritance.upcast(?*anyopaque, myClass);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N70522: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70522 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "LOADERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.plus(String.literal("Failure loading: "), name), String.literal("AbeClassLoader"), self.LOAD_CLASS, e });
//             }
//             return null;
    }
};

