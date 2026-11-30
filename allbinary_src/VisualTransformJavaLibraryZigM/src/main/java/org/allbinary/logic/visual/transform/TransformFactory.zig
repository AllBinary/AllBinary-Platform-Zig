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
// package org.allbinary.logic.visual.transform

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const TransformInfoEntity = @import("org/allbinary/data/tables/transform/info/TransformInfoEntity.zig").TransformInfoEntity;
const TransformInfoEntityBuilder = @import("org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder.zig").TransformInfoEntityBuilder;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const TransformInfoData = @import("org/allbinary/logic/visual/transform/info/TransformInfoData.zig").TransformInfoData;
const TransformInfoHttpFactory = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpFactory.zig").TransformInfoHttpFactory;
const TransformInfoHttpInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface.zig").TransformInfoHttpInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfoObjectFactory = @import("org/allbinary/logic/visual/transform/info/TransformInfoObjectFactory.zig").TransformInfoObjectFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformInterface = @import("org/allbinary/logic/visual/transform/TransformInterface.zig").TransformInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.TransformFactory";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    var instance: ?*TransformFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TransformFactory.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
    }
    

    pub fn getInstance() ?*TransformFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TransformFactory, Inheritance.upcast(?*TransformFactory, TransformFactory.instance));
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
    pub fn getInstance3__AbeClientInformationInterface_String_TransformInfoInterface(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, viewName: ?*String, ownerTransformInfoInterface: ?*TransformInfoInterface) ?*TransformInterface {
        { // try
            if (Inheritance.call((jclinit_N66381: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66381 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Creating Transform: "), viewName), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            const ownerTransformInfoHttpInterface: ?*TransformInfoHttpInterface = Inheritance.upcast(?*TransformInfoHttpInterface, Inheritance.cast(?*TransformInfoHttpInterface, ownerTransformInfoInterface));
            const transformInfoEntity: ?*TransformInfoEntity = Inheritance.upcast(?*TransformInfoEntity, TransformInfoEntityBuilder.getInstance());
            const transformInfoInterface: ?*TransformInfoInterface = Inheritance.upcast(?*TransformInfoInterface, Inheritance.call(transformInfoEntity.?, "get", .{ viewName, Inheritance.receiver(ownerTransformInfoHttpInterface.?, "getPropertiesHashMap").getPropertiesHashMap(), Inheritance.receiver(ownerTransformInfoHttpInterface.?, "getPageContext").getPageContext() }));
            if (Object.isNull(transformInfoInterface)) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("No Such View In DB: "), viewName) }; break :exception error.Exception; }});
            }
            _ = Inheritance.receiver(transformInfoInterface.?, "setChild").setChild();
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(TransformInfoObjectFactory.getInstance().?, "getInstance", .{ abeClientInformation, transformInfoInterface }));
            if (Inheritance.call((jclinit_N66844: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66844 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Created Transform: "), viewName), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            return Inheritance.upcast(?*TransformInterface, Inheritance.upcast(?*TransformInterface, Inheritance.cast(?*TransformInterface, anyType)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67011: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67011 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance3__AbeClientInformationInterface_HashMap_PageContext(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) ?*TransformInterface {
        { // try
            const transformInfoData: ?*TransformInfoData = Inheritance.upcast(?*TransformInfoData, TransformInfoData.getInstance());
            if (Inheritance.call((jclinit_N67361: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67361 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Creating Transform: "), Inheritance.call(propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* })), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            const transformInfoEntity: ?*TransformInfoEntity = Inheritance.upcast(?*TransformInfoEntity, TransformInfoEntityBuilder.getInstance());
            var transformInfoInterface: ?*TransformInfoInterface = Inheritance.upcast(?*TransformInfoInterface, Inheritance.call(transformInfoEntity.?, "get", .{ Inheritance.cast(?*String, Inheritance.call(propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* })), propertiesHashMap, pageContext }));
            if (!Object.isNull(transformInfoInterface)) {
                _ = Inheritance.call(transformInfoInterface.?, "override", .{ propertiesHashMap });
            } else {
                transformInfoInterface = Inheritance.upcast(@TypeOf(transformInfoInterface), Inheritance.cast(?*TransformInfoInterface, Inheritance.callStatic(TransformInfoHttpFactory, "getInstance", .{ propertiesHashMap, pageContext })));
            }
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(TransformInfoObjectFactory.getInstance().?, "getInstance", .{ abeClientInformation, transformInfoInterface }));
            if (Inheritance.call((jclinit_N67880: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67880 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Created Transform: "), Inheritance.call(propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(transformInfoData.?, "NAME").* })), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").* });
            }
            return Inheritance.upcast(?*TransformInterface, Inheritance.upcast(?*TransformInterface, Inheritance.cast(?*TransformInterface, anyType)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68074: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68074 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 const stringBuffer: ?*StringMaker = StringMaker.create(); _ = stringBuffer;
//                 _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Failed To Get Instance: ") });
//                 _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.cast(?*String, Inheritance.call(propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(TransformInfoData.getInstance().?, "NAME").* })) });
//                 _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("->TransformFactory") });
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(stringBuffer)), self, Inheritance.fieldPointer(self.commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    pub fn getInstance2(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface) ?*TransformInterface {
        { // try
            if (Inheritance.call((jclinit_N68541: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68541 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Creating Transform: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), self, String.literal("getInstance(TransformInfoInterface)") });
            }
            const anyType: ?Object = Inheritance.upcast(?Object, Inheritance.call(TransformInfoObjectFactory.getInstance().?, "getInstance", .{ abeClientInformation, transformInfoInterface }));
            if (Inheritance.call((jclinit_N68738: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68738 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORY").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Created Transform: "), Inheritance.receiver(transformInfoInterface.?, "getName").getName()), self, String.literal("getInstance(TransformInfoInterface)") });
            }
            return Inheritance.upcast(?*TransformInterface, Inheritance.upcast(?*TransformInterface, Inheritance.cast(?*TransformInterface, anyType)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68898: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68898 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(TransformInfoInterface)"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

