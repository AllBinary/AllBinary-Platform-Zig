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
// package org.allbinary.logic.communication.http.file.upload

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ClassUtil = @import("org/allbinary/logic/java/anyType/clazz/ClassUtil.zig").ClassUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const FileItem = @import("org/apache/commons/fileupload/FileItem.zig").FileItem;
const FileItemStream = @import("org/apache/commons/fileupload/FileItemStream.zig").FileItemStream;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const HttpFileUploadUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil";
    logUtil: ?*LogUtil = null,
    var instance: ?*HttpFileUploadUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = HttpFileUploadUtil.create();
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
    

    pub fn getInstance() ?*HttpFileUploadUtil {
        Self.jclinit();
        return Inheritance.upcast(?*HttpFileUploadUtil, Inheritance.upcast(?*HttpFileUploadUtil, HttpFileUploadUtil.instance));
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
    pub fn isValid(self: *Self, anyType: ?Object) bool {
        _ = &self;
        if (!Object.isNull(anyType) and !(Object.instanceOf(Object.of(anyType), String))) {
            if (Object.instanceOf(Object.of(anyType), FileItem)) {
                return true;
            } else {
                std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Object Not Instance Of FileItem but is: "), Inheritance.callStatic(ClassUtil, "viewAll", .{ anyType, Inheritance.fieldPointer(CommonSeps.getInstance().?, "NEW_LINE").* })) }; break :exception error.Exception; }});
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn log__FileItemStream(fileItem: ?*FileItemStream) void {
        Self.jclinit();
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("FileItem Log:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Content Type:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getContentType() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Field Name:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getFieldName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Name:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Size:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" Not Calculated Yet") });
        if (Inheritance.call((jclinit_N66908: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66908 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTP").* })) {
            _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), Inheritance.Declaring(Self, "getInstance").getInstance(), String.literal("log()") });
        }
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn log__FileItem(fileItem: ?*FileItem) void {
        Self.jclinit();
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        const stringBuffer: ?*StringMaker = StringMaker.create();
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("FileItem Log:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Content Type:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getContentType() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Field Name:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getFieldName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Name:") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ fileItem.?.getName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Size:") });
        _ = Inheritance.call(stringBuffer.?, "appendlong", .{ Inheritance.number(i64, fileItem.?.getSize()) });
        if (Inheritance.call((jclinit_N67674: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67674 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "HTTPREQUEST").* })) {
            _ = Inheritance.call(logUtil.?, "putF", .{ Object.toString(Object.of(stringBuffer)), Inheritance.Declaring(Self, "getInstance").getInstance(), String.literal("log()") });
        }
    }
};

