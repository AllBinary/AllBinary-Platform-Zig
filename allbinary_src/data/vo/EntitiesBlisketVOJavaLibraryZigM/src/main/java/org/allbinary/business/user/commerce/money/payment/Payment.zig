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
// package org.allbinary.business.user.commerce.money.payment

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
// const ServletRequest = @import("javax/servlet/ServletRequest.zig").ServletRequest;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const SuperCrypt = @import("org/allbinary/logic/control/crypt/SuperCrypt.zig").SuperCrypt;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const CreditCardType = @import("org/allbinary/business/user/commerce/money/payment/types/CreditCardType.zig").CreditCardType;
const PaymentData = @import("org/allbinary/business/user/commerce/money/payment/PaymentData.zig").PaymentData;
const PaymentInterface = @import("org/allbinary/business/user/commerce/money/payment/PaymentInterface.zig").PaymentInterface;
const Integer = @import("java/lang/Integer.zig").Integer;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const Payment = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.Payment";
    pub const java_interfaces = .{ PaymentInterface };
    name: ?*String = null,
    expiration: ?*String = null,
    encryption: ?*String = null,
    number: ?*String = null,
    id: ?*String = null,
    @"type": ?*String = null,
    tenderType: ?*String = null,
    transactionType: ?*String = null,
    aba: ?*String = null,
    account: ?*String = null,
    accountType: ?*String = null,
    authorizationCode: ?*String = null,
    checkNumber: ?*String = null,
    checkType: ?*String = null,
    driversLicense: ?*String = null,
    magneticInkCheckReader: ?*String = null,
    isDefault_Field: bool = false,
    // Implements PaymentInterface
    // Implements DomNodeInterface

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.isDefault_Field = false;
    }
    

    pub fn create1__HashMap(payment: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__HashMap(payment);
        return this;
    }

    pub fn jinit1__HashMap(this: *Self, payment: ?*HashMap) void {
        _ = &this;
        this.initFields();
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N66503: { Inheritance.clinit(PaymentData); break :jclinit_N66503 Inheritance.Declaring(PaymentData, "NAME").NAME; }) })));
        this.@"type" = Inheritance.upcast(@TypeOf(this.@"type"), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N66570: { Inheritance.clinit(PaymentData); break :jclinit_N66570 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }) })));
        this.expiration = Inheritance.upcast(@TypeOf(this.expiration), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N66637: { Inheritance.clinit(PaymentData); break :jclinit_N66637 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }) })));
        this.encryption = Inheritance.upcast(@TypeOf(this.encryption), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENCRYPTION").* })));
        this.number = Inheritance.upcast(@TypeOf(this.number), Inheritance.cast(?*String, Inheritance.call(Inheritance.callStatic(SuperCrypt, "create1", .{ Inheritance.callStatic(Integer, "create1", .{ this.encryption }).intValue() }), "decrypt", .{ Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N66840: { Inheritance.clinit(PaymentData); break :jclinit_N66840 Inheritance.Declaring(PaymentData, "NUMBER").NUMBER; }) })) })));
        this.id = Inheritance.upcast(@TypeOf(this.id), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N66918: { Inheritance.clinit(PaymentData); break :jclinit_N66918 Inheritance.Declaring(PaymentData, "ID").ID; }) })));
        const def: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").* })));
        if (!Object.isNull(def) and Inheritance.call(def.?, "compareTo", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").* }) == 0) {
            this.isDefault_Field = true;
        } else {
            this.isDefault_Field = false;
        }
        this.tenderType = Inheritance.upcast(@TypeOf(this.tenderType), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67206: { Inheritance.clinit(PaymentData); break :jclinit_N67206 Inheritance.Declaring(PaymentData, "TENDERTYPE").TENDERTYPE; }) })));
        this.transactionType = Inheritance.upcast(@TypeOf(this.transactionType), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67273: { Inheritance.clinit(PaymentData); break :jclinit_N67273 Inheritance.Declaring(PaymentData, "TRANSACTIONTYPE").TRANSACTIONTYPE; }) })));
        this.aba = Inheritance.upcast(@TypeOf(this.aba), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67340: { Inheritance.clinit(PaymentData); break :jclinit_N67340 Inheritance.Declaring(PaymentData, "ABA").ABA; }) })));
        this.account = Inheritance.upcast(@TypeOf(this.account), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67407: { Inheritance.clinit(PaymentData); break :jclinit_N67407 Inheritance.Declaring(PaymentData, "ACCOUNT").ACCOUNT; }) })));
        this.accountType = Inheritance.upcast(@TypeOf(this.accountType), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67474: { Inheritance.clinit(PaymentData); break :jclinit_N67474 Inheritance.Declaring(PaymentData, "ACCOUNTTYPE").ACCOUNTTYPE; }) })));
        this.authorizationCode = Inheritance.upcast(@TypeOf(this.authorizationCode), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67541: { Inheritance.clinit(PaymentData); break :jclinit_N67541 Inheritance.Declaring(PaymentData, "AUTHORIZATIONCODE").AUTHORIZATIONCODE; }) })));
        this.checkNumber = Inheritance.upcast(@TypeOf(this.checkNumber), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67608: { Inheritance.clinit(PaymentData); break :jclinit_N67608 Inheritance.Declaring(PaymentData, "CHECKNUMBER").CHECKNUMBER; }) })));
        this.checkType = Inheritance.upcast(@TypeOf(this.checkType), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67675: { Inheritance.clinit(PaymentData); break :jclinit_N67675 Inheritance.Declaring(PaymentData, "CHECKTYPE").CHECKTYPE; }) })));
        this.driversLicense = Inheritance.upcast(@TypeOf(this.driversLicense), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67742: { Inheritance.clinit(PaymentData); break :jclinit_N67742 Inheritance.Declaring(PaymentData, "DRIVERSLICENSE").DRIVERSLICENSE; }) })));
        this.magneticInkCheckReader = Inheritance.upcast(@TypeOf(this.magneticInkCheckReader), Inheritance.cast(?*String, Inheritance.call(payment.?, "get", .{ (jclinit_N67809: { Inheritance.clinit(PaymentData); break :jclinit_N67809 Inheritance.Declaring(PaymentData, "MAGNETICINKCHECKREADER").MAGNETICINKCHECKREADER; }) })));
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create1__ServletRequest(request: ?*ServletRequest) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1__ServletRequest(request);
        return this;
    }

    pub fn jinit1__ServletRequest(this: *Self, request: ?*ServletRequest) void {
        _ = &this;
        this.initFields();
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(request.?, "getParameter", .{ (jclinit_N67915: { Inheritance.clinit(PaymentData); break :jclinit_N67915 Inheritance.Declaring(PaymentData, "NAME").NAME; }) }));
        this.@"type" = Inheritance.upcast(@TypeOf(this.@"type"), Inheritance.call(request.?, "getParameter", .{ (jclinit_N67970: { Inheritance.clinit(PaymentData); break :jclinit_N67970 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }) }));
        this.expiration = Inheritance.upcast(@TypeOf(this.expiration), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68025: { Inheritance.clinit(PaymentData); break :jclinit_N68025 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }) }));
        this.number = Inheritance.upcast(@TypeOf(this.number), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68080: { Inheritance.clinit(PaymentData); break :jclinit_N68080 Inheritance.Declaring(PaymentData, "NUMBER").NUMBER; }) }));
        this.tenderType = Inheritance.upcast(@TypeOf(this.tenderType), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68135: { Inheritance.clinit(PaymentData); break :jclinit_N68135 Inheritance.Declaring(PaymentData, "TENDERTYPE").TENDERTYPE; }) }));
        this.transactionType = Inheritance.upcast(@TypeOf(this.transactionType), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68190: { Inheritance.clinit(PaymentData); break :jclinit_N68190 Inheritance.Declaring(PaymentData, "TRANSACTIONTYPE").TRANSACTIONTYPE; }) }));
        this.aba = Inheritance.upcast(@TypeOf(this.aba), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68245: { Inheritance.clinit(PaymentData); break :jclinit_N68245 Inheritance.Declaring(PaymentData, "ABA").ABA; }) }));
        this.account = Inheritance.upcast(@TypeOf(this.account), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68300: { Inheritance.clinit(PaymentData); break :jclinit_N68300 Inheritance.Declaring(PaymentData, "ACCOUNT").ACCOUNT; }) }));
        this.accountType = Inheritance.upcast(@TypeOf(this.accountType), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68355: { Inheritance.clinit(PaymentData); break :jclinit_N68355 Inheritance.Declaring(PaymentData, "ACCOUNTTYPE").ACCOUNTTYPE; }) }));
        this.authorizationCode = Inheritance.upcast(@TypeOf(this.authorizationCode), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68410: { Inheritance.clinit(PaymentData); break :jclinit_N68410 Inheritance.Declaring(PaymentData, "AUTHORIZATIONCODE").AUTHORIZATIONCODE; }) }));
        this.checkNumber = Inheritance.upcast(@TypeOf(this.checkNumber), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68465: { Inheritance.clinit(PaymentData); break :jclinit_N68465 Inheritance.Declaring(PaymentData, "CHECKNUMBER").CHECKNUMBER; }) }));
        this.checkType = Inheritance.upcast(@TypeOf(this.checkType), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68520: { Inheritance.clinit(PaymentData); break :jclinit_N68520 Inheritance.Declaring(PaymentData, "CHECKTYPE").CHECKTYPE; }) }));
        this.driversLicense = Inheritance.upcast(@TypeOf(this.driversLicense), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68575: { Inheritance.clinit(PaymentData); break :jclinit_N68575 Inheritance.Declaring(PaymentData, "DRIVERSLICENSE").DRIVERSLICENSE; }) }));
        this.magneticInkCheckReader = Inheritance.upcast(@TypeOf(this.magneticInkCheckReader), Inheritance.call(request.?, "getParameter", .{ (jclinit_N68630: { Inheritance.clinit(PaymentData); break :jclinit_N68630 Inheritance.Declaring(PaymentData, "MAGNETICINKCHECKREADER").MAGNETICINKCHECKREADER; }) }));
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
        this.initFields();
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const aFalse: ?*Boolean = Inheritance.upcast(?*Boolean, (jclinit_N68771: { Inheritance.clinit(Boolean); break :jclinit_N68771 Inheritance.Declaring(Boolean, "FALSE").FALSE; }));
        if (Object.isNull(self.name) or Inheritance.call(self.name.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) {
            return Inheritance.upcast(?*Boolean, aFalse);
        }
        if (Object.isNull(self.@"type") or Inheritance.call(self.@"type".?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) {
            return Inheritance.upcast(?*Boolean, aFalse);
        }
        if (Object.isNull(self.expiration) or Inheritance.call(self.expiration.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) {
            return Inheritance.upcast(?*Boolean, aFalse);
        }
        if (Object.isNull(self.number) or Inheritance.call(self.number.?, "compareTo", .{ Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* }) == 0) {
            return Inheritance.upcast(?*Boolean, aFalse);
        }
        if (Inheritance.arithmetic(.greater, self.number.?.length(), (jclinit_N69205: { Inheritance.clinit(CreditCardType); break :jclinit_N69205 Inheritance.Declaring(CreditCardType, "MAXLEN").MAXLEN; }))) {
            return Inheritance.upcast(?*Boolean, aFalse);
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N69245: { Inheritance.clinit(Boolean); break :jclinit_N69245 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    pub fn setTenderType(self: *Self, value: ?*String) void {
        self.tenderType = value;
    }
    

    pub fn setTransactionType(self: *Self, value: ?*String) void {
        self.transactionType = value;
    }
    

    pub fn setAuthorizationCode(self: *Self, value: ?*String) void {
        self.authorizationCode = value;
    }
    

    pub fn setCheckType(self: *Self, value: ?*String) void {
        self.checkType = value;
    }
    

    pub fn setCheckNumber(self: *Self, value: ?*String) void {
        self.checkNumber = value;
    }
    

    pub fn setDriversLicense(self: *Self, value: ?*String) void {
        self.driversLicense = value;
    }
    

    pub fn setMagneticInkCheckReader(self: *Self, value: ?*String) void {
        self.magneticInkCheckReader = value;
    }
    

    pub fn setAba(self: *Self, value: ?*String) void {
        self.aba = value;
    }
    

    pub fn setAccountType(self: *Self, value: ?*String) void {
        self.accountType = value;
    }
    

    pub fn setName(self: *Self, value: ?*String) void {
        self.name = value;
    }
    

    pub fn setType(self: *Self, value: ?*String) void {
        self.@"type" = value;
    }
    

    pub fn setExpiration(self: *Self, value: ?*String) void {
        self.expiration = value;
    }
    

    pub fn setNumber(self: *Self, value: ?*String) void {
        self.number = value;
    }
    

    pub fn getId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.id);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn getType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.@"type");
    }
    

    pub fn getExpiration(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.expiration);
    }
    

    pub fn getEncryption(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.encryption);
    }
    

    pub fn getNumber(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.number);
    }
    

    pub fn getTenderType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.tenderType);
    }
    

    pub fn getTransactionType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.transactionType);
    }
    

    pub fn getAba(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.aba);
    }
    

    pub fn getAccount(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.account);
    }
    

    pub fn getAccountType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.accountType);
    }
    

    pub fn getAuthorizationCode(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.authorizationCode);
    }
    

    pub fn getCheckNumber(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.checkNumber);
    }
    

    pub fn getCheckType(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.checkType);
    }
    

    pub fn getDriversLicense(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.driversLicense);
    }
    

    pub fn getMagneticInkCheckReader(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.magneticInkCheckReader);
    }
    

    pub fn getLastFour(self: *Self) ?*String {
        if (Inheritance.arithmetic(.greater, self.number.?.length(), (jclinit_N70999: { Inheritance.clinit(PaymentData); break :jclinit_N70999 Inheritance.Declaring(PaymentData, "MIN").MIN; })) and Inheritance.arithmetic(.less_equal, self.number.?.length(), (jclinit_N71039: { Inheritance.clinit(PaymentData); break :jclinit_N71039 Inheritance.Declaring(PaymentData, "MAX").MAX; }))) {
            return Inheritance.upcast(?*String, Inheritance.call(self.number.?, "substring", .{ self.number.?.length() - 4 }));
        } else {
            return String.literal("Invalid #");
        }
    }
    

    pub fn isDefault(self: *Self) bool {
        return self.isDefault_Field;
    }
    

    pub fn toHashMap(self: *Self) ?*HashMap {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71276: { Inheritance.clinit(PaymentData); break :jclinit_N71276 Inheritance.Declaring(PaymentData, "NAME").NAME; }), self.name });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71326: { Inheritance.clinit(PaymentData); break :jclinit_N71326 Inheritance.Declaring(PaymentData, "TYPE").TYPE; }), self.@"type" });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71376: { Inheritance.clinit(PaymentData); break :jclinit_N71376 Inheritance.Declaring(PaymentData, "EXPIRATION").EXPIRATION; }), self.expiration });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71426: { Inheritance.clinit(PaymentData); break :jclinit_N71426 Inheritance.Declaring(PaymentData, "NUMBER").NUMBER; }), self.getLastFour() });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71476: { Inheritance.clinit(PaymentData); break :jclinit_N71476 Inheritance.Declaring(PaymentData, "TENDERTYPE").TENDERTYPE; }), self.tenderType });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71526: { Inheritance.clinit(PaymentData); break :jclinit_N71526 Inheritance.Declaring(PaymentData, "TRANSACTIONTYPE").TRANSACTIONTYPE; }), self.transactionType });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71576: { Inheritance.clinit(PaymentData); break :jclinit_N71576 Inheritance.Declaring(PaymentData, "ABA").ABA; }), self.aba });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71626: { Inheritance.clinit(PaymentData); break :jclinit_N71626 Inheritance.Declaring(PaymentData, "ACCOUNT").ACCOUNT; }), self.account });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71676: { Inheritance.clinit(PaymentData); break :jclinit_N71676 Inheritance.Declaring(PaymentData, "ACCOUNTTYPE").ACCOUNTTYPE; }), self.accountType });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71726: { Inheritance.clinit(PaymentData); break :jclinit_N71726 Inheritance.Declaring(PaymentData, "AUTHORIZATIONCODE").AUTHORIZATIONCODE; }), self.authorizationCode });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71776: { Inheritance.clinit(PaymentData); break :jclinit_N71776 Inheritance.Declaring(PaymentData, "CHECKNUMBER").CHECKNUMBER; }), self.checkNumber });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71826: { Inheritance.clinit(PaymentData); break :jclinit_N71826 Inheritance.Declaring(PaymentData, "DRIVERSLICENSE").DRIVERSLICENSE; }), self.driversLicense });
        _ = Inheritance.call(hashMap.?, "put", .{ (jclinit_N71876: { Inheritance.clinit(PaymentData); break :jclinit_N71876 Inheritance.Declaring(PaymentData, "MAGNETICINKCHECKREADER").MAGNETICINKCHECKREADER; }), self.magneticInkCheckReader });
        if (self.isDefault_Field) {
            _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").*, Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").* });
        } else {
            _ = Inheritance.call(hashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "DEFAULT").*, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
        }
        return Inheritance.upcast(?*HashMap, hashMap);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, self.toHashMap());
        const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N72193: { Inheritance.clinit(PaymentData); break :jclinit_N72193 Inheritance.Declaring(PaymentData, "PAYMENT").PAYMENT; }), hashMap }));
        return Inheritance.upcast(?*Node, node);
    }
    

    pub fn toXmlDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn view(self: *Self) ?*String {
        _ = &self;
        return null;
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
    

    pub fn validationInfo(self: *Self) ?*String {
        _ = &self;
        return null;
    }
};

