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
// package tags.generic.user

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
const UserRoleData = @import("org/allbinary/business/user/role/UserRoleData.zig").UserRoleData;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const StoreValidationTransformTag = @import("tags/StoreValidationTransformTag.zig").StoreValidationTransformTag;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const UserTag = struct {
    const Self = @This();
    pub const java_name = "tags.generic.user.UserTag";
    base: StoreValidationTransformTag = undefined,
    role: ?*String = null,

    fn initFields(this: *Self) void {
        this.role = null;
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn setRole(self: *Self, value: ?*String) void {
        self.role = value;
        _ = Inheritance.call(Inheritance.receiver(self, "getPropertiesHashMap").getPropertiesHashMap().?, "put", .{ (jclinit_N65836: { Inheritance.clinit(UserRoleData); break :jclinit_N65836 Inheritance.Declaring(UserRoleData, "NAME").NAME; }), self.role });
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (!Object.isNull(Inheritance.receiver(self, "getCommand").getCommand())) {
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.plus((jclinit_N65977: { Inheritance.clinit(GLOBALS2); break :jclinit_N65977 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; }), (jclinit_N65993: { Inheritance.clinit(GLOBALS2); break :jclinit_N65993 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; })) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Edit Session Validation User View - i.e. User Profile Edit") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.EditValidationView") });
                }
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66096: { Inheritance.clinit(GLOBALS2); break :jclinit_N66096 Inheritance.Declaring(GLOBALS2, "NEW").NEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("New User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.NewUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INSERT").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Add Validation User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.AddValidationUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66199: { Inheritance.clinit(GLOBALS2); break :jclinit_N66199 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Validation User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.ViewValidationUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66249: { Inheritance.clinit(GLOBALS2); break :jclinit_N66249 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Validation User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.EditValidationUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Update Validation User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.UpdateValidationUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DELETE").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Delete Validation User View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.user.DeleteValidationUserView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66405: { Inheritance.clinit(GLOBALS2); break :jclinit_N66405 Inheritance.Declaring(GLOBALS2, "BACKUP").BACKUP; }) }) == 0) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("View not implemented") }; break :exception error.Exception; }});
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66455: { Inheritance.clinit(GLOBALS2); break :jclinit_N66455 Inheritance.Declaring(GLOBALS2, "RESTORE").RESTORE; }) }) == 0) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("View not implemented") }; break :exception error.Exception; }});
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DROP").* }) == 0) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("View not implemented") }; break :exception error.Exception; }});
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CREATE").* }) == 0) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.literal("View not implemented") }; break :exception error.Exception; }});
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("No Such View Command: "), Inheritance.receiver(self, "getCommand").getCommand()) }; break :exception error.Exception; }});
                }
                return Inheritance.receiver(&self.base, "doStartTag").doStartTag();
            }
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Command Null") }; break :exception error.Exception; }});
        }
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

