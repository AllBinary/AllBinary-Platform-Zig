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
// package org.allbinary.logic.visual.transform.info

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeFactory = @import("org/allbinary/logic/system/loader/AbeFactory.zig").AbeFactory;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const TransformInterface = @import("org/allbinary/logic/visual/transform/TransformInterface.zig").TransformInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Exception = @import("java/lang/Exception.zig").Exception;
const Class = @import("java/lang/Class.zig").Class;

pub const TransformInfoObjectFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory";
    logUtil: ?*LogUtil = null,
    var instance: ?*TransformInfoObjectFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TransformInfoObjectFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
    }
    

    pub fn getInstance() ?*TransformInfoObjectFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TransformInfoObjectFactory, Inheritance.upcast(?*TransformInfoObjectFactory, TransformInfoObjectFactory.instance));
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
    

    // throws Exception
    pub fn getInstance2(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface) ?*TransformInterface {
        { // try
            if (Inheritance.call((jclinit_N66121: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66121 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Creating View: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").* });
            }
            const params: []?Object = array_N66304: { const array_N66304_array = allocator.alloc(?Object, @intCast(1)) catch unreachable; @memset(array_N66304_array, null); break :array_N66304 array_N66304_array; };
            const classes: []?*anyopaque = array_N66363: { const array_N66363_array = allocator.alloc(?*anyopaque, @intCast(1)) catch unreachable; @memset(array_N66363_array, null); break :array_N66363 array_N66363_array; };
            classes[@intCast(0)] = Inheritance.upcast(@TypeOf(classes[@intCast(0)]), @as(?*anyopaque, @ptrCast(@constCast(Object.classOf(TransformInfoInterface)))));
            params[@intCast(0)] = Inheritance.upcast(@TypeOf(params[@intCast(0)]), Inheritance.cast(?Object, transformInfoInterface));
            const anyType: ?*TransformInterface = Inheritance.upcast(?*TransformInterface, Inheritance.cast(?*TransformInterface, Inheritance.call(AbeFactory.getInstance().?, "getInstance", .{ abeClientInformation, Inheritance.receiver(transformInfoInterface.?, "getObjectFile").getObjectFile(), classes, params })));
            if (Object.isNull(anyType)) {
                if (!Object.isNull(transformInfoInterface)) {
                    const stringBuffer: ?*StringMaker = StringMaker.create();
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nNo Such View Name: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(transformInfoInterface.?, "getName").getName() });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\nNo Such View Object: ") });
                    _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(transformInfoInterface.?, "getObjectFile").getObjectFile() });
                    std.debug.panic("{any}", .{exception: { _ = .{ Object.toString(Object.of(stringBuffer)) }; break :exception error.Exception; }});
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Such View Object since transformInfo is null") }; break :exception error.Exception; }});
                }
            }
            return Inheritance.upcast(?*TransformInterface, anyType);
        }
        // catch (LicensingException e):
//             var @"error": ?*String = String.literal("Failed To Get Instance: "); _ = @"error";
//             if (!Object.isNull(transformInfoInterface)) {
//                 @"error" = Inheritance.upcast(@TypeOf(@"error"), String.plus(@"error", Inheritance.receiver(transformInfoInterface.?, "getName").getName()));
//             }
//             if (Inheritance.call((jclinit_N67038: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67038 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ @"error", self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             std.debug.panic("{any}", .{e});
        // catch (Exception e):
//             var @"error": ?*String = String.literal("Failed To Get Instance: "); _ = @"error";
//             if (!Object.isNull(transformInfoInterface)) {
//                 @"error" = Inheritance.upcast(@TypeOf(@"error"), String.plus(@"error", Inheritance.receiver(transformInfoInterface.?, "getName").getName()));
//             }
//             if (Inheritance.call((jclinit_N67355: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67355 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ @"error", self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

