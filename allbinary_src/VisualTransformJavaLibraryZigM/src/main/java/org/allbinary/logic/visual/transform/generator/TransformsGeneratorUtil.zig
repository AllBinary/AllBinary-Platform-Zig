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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const TransformInfoDomNode = @import("org/allbinary/logic/visual/transform/info/TransformInfoDomNode.zig").TransformInfoDomNode;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const TransformInfoObjectConfigInterface = @import("org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface.zig").TransformInfoObjectConfigInterface;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TransformGeneratorUtil = @import("org/allbinary/logic/visual/transform/generator/TransformGeneratorUtil.zig").TransformGeneratorUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const TransformsGeneratorUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil";
    logUtil: ?*LogUtil = null,
    var instance: ?*TransformsGeneratorUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TransformsGeneratorUtil.create();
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
    

    pub fn getInstance() ?*TransformsGeneratorUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TransformsGeneratorUtil, Inheritance.upcast(?*TransformsGeneratorUtil, TransformsGeneratorUtil.instance));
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
    pub fn generateComponentsFromObjectConfig(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoInterface: ?*TransformInfoInterface, group: ?*String) ?*String {
        if (Inheritance.call((jclinit_N66153: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66153 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Started Group: "), group), self, String.literal("generateComponentsFromObjectConfig(2)") });
        }
        const transformInfoObjectConfigInterface: ?*TransformInfoObjectConfigInterface = Inheritance.upcast(?*TransformInfoObjectConfigInterface, Inheritance.receiver(transformInfoInterface.?, "getObjectConfigInterface").getObjectConfigInterface());
        const result: ?*String = Inheritance.upcast(?*String, Inheritance.call(self, "generateComponentsFromObjectConfig", .{ abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group }));
        if (Inheritance.call((jclinit_N66381: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66381 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("End Group: "), group), self, String.literal("generateComponentsFromObjectConfig(2)") });
        }
        return Inheritance.upcast(?*String, result);
    }
    

    // throws Exception
    pub fn generateComponentsFromObjectConfig4(self: *Self, abeClientInformation: ?*AbeClientInformationInterface, transformInfoObjectConfigInterface: ?*TransformInfoObjectConfigInterface, transformInfoInterface: ?*TransformInfoInterface, group: ?*String) ?*String {
        if (Inheritance.call((jclinit_N66614: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66614 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Started Group: "), group), self, String.literal("generateComponentsFromObjectConfig()") });
        }
        const transformInfoObjectConfigComponentVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(transformInfoObjectConfigInterface.?, "getTransformsGroup", .{ group }));
        if (Inheritance.call((jclinit_N66780: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66780 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Processing ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ transformInfoObjectConfigComponentVector.?.size() });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Components Group: ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ group });
            _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), self, String.literal("generateComponentsFromObjectConfig()") });
        }
        if (transformInfoObjectConfigComponentVector.?.size() < 1) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Pages Generated For Template.") }; break :exception error.Exception; }});
        }
        const size: i32 = transformInfoObjectConfigComponentVector.?.size();
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const transformInfoObjectConfigComponent: ?*TransformInfoDomNode = Inheritance.upcast(?*TransformInfoDomNode, Inheritance.cast(?*TransformInfoDomNode, Inheritance.call(transformInfoObjectConfigComponentVector.?, "get", .{ index })));
            _ = Inheritance.call(TransformGeneratorUtil.getInstance().?, "generate", .{ abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface });
            }
        }
        if (Inheritance.call((jclinit_N67354: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67354 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Done Group: "), group), self, String.literal("generateComponentsFromObjectConfig()") });
        }
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("<!-- Generated all template views successfully for View: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(transformInfoInterface.?, "getName").getName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("-->") });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
};

