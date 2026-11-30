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
// package tags.admin.inventory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const StoreValidationTransformTag = @import("tags/StoreValidationTransformTag.zig").StoreValidationTransformTag;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DownloadItemTag = struct {
    const Self = @This();
    pub const java_name = "tags.admin.inventory.DownloadItemTag";
    base: StoreValidationTransformTag = undefined,
    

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
        Inheritance.bindOverrides(this);
    }
    

    // throws JspTagException
    pub fn doStartTag(self: *Self) i32 {
        { // try
            if (!Object.isNull(Inheritance.receiver(self, "getCommand").getCommand())) {
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N65822: { Inheritance.clinit(GLOBALS2); break :jclinit_N65822 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) == 0) {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("No Such View Command: "), Inheritance.receiver(self, "getCommand").getCommand()) }; break :exception error.Exception; }});
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INSERT").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Add Inventory Item Validation View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.admin.inventory.download.AddFileValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DELETE").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Delete Inventory Item Validation View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.admin.inventory.download.DeleteFileValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N65978: { Inheritance.clinit(GLOBALS2); break :jclinit_N65978 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Edit Inventory Item Validation View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.admin.inventory.download.EditValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66028: { Inheritance.clinit(GLOBALS2); break :jclinit_N66028 Inheritance.Declaring(GLOBALS2, "NEW").NEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("New Inventory Item Validation View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.admin.inventory.download.NewValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "UPDATE").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Update Inventory Item Validation View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.admin.inventory.download.UpdateFileValidationView") });
                } else {
                    std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("No Such View Command: "), Inheritance.receiver(self, "getCommand").getCommand()) }; break :exception error.Exception; }});
                }
                return Inheritance.receiver(&self.base, "doStartTag").doStartTag();
            }
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("Command Null") }; break :exception error.Exception; }});
        }
        // catch (LicensingException e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagLicensingRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
        // catch (Exception e):
//             _ = Inheritance.callStatic(AbResponseHandler, "sendJspTagRedirect", .{ Inheritance.fieldPointer(self, "pageContext").*, e });
//             return Inheritance.Declaring(Self, "SKIP_BODY").SKIP_BODY;
    }
};

