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
// package org.allbinary.logic.visual.transform.generator

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const InputOutputTypeData = @import("org/allbinary/logic/io/InputOutputTypeData.zig").InputOutputTypeData;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const TransformFactory = @import("org/allbinary/logic/visual/transform/TransformFactory.zig").TransformFactory;
const TransformInterface = @import("org/allbinary/logic/visual/transform/TransformInterface.zig").TransformInterface;
const TransformInfoDomNode = @import("org/allbinary/logic/visual/transform/info/TransformInfoDomNode.zig").TransformInfoDomNode;
const TransformInfoHttpInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface.zig").TransformInfoHttpInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const StoreFileGenerator = @import("org/allbinary/logic/visual/transform/info/objectConfig/generator/StoreFileGenerator.zig").StoreFileGenerator;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformGeneratorUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil";
    logUtil: ?*LogUtil = null,
    var instance: ?*TransformGeneratorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TransformGeneratorUtil.create();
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
    

    pub fn getInstance() ?*TransformGeneratorUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TransformGeneratorUtil, Inheritance.upcast(?*TransformGeneratorUtil, TransformGeneratorUtil.instance));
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
    pub fn generate__AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, ownerTransformInfoInterface: ?*TransformInfoInterface) void {
        { // try
            if (Inheritance.call((jclinit_N66226: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66226 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Generating View: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), self, String.literal("generate()") });
            }
            const componentInterface: ?*TransformInterface = Inheritance.upcast(?*TransformInterface, Inheritance.call(TransformFactory.getInstance().?, "getInstance", .{ abeClientInformation, Inheritance.receiver(transformInfoInterface.?, "getName").getName(), ownerTransformInfoInterface }));
            const result: ?*String = Inheritance.upcast(?*String, Inheritance.receiver(componentInterface.?, "view").view());
            const httpTransformInfoInterface: ?*TransformInfoHttpInterface = Inheritance.upcast(?*TransformInfoHttpInterface, Inheritance.cast(?*TransformInfoHttpInterface, Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface()));
            const inputOutputTypeData: ?*InputOutputTypeData = Inheritance.upcast(?*InputOutputTypeData, InputOutputTypeData.getInstance());
            if (Inheritance.arithmetic(.greater_equal, Inheritance.call(result.?, "indexOf", .{ String.literal("<HTML>") }), 0)) {
                _ = Inheritance.call(Inheritance.receiver(httpTransformInfoInterface.?, "getPropertiesHashMap").getPropertiesHashMap().?, "put", .{ Inheritance.fieldPointer(inputOutputTypeData.?, "NAME").*, Inheritance.fieldPointer(inputOutputTypeData.?, "DEFAULT").* });
            } else {
                _ = Inheritance.call(Inheritance.receiver(httpTransformInfoInterface.?, "getPropertiesHashMap").getPropertiesHashMap().?, "put", .{ Inheritance.fieldPointer(inputOutputTypeData.?, "NAME").*, Inheritance.fieldPointer(inputOutputTypeData.?, "DEFAULT_FRAGMENT").* });
            }
            _ = Inheritance.call(Inheritance.callStatic(StoreFileGenerator, "create1", .{ Inheritance.receiver(componentInterface.?, "getTransformInfoInterface").getTransformInfoInterface() }), "process", .{ result });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66815: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66815 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate a view"), self, String.literal("generate()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn generate__AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoDomNode: ?*TransformInfoDomNode, ownerTransformInfoInterface: ?*TransformInfoInterface) void {
        _ = Inheritance.call(self, "generate", .{ abeClientInformation, transformInfoDomNode.?.getTransformInfoInterface(), ownerTransformInfoInterface });
    }
};

