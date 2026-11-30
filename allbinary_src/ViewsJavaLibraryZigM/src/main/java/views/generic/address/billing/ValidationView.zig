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
// package views.generic.address.billing

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BillingAddressesEntity = @import("org/allbinary/data/tables/user/address/billing/BillingAddressesEntity.zig").BillingAddressesEntity;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const BillingAddressesView = @import("views/generic/address/billing/BillingAddressesView.zig").BillingAddressesView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const ValidationView = struct {
    const Self = @This();
    pub const java_name = "views.generic.address.billing.ValidationView";
    base: BillingAddressesView = undefined,
    // Implements ValidationComponentInterface
    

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
        Inheritance.bindOverrides(this);
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        const billingAddressesEntity: ?*BillingAddressesEntity = Inheritance.callStatic(BillingAddressesEntity, "create1", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getUserName").getUserName() });
        Inheritance.fieldPointer(self, "streetAddresses").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "streetAddresses").*), Inheritance.receiver(billingAddressesEntity.?, "get").get());
        if (Object.isNull(Inheritance.fieldPointer(self, "streetAddresses").*)) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N65979: { Inheritance.clinit(Boolean); break :jclinit_N65979 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        if (Inheritance.receiverOf(Inheritance.fieldPointer(self, "streetAddresses").*.?, "size").size() < 1) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66038: { Inheritance.clinit(Boolean); break :jclinit_N66038 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66061: { Inheritance.clinit(Boolean); break :jclinit_N66061 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        return String.literal("No Billing Addresses to display.<br />");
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

