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
const NewUserFactory = @import("org/allbinary/business/user/NewUserFactory.zig").NewUserFactory;
const UserInterface = @import("org/allbinary/business/user/UserInterface.zig").UserInterface;
const UserEntityFactory = @import("org/allbinary/data/tables/user/UserEntityFactory.zig").UserEntityFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ValidationOnlyTempUtil = @import("views/ValidationOnlyTempUtil.zig").ValidationOnlyTempUtil;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AddValidationUserView = struct {
    const Self = @This();
    pub const java_name = "views.generic.user.AddValidationUserView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    user: ?*UserInterface = null,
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
        this.user = Inheritance.upcast(@TypeOf(this.user), Inheritance.callStatic(NewUserFactory, "getInstance", .{ transformInfoInterface }));
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (!Object.isNull(Inheritance.call(UserEntityFactory.getInstance().?, "getUser", .{ Inheritance.receiver(self.user.?, "getUserName").getUserName() }))) {
                if (Inheritance.call((jclinit_N66309: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66309 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("User already in existance."), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").* });
                }
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66416: { Inheritance.clinit(Boolean); break :jclinit_N66416 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            if (Object.same(Inheritance.receiver(self.user.?, "isValid").isValid(), (jclinit_N66462: { Inheritance.clinit(Boolean); break :jclinit_N66462 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66487: { Inheritance.clinit(Boolean); break :jclinit_N66487 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66510: { Inheritance.clinit(Boolean); break :jclinit_N66510 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66549: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66549 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to validate"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "IS_VALID").*, e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66664: { Inheritance.clinit(Boolean); break :jclinit_N66664 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (!Object.isNull(Inheritance.call(UserEntityFactory.getInstance().?, "getUser", .{ Inheritance.receiver(self.user.?, "getUserName").getUserName() }))) {
                if (Inheritance.call((jclinit_N66852: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66852 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("User already exists"), self, String.literal("validationInfo()") });
                }
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("The User Name you selected is already in use.<br/>  Please select another User Name.<br />") });
            }
            if (Object.same(Inheritance.receiver(self.user.?, "isValid").isValid(), (jclinit_N66997: { Inheritance.clinit(Boolean); break :jclinit_N66997 Inheritance.Declaring(Boolean, "FALSE").FALSE; }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(self.user.?, "validationInfo").validationInfo() });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67106: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67106 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ String.literal("Failed to generate validation error info"), self, String.literal("validationInfo()"), e });
//             }
//             return String.literal("Error Getting Validation Info");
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
    pub fn view(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.call(ValidationOnlyTempUtil.getInstance().?, "view", .{ self }));
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

