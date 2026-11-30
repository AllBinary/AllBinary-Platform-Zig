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
// package views.generic.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const UserName = @import("org/allbinary/business/user/username/UserName.zig").UserName;
const UserEntityFactory = @import("org/allbinary/data/tables/user/UserEntityFactory.zig").UserEntityFactory;
const RequestParams = @import("org/allbinary/logic/communication/http/request/RequestParams.zig").RequestParams;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const UserView = @import("views/generic/user/UserView.zig").UserView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DeleteValidationUserView = struct {
    const Self = @This();
    pub const java_name = "views.generic.user.DeleteValidationUserView";
    base: UserView = undefined,
    logUtil: ?*LogUtil = null,
    userName: ?*String = null,
    // Implements ValidationComponentInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(transformInfoInterface);
        return this;
    }

    pub fn jinit1(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        this.initFields();
        const httpServletRequest: ?*HttpServletRequest = Inheritance.upcast(?*HttpServletRequest, Inheritance.cast(?*HttpServletRequest, Inheritance.receiverOf(Inheritance.receiver(this, "getPageContext").getPageContext().?, "getRequest").getRequest()));
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callStatic(RequestParams, "create1", .{ httpServletRequest }).toHashMap());
        this.userName = Inheritance.upcast(@TypeOf(this.userName), Inheritance.callStatic(UserName, "create1", .{ hashMap }).get());
        if (Inheritance.call((jclinit_N66316: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66316 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(String.literal("User Name: "), this.userName), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (Object.same(Inheritance.call(UserName.getInstance().?, "isValid", .{ self.userName }), (jclinit_N66542: { Inheritance.clinit(Boolean); break :jclinit_N66542 Inheritance.Declaring(Boolean, "TRUE").TRUE; }))) {
                Inheritance.fieldPointer(self, "user").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "user").*), Inheritance.call(UserEntityFactory.getInstance().?, "getUser", .{ self.userName }));
                if (Object.isNull(Inheritance.fieldPointer(self, "user").*)) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66667: { Inheritance.clinit(Boolean); break :jclinit_N66667 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
            } else {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66562: { Inheritance.clinit(Boolean); break :jclinit_N66562 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66691: { Inheritance.clinit(Boolean); break :jclinit_N66691 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66730: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66730 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate form"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66845: { Inheritance.clinit(Boolean); break :jclinit_N66845 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (Object.same(Inheritance.call(UserName.getInstance().?, "isValid", .{ self.userName }), (jclinit_N67006: { Inheritance.clinit(Boolean); break :jclinit_N67006 Inheritance.Declaring(Boolean, "TRUE").TRUE; }))) {
                Inheritance.fieldPointer(self, "user").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "user").*), Inheritance.call(UserEntityFactory.getInstance().?, "getUser", .{ self.userName }));
                if (Object.isNull(Inheritance.fieldPointer(self, "user").*)) {
                    _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("User does not exist.<br />") });
                }
            } else {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("User Name is not valid.<br />") });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67208: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67208 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Validating Form");
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

