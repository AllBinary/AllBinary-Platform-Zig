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
// package org.allbinary.logic.visual.transform.template.util

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Replace = @import("org/allbinary/logic/string/regex/replace/Replace.zig").Replace;
const CustomizerTransformInfoData = @import("org/allbinary/logic/visual/transform/info/CustomizerTransformInfoData.zig").CustomizerTransformInfoData;
const BodyData = @import("org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData.zig").BodyData;
const TitleData = @import("org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.zig").TitleData;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;

pub const TransformTemplateCustomizerUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil";
    logUtil: ?*LogUtil = null,
    CUSTOMIZER_NAME: ?*String = null,
    BODY_VIEWNAMEKEY: ?*String = null,
    TITLE_VIEWNAMEKEY: ?*String = null,
    GLOBALS_NEW: ?*String = null,
    GLOBALS_INSERT: ?*String = null,
    GLOBALS_DELETE: ?*String = null,
    GLOBALS_EDIT: ?*String = null,
    GLOBALS_UPDATE: ?*String = null,
    var instance: ?*TransformTemplateCustomizerUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TransformTemplateCustomizerUtil.create();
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
    

    pub fn getInstance() ?*TransformTemplateCustomizerUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TransformTemplateCustomizerUtil, Inheritance.upcast(?*TransformTemplateCustomizerUtil, TransformTemplateCustomizerUtil.instance));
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
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        const SPACE: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").*);
        this.CUSTOMIZER_NAME = Inheritance.upcast(@TypeOf(this.CUSTOMIZER_NAME), String.plus(SPACE, (jclinit_N66630: { Inheritance.clinit(CustomizerTransformInfoData); break :jclinit_N66630 Inheritance.Declaring(CustomizerTransformInfoData, "NAME").NAME; })));
        this.BODY_VIEWNAMEKEY = Inheritance.upcast(@TypeOf(this.BODY_VIEWNAMEKEY), String.plus(SPACE, Inheritance.fieldPointer(BodyData.getInstance().?, "VIEWNAMEKEY").*));
        this.TITLE_VIEWNAMEKEY = Inheritance.upcast(@TypeOf(this.TITLE_VIEWNAMEKEY), String.plus(SPACE, Inheritance.fieldPointer(TitleData.getInstance().?, "VIEWNAMEKEY").*));
        this.GLOBALS_NEW = Inheritance.upcast(@TypeOf(this.GLOBALS_NEW), String.plus((jclinit_N66785: { Inheritance.clinit(GLOBALS2); break :jclinit_N66785 Inheritance.Declaring(GLOBALS2, "NEW").NEW; }), SPACE));
        this.GLOBALS_INSERT = Inheritance.upcast(@TypeOf(this.GLOBALS_INSERT), String.plus(Inheritance.fieldPointer(commonStrings.?, "INSERT").*, SPACE));
        this.GLOBALS_DELETE = Inheritance.upcast(@TypeOf(this.GLOBALS_DELETE), String.plus(Inheritance.fieldPointer(commonStrings.?, "DELETE").*, SPACE));
        this.GLOBALS_EDIT = Inheritance.upcast(@TypeOf(this.GLOBALS_EDIT), String.plus((jclinit_N66932: { Inheritance.clinit(GLOBALS2); break :jclinit_N66932 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; }), SPACE));
        this.GLOBALS_UPDATE = Inheritance.upcast(@TypeOf(this.GLOBALS_UPDATE), String.plus(Inheritance.fieldPointer(commonStrings.?, "UPDATE").*, SPACE));
    }
    

    pub fn getPageNameHack(self: *Self, viewName: ?*String, storeName: ?*String) ?*String {
        const SPACE: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(CommonSeps.getInstance().?, "SPACE").*);
        const ONE_EMPTY_STRING_ARRAY: []?*String = Inheritance.fieldPointer(StringUtil.getInstance().?, "ONE_EMPTY_STRING_ARRAY").*;
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.plus(viewName, SPACE)) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, String.plus(storeName, SPACE)) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.CUSTOMIZER_NAME) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.BODY_VIEWNAMEKEY) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.TITLE_VIEWNAMEKEY) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.GLOBALS_NEW) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.GLOBALS_INSERT) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.GLOBALS_DELETE) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.GLOBALS_EDIT) })[0..], ONE_EMPTY_STRING_ARRAY });
        _ = Inheritance.call(hashMap.?, "put", .{ @constCast(&[_]?*String{ Inheritance.upcast(?*String, self.GLOBALS_UPDATE) })[0..], ONE_EMPTY_STRING_ARRAY });
        const replace: ?*Replace = null;
        const rootViewName: ?*String = Inheritance.upcast(?*String, Inheritance.call(replace.?, "all", .{ viewName }));
        if (Inheritance.call((jclinit_N68014: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68014 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("RootViewName for ObjectConfig: "), rootViewName), self, String.literal("getPageNameHack") });
        }
        return Inheritance.upcast(?*String, rootViewName);
    }
};

