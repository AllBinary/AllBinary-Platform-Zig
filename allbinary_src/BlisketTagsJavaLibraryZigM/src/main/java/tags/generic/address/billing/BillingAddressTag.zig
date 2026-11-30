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
// package tags.generic.address.billing

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const JspTagException = @import("javax/servlet/jsp/JspTagException.zig").JspTagException;
const BillingAddressData = @import("org/allbinary/business/user/address/BillingAddressData.zig").BillingAddressData;
const AbResponseHandler = @import("org/allbinary/logic/communication/http/request/AbResponseHandler.zig").AbResponseHandler;
const LicensingException = @import("org/allbinary/logic/system/security/licensing/LicensingException.zig").LicensingException;
const StoreValidationTransformTag = @import("tags/StoreValidationTransformTag.zig").StoreValidationTransformTag;
const GLOBALS2 = @import("org/allbinary/globals/GLOBALS2.zig").GLOBALS2;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BillingAddressTag = struct {
    const Self = @This();
    pub const java_name = "tags.generic.address.billing.BillingAddressTag";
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
                if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N65866: { Inheritance.clinit(GLOBALS2); break :jclinit_N65866 Inheritance.Declaring(GLOBALS2, "VIEW").VIEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.ValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N65916: { Inheritance.clinit(GLOBALS2); break :jclinit_N65916 Inheritance.Declaring(GLOBALS2, "EDIT").EDIT; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.EditValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N65966: { Inheritance.clinit(GLOBALS2); break :jclinit_N65966 Inheritance.Declaring(GLOBALS2, "NEW").NEW; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.NewValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INSERT").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.AddValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "DELETE").* }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.DeleteValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66122: { Inheritance.clinit(BillingAddressData); break :jclinit_N66122 Inheritance.Declaring(BillingAddressData, "SELECT").SELECT; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.SelectValidationView") });
                } else if (Inheritance.call(Inheritance.receiver(self, "getCommand").getCommand().?, "compareTo", .{ (jclinit_N66172: { Inheritance.clinit(BillingAddressData); break :jclinit_N66172 Inheritance.Declaring(BillingAddressData, "SETTOSHIPPINGADDRESS").SETTOSHIPPINGADDRESS; }) }) == 0) {
                    _ = Inheritance.call(self, "setName", .{ String.literal("Basic Billing Address View") });
                    _ = Inheritance.call(self, "setObjectFile", .{ String.literal("views.generic.address.billing.SetValidationView") });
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

