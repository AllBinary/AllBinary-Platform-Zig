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
// package org.allbinary.business.user.commerce.money.payment.gateway

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const EntryData = @import("org/allbinary/business/entry/EntryData.zig").EntryData;
const UserData = @import("org/allbinary/business/user/UserData.zig").UserData;
const PaymentData = @import("org/allbinary/business/user/commerce/money/payment/PaymentData.zig").PaymentData;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const SuperCrypt = @import("org/allbinary/logic/control/crypt/SuperCrypt.zig").SuperCrypt;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const PaymentGatewayData = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.zig").PaymentGatewayData;
const PaymentGatewayInterface = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface.zig").PaymentGatewayInterface;
const PaymentGatewayPrimaryKey = @import("org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayPrimaryKey.zig").PaymentGatewayPrimaryKey;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const PaymentGateway = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway";
    pub const java_interfaces = .{ PaymentGatewayInterface };
    storeName: ?*String = null,
    name: ?*String = null,
    enable: ?*String = null,
    paymentMethod: ?*String = null,
    mode: ?*String = null,
    testProtocol: ?*String = null,
    testServer: ?*String = null,
    testPort: ?*String = null,
    testPath: ?*String = null,
    serverProtocol: ?*String = null,
    server: ?*String = null,
    serverPort: ?*String = null,
    serverPath: ?*String = null,
    timeout: ?*String = null,
    userName: ?*String = null,
    password: ?*String = null,
    proxyProtocol: ?*String = null,
    proxyServer: ?*String = null,
    proxyPort: ?*String = null,
    proxyPath: ?*String = null,
    proxyUserName: ?*String = null,
    proxyPassword: ?*String = null,
    proxyTimeout: ?*String = null,
    special1: ?*String = null,
    special2: ?*String = null,
    special3: ?*String = null,
    special4: ?*String = null,
    special5: ?*String = null,
    special6: ?*String = null,
    special7: ?*String = null,
    special8: ?*String = null,
    special9: ?*String = null,
    lastModified: ?*String = null,
    timeEntered: ?*String = null,
    // Implements PaymentGatewayInterface

    fn initFields(this: *Self) void {
        this.storeName = null;
        this.name = null;
        this.enable = null;
        this.paymentMethod = null;
        this.mode = null;
        this.testProtocol = null;
        this.testServer = null;
        this.testPort = null;
        this.testPath = null;
        this.serverProtocol = null;
        this.server = null;
        this.serverPort = null;
        this.serverPath = null;
        this.timeout = null;
        this.userName = null;
        this.password = null;
        this.proxyProtocol = null;
        this.proxyServer = null;
        this.proxyPort = null;
        this.proxyPath = null;
        this.proxyUserName = null;
        this.proxyPassword = null;
        this.proxyTimeout = null;
        this.special1 = null;
        this.special2 = null;
        this.special3 = null;
        this.special4 = null;
        this.special5 = null;
        this.special6 = null;
        this.special7 = null;
        this.special8 = null;
        this.special9 = null;
        this.lastModified = null;
        this.timeEntered = null;
    }
    

    pub fn create1(hashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(hashMap);
        return this;
    }

    pub fn jinit1(this: *Self, hashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "getFormData", .{ hashMap });
    }
    

    pub fn getFormData(self: *Self, hashMap: ?*HashMap) void {
        const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        const empty: ?*String = Inheritance.upcast(?*String, Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").*);
        self.storeName = Inheritance.upcast(@TypeOf(self.storeName), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)) })));
        self.name = Inheritance.upcast(@TypeOf(self.name), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67244: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67244 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))) })));
        self.enable = Inheritance.upcast(@TypeOf(self.enable), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of(Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").*)) })) }));
        self.paymentMethod = Inheritance.upcast(@TypeOf(self.paymentMethod), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67446: { Inheritance.clinit(PaymentData); break :jclinit_N67446 Inheritance.Declaring(PaymentData, "METHOD").METHOD; }))) })) }));
        self.mode = Inheritance.upcast(@TypeOf(self.mode), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67540: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67540 Inheritance.Declaring(PaymentGatewayData, "MODE").MODE; }))) })) }));
        self.testProtocol = Inheritance.upcast(@TypeOf(self.testProtocol), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67634: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67634 Inheritance.Declaring(PaymentGatewayData, "TESTPROTOCOL").TESTPROTOCOL; }))) })) }));
        self.testServer = Inheritance.upcast(@TypeOf(self.testServer), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67728: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67728 Inheritance.Declaring(PaymentGatewayData, "TESTSERVER").TESTSERVER; }))) })) }));
        self.testPort = Inheritance.upcast(@TypeOf(self.testPort), Inheritance.call(stringUtil.?, "getNonNull", .{ Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67822: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67822 Inheritance.Declaring(PaymentGatewayData, "TESTPORT").TESTPORT; }))) })) }));
        self.testPath = Inheritance.upcast(@TypeOf(self.testPath), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N67899: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N67899 Inheritance.Declaring(PaymentGatewayData, "TESTPATH").TESTPATH; }))) })));
        if (Object.isNull(self.testPath)) {
            self.testPath = empty;
        }
        self.serverProtocol = Inheritance.upcast(@TypeOf(self.serverProtocol), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68025: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68025 Inheritance.Declaring(PaymentGatewayData, "SERVERPROTOCOL").SERVERPROTOCOL; }))) })));
        if (Object.isNull(self.serverProtocol)) {
            self.serverProtocol = empty;
        }
        self.server = Inheritance.upcast(@TypeOf(self.server), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68151: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68151 Inheritance.Declaring(PaymentGatewayData, "SERVER").SERVER; }))) })));
        if (Object.isNull(self.server)) {
            self.server = empty;
        }
        self.serverPort = Inheritance.upcast(@TypeOf(self.serverPort), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68277: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68277 Inheritance.Declaring(PaymentGatewayData, "SERVERPORT").SERVERPORT; }))) })));
        if (Object.isNull(self.serverPort)) {
            self.serverPort = empty;
        }
        self.serverPath = Inheritance.upcast(@TypeOf(self.serverPath), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68403: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68403 Inheritance.Declaring(PaymentGatewayData, "SERVERPATH").SERVERPATH; }))) })));
        if (Object.isNull(self.serverPath)) {
            self.serverPath = empty;
        }
        self.userName = Inheritance.upcast(@TypeOf(self.userName), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68529: { Inheritance.clinit(UserData); break :jclinit_N68529 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }))) })));
        if (Object.isNull(self.userName)) {
            self.userName = empty;
        }
        self.password = Inheritance.upcast(@TypeOf(self.password), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68655: { Inheritance.clinit(UserData); break :jclinit_N68655 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }))) })));
        if (Object.isNull(self.password)) {
            self.password = empty;
        }
        self.timeout = Inheritance.upcast(@TypeOf(self.timeout), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68781: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68781 Inheritance.Declaring(PaymentGatewayData, "TIMEOUT").TIMEOUT; }))) })));
        if (Object.isNull(self.timeout)) {
            self.timeout = empty;
        }
        self.proxyProtocol = Inheritance.upcast(@TypeOf(self.proxyProtocol), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N68907: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N68907 Inheritance.Declaring(PaymentGatewayData, "PROXYPROTOCOL").PROXYPROTOCOL; }))) })));
        if (Object.isNull(self.proxyProtocol)) {
            self.proxyProtocol = empty;
        }
        self.proxyServer = Inheritance.upcast(@TypeOf(self.proxyServer), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69033: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69033 Inheritance.Declaring(PaymentGatewayData, "PROXYSERVER").PROXYSERVER; }))) })));
        if (Object.isNull(self.proxyServer)) {
            self.proxyServer = empty;
        }
        self.proxyPort = Inheritance.upcast(@TypeOf(self.proxyPort), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69159: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69159 Inheritance.Declaring(PaymentGatewayData, "PROXYPORT").PROXYPORT; }))) })));
        if (Object.isNull(self.proxyPort)) {
            self.proxyPort = empty;
        }
        self.proxyPath = Inheritance.upcast(@TypeOf(self.proxyPath), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69285: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69285 Inheritance.Declaring(PaymentGatewayData, "PROXYPATH").PROXYPATH; }))) })));
        if (Object.isNull(self.proxyPath)) {
            self.proxyPath = empty;
        }
        self.proxyUserName = Inheritance.upcast(@TypeOf(self.proxyUserName), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69411: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69411 Inheritance.Declaring(PaymentGatewayData, "PROXYUSERNAME").PROXYUSERNAME; }))) })));
        if (Object.isNull(self.proxyUserName)) {
            self.proxyUserName = empty;
        }
        self.proxyPassword = Inheritance.upcast(@TypeOf(self.proxyPassword), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69537: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69537 Inheritance.Declaring(PaymentGatewayData, "PROXYPASSWORD").PROXYPASSWORD; }))) })));
        if (Object.isNull(self.proxyPassword)) {
            self.proxyPassword = empty;
        }
        self.proxyTimeout = Inheritance.upcast(@TypeOf(self.proxyTimeout), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69663: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69663 Inheritance.Declaring(PaymentGatewayData, "PROXYTIMEOUT").PROXYTIMEOUT; }))) })));
        if (Object.isNull(self.proxyTimeout)) {
            self.proxyTimeout = empty;
        }
        self.special1 = Inheritance.upcast(@TypeOf(self.special1), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69789: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69789 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))) })));
        if (Object.isNull(self.special1)) {
            self.special1 = empty;
        }
        self.special2 = Inheritance.upcast(@TypeOf(self.special2), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N69915: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N69915 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))) })));
        if (Object.isNull(self.special2)) {
            self.special2 = empty;
        }
        self.special3 = Inheritance.upcast(@TypeOf(self.special3), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70041: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70041 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))) })));
        if (Object.isNull(self.special3)) {
            self.special3 = empty;
        }
        self.special4 = Inheritance.upcast(@TypeOf(self.special4), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70167: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70167 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))) })));
        if (Object.isNull(self.special4)) {
            self.special4 = empty;
        }
        self.special5 = Inheritance.upcast(@TypeOf(self.special5), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70293: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70293 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))) })));
        if (Object.isNull(self.special5)) {
            self.special5 = empty;
        }
        self.special6 = Inheritance.upcast(@TypeOf(self.special6), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70419: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70419 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))) })));
        if (Object.isNull(self.special6)) {
            self.special6 = empty;
        }
        self.special7 = Inheritance.upcast(@TypeOf(self.special7), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70545: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70545 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))) })));
        if (Object.isNull(self.special7)) {
            self.special7 = empty;
        }
        self.special8 = Inheritance.upcast(@TypeOf(self.special8), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70671: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70671 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))) })));
        if (Object.isNull(self.special8)) {
            self.special8 = empty;
        }
        self.special9 = Inheritance.upcast(@TypeOf(self.special9), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of((jclinit_N70797: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N70797 Inheritance.Declaring(PaymentGatewayData, "SPECIAL9").SPECIAL9; }))) })));
        if (Object.isNull(self.special9)) {
            self.special9 = empty;
        }
        self.lastModified = Inheritance.upcast(@TypeOf(self.lastModified), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of(Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").*)) })));
        if (Object.isNull(self.lastModified)) {
            self.lastModified = empty;
        }
        self.timeEntered = Inheritance.upcast(@TypeOf(self.timeEntered), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Object.toString(Object.of(Inheritance.fieldPointer(EntryData.getInstance().?, "TIMECREATED").*)) })));
        if (Object.isNull(self.timeEntered)) {
            self.timeEntered = empty;
        }
    }
    

    pub fn getStoreName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.storeName);
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn getEnable(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.enable);
    }
    

    pub fn getPaymentMethod(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.paymentMethod);
    }
    

    pub fn getMode(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.mode);
    }
    

    pub fn getTestProtocol(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testProtocol);
    }
    

    pub fn getTestServer(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testServer);
    }
    

    pub fn getTestPort(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testPort);
    }
    

    pub fn getTestPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.testPath);
    }
    

    pub fn getServerProtocol(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.serverProtocol);
    }
    

    pub fn getServer(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.server);
    }
    

    pub fn getServerPort(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.serverPort);
    }
    

    pub fn getServerPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.serverPath);
    }
    

    pub fn getUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.userName);
    }
    

    pub fn getPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.password);
    }
    

    pub fn getProxyProtocol(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyProtocol);
    }
    

    pub fn getProxyServer(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyServer);
    }
    

    pub fn getProxyPath(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyPath);
    }
    

    pub fn getProxyPort(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyPort);
    }
    

    pub fn getProxyUserName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyUserName);
    }
    

    pub fn getProxyPassword(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyPassword);
    }
    

    pub fn getTimeout(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.timeout);
    }
    

    pub fn getProxyTimeout(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.proxyTimeout);
    }
    

    pub fn getSpecial1(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special1);
    }
    

    pub fn getSpecial2(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special2);
    }
    

    pub fn getSpecial3(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special3);
    }
    

    pub fn getSpecial4(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special4);
    }
    

    pub fn getSpecial5(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special5);
    }
    

    pub fn getSpecial6(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special6);
    }
    

    pub fn getSpecial7(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special7);
    }
    

    pub fn getSpecial8(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special8);
    }
    

    pub fn getSpecial9(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.special9);
    }
    

    pub fn getLastModified(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.lastModified);
    }
    

    pub fn getTimeEntered(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.timeEntered);
    }
    

    pub fn setEnable(self: *Self, value: ?*String) void {
        self.enable = value;
    }
    

    pub fn setStoreName(self: *Self, value: ?*String) void {
        self.storeName = value;
    }
    

    pub fn setName(self: *Self, value: ?*String) void {
        self.name = value;
    }
    

    pub fn setPaymentMethod(self: *Self, value: ?*String) void {
        self.paymentMethod = value;
    }
    

    pub fn setMode(self: *Self, value: ?*String) void {
        self.mode = value;
    }
    

    pub fn setTestProtocol(self: *Self, value: ?*String) void {
        self.testProtocol = value;
    }
    

    pub fn setTestServer(self: *Self, value: ?*String) void {
        self.testServer = value;
    }
    

    pub fn setTestPort(self: *Self, value: ?*String) void {
        self.testPort = value;
    }
    

    pub fn setTestPath(self: *Self, value: ?*String) void {
        self.testPath = value;
    }
    

    pub fn setServerProtocol(self: *Self, value: ?*String) void {
        self.serverProtocol = value;
    }
    

    pub fn setServer(self: *Self, value: ?*String) void {
        self.server = value;
    }
    

    pub fn setServerPort(self: *Self, value: ?*String) void {
        self.serverPort = value;
    }
    

    pub fn setServerPath(self: *Self, value: ?*String) void {
        self.serverPath = value;
    }
    

    pub fn setTimeout(self: *Self, value: ?*String) void {
        self.timeout = value;
    }
    

    pub fn setUserName(self: *Self, value: ?*String) void {
        self.userName = value;
    }
    

    pub fn setPassword(self: *Self, value: ?*String) void {
        self.password = value;
    }
    

    pub fn setProxyProtocol(self: *Self, value: ?*String) void {
        self.proxyProtocol = value;
    }
    

    pub fn setProxyServer(self: *Self, value: ?*String) void {
        self.proxyServer = value;
    }
    

    pub fn setProxyPort(self: *Self, value: ?*String) void {
        self.proxyPort = value;
    }
    

    pub fn setProxyPath(self: *Self, value: ?*String) void {
        self.proxyPath = value;
    }
    

    pub fn setProxyUserName(self: *Self, value: ?*String) void {
        self.proxyUserName = value;
    }
    

    pub fn setProxyPassword(self: *Self, value: ?*String) void {
        self.proxyPassword = value;
    }
    

    pub fn setProxyTimeout(self: *Self, value: ?*String) void {
        self.proxyTimeout = value;
    }
    

    pub fn setSpecial1(self: *Self, value: ?*String) void {
        self.special1 = value;
    }
    

    pub fn setSpecial2(self: *Self, value: ?*String) void {
        self.special2 = value;
    }
    

    pub fn setSpecial3(self: *Self, value: ?*String) void {
        self.special3 = value;
    }
    

    pub fn setSpecial4(self: *Self, value: ?*String) void {
        self.special4 = value;
    }
    

    pub fn setSpecial5(self: *Self, value: ?*String) void {
        self.special5 = value;
    }
    

    pub fn setSpecial6(self: *Self, value: ?*String) void {
        self.special6 = value;
    }
    

    pub fn setSpecial7(self: *Self, value: ?*String) void {
        self.special7 = value;
    }
    

    pub fn setSpecial8(self: *Self, value: ?*String) void {
        self.special8 = value;
    }
    

    pub fn setSpecial9(self: *Self, value: ?*String) void {
        self.special9 = value;
    }
    

    pub fn setLastModified(self: *Self, value: ?*String) void {
        self.lastModified = value;
    }
    

    pub fn setTimeEntered(self: *Self, value: ?*String) void {
        self.timeEntered = value;
    }
    

    // throws Exception
    pub fn toHashMap(self: *Self) ?*HashMap {
        return Inheritance.upcast(?*HashMap, Inheritance.call(self, "toHashMap", .{ true }));
    }
    

    // throws Exception
    pub fn toHashMap1(self: *Self, isEncrypted: bool) ?*HashMap {
        const paymentGatewayHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Inheritance.fieldPointer(EntryData.getInstance().?, "ENABLE").*, self.enable });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of(Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").*)), self.storeName });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75476: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75476 Inheritance.Declaring(PaymentGatewayData, "NAME").NAME; }))), self.getName() });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75538: { Inheritance.clinit(PaymentData); break :jclinit_N75538 Inheritance.Declaring(PaymentData, "METHOD").METHOD; }))), self.paymentMethod });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75596: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75596 Inheritance.Declaring(PaymentGatewayData, "MODE").MODE; }))), self.mode });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75654: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75654 Inheritance.Declaring(PaymentGatewayData, "TESTPROTOCOL").TESTPROTOCOL; }))), self.testProtocol });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75712: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75712 Inheritance.Declaring(PaymentGatewayData, "TESTSERVER").TESTSERVER; }))), self.testServer });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75770: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75770 Inheritance.Declaring(PaymentGatewayData, "TESTPORT").TESTPORT; }))), self.testPort });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75828: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75828 Inheritance.Declaring(PaymentGatewayData, "TESTPATH").TESTPATH; }))), self.testPath });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75886: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75886 Inheritance.Declaring(PaymentGatewayData, "SERVERPROTOCOL").SERVERPROTOCOL; }))), self.serverProtocol });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N75944: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N75944 Inheritance.Declaring(PaymentGatewayData, "SERVER").SERVER; }))), self.server });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76002: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76002 Inheritance.Declaring(PaymentGatewayData, "SERVERPORT").SERVERPORT; }))), self.serverPort });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76060: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76060 Inheritance.Declaring(PaymentGatewayData, "SERVERPATH").SERVERPATH; }))), self.serverPath });
        if (isEncrypted) {
            const superCrypt: ?*SuperCrypt = Inheritance.callStatic(SuperCrypt, "create1", .{ (jclinit_N76254: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76254 Inheritance.Declaring(PaymentGatewayData, "CRYPTNUM").CRYPTNUM; }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76315: { Inheritance.clinit(UserData); break :jclinit_N76315 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.userName }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76392: { Inheritance.clinit(UserData); break :jclinit_N76392 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.password }) });
        } else {
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76134: { Inheritance.clinit(UserData); break :jclinit_N76134 Inheritance.Declaring(UserData, "USERNAME").USERNAME; }))), self.userName });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76192: { Inheritance.clinit(UserData); break :jclinit_N76192 Inheritance.Declaring(UserData, "PASSWORD").PASSWORD; }))), self.password });
        }
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76472: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76472 Inheritance.Declaring(PaymentGatewayData, "TIMEOUT").TIMEOUT; }))), self.timeout });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76530: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76530 Inheritance.Declaring(PaymentGatewayData, "PROXYPROTOCOL").PROXYPROTOCOL; }))), self.proxyProtocol });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76588: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76588 Inheritance.Declaring(PaymentGatewayData, "PROXYSERVER").PROXYSERVER; }))), self.proxyServer });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76646: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76646 Inheritance.Declaring(PaymentGatewayData, "PROXYPORT").PROXYPORT; }))), self.proxyPort });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76704: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76704 Inheritance.Declaring(PaymentGatewayData, "PROXYPATH").PROXYPATH; }))), self.proxyPath });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76762: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76762 Inheritance.Declaring(PaymentGatewayData, "PROXYUSERNAME").PROXYUSERNAME; }))), self.proxyUserName });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76820: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76820 Inheritance.Declaring(PaymentGatewayData, "PROXYPASSWORD").PROXYPASSWORD; }))), self.proxyPassword });
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76878: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76878 Inheritance.Declaring(PaymentGatewayData, "PROXYTIMEOUT").PROXYTIMEOUT; }))), self.proxyTimeout });
        if (isEncrypted) {
            const superCrypt: ?*SuperCrypt = Inheritance.callStatic(SuperCrypt, "create1", .{ (jclinit_N77478: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77478 Inheritance.Declaring(PaymentGatewayData, "CRYPTNUM").CRYPTNUM; }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77539: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77539 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special1 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77616: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77616 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special2 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77693: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77693 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special3 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77770: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77770 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special4 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77847: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77847 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special5 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77924: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77924 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special6 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N78001: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N78001 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special7 }) });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N78078: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N78078 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))), Inheritance.call(superCrypt.?, "encrypt", .{ self.special8 }) });
        } else {
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N76952: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N76952 Inheritance.Declaring(PaymentGatewayData, "SPECIAL1").SPECIAL1; }))), self.special1 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77010: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77010 Inheritance.Declaring(PaymentGatewayData, "SPECIAL2").SPECIAL2; }))), self.special2 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77068: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77068 Inheritance.Declaring(PaymentGatewayData, "SPECIAL3").SPECIAL3; }))), self.special3 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77126: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77126 Inheritance.Declaring(PaymentGatewayData, "SPECIAL4").SPECIAL4; }))), self.special4 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77184: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77184 Inheritance.Declaring(PaymentGatewayData, "SPECIAL5").SPECIAL5; }))), self.special5 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77242: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77242 Inheritance.Declaring(PaymentGatewayData, "SPECIAL6").SPECIAL6; }))), self.special6 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77300: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77300 Inheritance.Declaring(PaymentGatewayData, "SPECIAL7").SPECIAL7; }))), self.special7 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77358: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77358 Inheritance.Declaring(PaymentGatewayData, "SPECIAL8").SPECIAL8; }))), self.special8 });
            _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of((jclinit_N77416: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N77416 Inheritance.Declaring(PaymentGatewayData, "SPECIAL9").SPECIAL9; }))), self.special9 });
        }
        _ = Inheritance.call(paymentGatewayHashMap.?, "put", .{ Object.toString(Object.of(Inheritance.fieldPointer(EntryData.getInstance().?, "LASTMODIFIED").*)), self.lastModified });
        return Inheritance.upcast(?*HashMap, paymentGatewayHashMap);
    }
    

    pub fn toVector(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "toVector", .{ true }));
    }
    

    pub fn toVector1(self: *Self, isEncrypted: bool) ?*BasicArrayList {
        const updateVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        _ = Inheritance.call(updateVector.?, "add", .{ self.enable });
        _ = Inheritance.call(updateVector.?, "add", .{ self.storeName });
        _ = Inheritance.call(updateVector.?, "add", .{ self.getName() });
        _ = Inheritance.call(updateVector.?, "add", .{ self.paymentMethod });
        _ = Inheritance.call(updateVector.?, "add", .{ self.mode });
        _ = Inheritance.call(updateVector.?, "add", .{ self.testProtocol });
        _ = Inheritance.call(updateVector.?, "add", .{ self.testServer });
        _ = Inheritance.call(updateVector.?, "add", .{ self.testPort });
        _ = Inheritance.call(updateVector.?, "add", .{ self.testPath });
        _ = Inheritance.call(updateVector.?, "add", .{ self.serverProtocol });
        _ = Inheritance.call(updateVector.?, "add", .{ self.server });
        _ = Inheritance.call(updateVector.?, "add", .{ self.serverPort });
        _ = Inheritance.call(updateVector.?, "add", .{ self.serverPath });
        if (isEncrypted) {
            const superCrypt: ?*SuperCrypt = Inheritance.callStatic(SuperCrypt, "create1", .{ (jclinit_N78922: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N78922 Inheritance.Declaring(PaymentGatewayData, "CRYPTNUM").CRYPTNUM; }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.userName }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.password }) });
        } else {
            _ = Inheritance.call(updateVector.?, "add", .{ self.userName });
            _ = Inheritance.call(updateVector.?, "add", .{ self.password });
        }
        _ = Inheritance.call(updateVector.?, "add", .{ self.timeout });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyProtocol });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyServer });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyPort });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyPath });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyUserName });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyPassword });
        _ = Inheritance.call(updateVector.?, "add", .{ self.proxyTimeout });
        if (isEncrypted) {
            const superCrypt: ?*SuperCrypt = Inheritance.callStatic(SuperCrypt, "create1", .{ (jclinit_N79690: { Inheritance.clinit(PaymentGatewayData); break :jclinit_N79690 Inheritance.Declaring(PaymentGatewayData, "CRYPTNUM").CRYPTNUM; }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special1 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special2 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special3 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special4 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special5 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special6 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special7 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special8 }) });
            _ = Inheritance.call(updateVector.?, "add", .{ Inheritance.call(superCrypt.?, "encrypt", .{ self.special9 }) });
        } else {
            _ = Inheritance.call(updateVector.?, "add", .{ self.special1 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special2 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special3 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special4 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special5 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special6 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special7 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special8 });
            _ = Inheritance.call(updateVector.?, "add", .{ self.special9 });
        }
        return Inheritance.upcast(?*BasicArrayList, updateVector);
    }
    

    // throws Exception
    pub fn getKey(self: *Self) ?Object {
        return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.cast(?Object, Inheritance.callStatic(PaymentGatewayPrimaryKey, "create2", .{ self.getStoreName(), self.getName() }))));
    }
};

