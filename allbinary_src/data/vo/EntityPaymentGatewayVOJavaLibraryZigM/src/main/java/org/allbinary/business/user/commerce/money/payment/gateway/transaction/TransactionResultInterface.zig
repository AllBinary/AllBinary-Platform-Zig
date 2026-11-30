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
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;

// Java interface: an implementation is a pointer and a table of functions
pub const TransactionResultInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface";
    pointer: *anyopaque,
    object: Object,
    toStringFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getValuesFn: *const fn (interface_pointer: *anyopaque) ?*BasicArrayList,
    getResultFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPnRefFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getRespMsgFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getAvsAddrFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getAvsZipFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getOrigResultFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getStatusFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFraudCodeFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getFraudMsgFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getErrCodeFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getScoreFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getReason1Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getReason2Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getReason3Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException1Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException2Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException3Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException4Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException5Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException6Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getException7Fn: *const fn (interface_pointer: *anyopaque) ?*String,

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    pub fn getValues(self: *Self) ?*BasicArrayList {
        return self.getValuesFn(self.pointer);
    }

    pub fn getResult(self: *Self) ?*String {
        return self.getResultFn(self.pointer);
    }

    pub fn getPnRef(self: *Self) ?*String {
        return self.getPnRefFn(self.pointer);
    }

    pub fn getRespMsg(self: *Self) ?*String {
        return self.getRespMsgFn(self.pointer);
    }

    pub fn getAvsAddr(self: *Self) ?*String {
        return self.getAvsAddrFn(self.pointer);
    }

    pub fn getAvsZip(self: *Self) ?*String {
        return self.getAvsZipFn(self.pointer);
    }

    pub fn getOrigResult(self: *Self) ?*String {
        return self.getOrigResultFn(self.pointer);
    }

    pub fn getStatus(self: *Self) ?*String {
        return self.getStatusFn(self.pointer);
    }

    pub fn getFraudCode(self: *Self) ?*String {
        return self.getFraudCodeFn(self.pointer);
    }

    pub fn getFraudMsg(self: *Self) ?*String {
        return self.getFraudMsgFn(self.pointer);
    }

    pub fn getErrCode(self: *Self) ?*String {
        return self.getErrCodeFn(self.pointer);
    }

    pub fn getScore(self: *Self) ?*String {
        return self.getScoreFn(self.pointer);
    }

    pub fn getReason1(self: *Self) ?*String {
        return self.getReason1Fn(self.pointer);
    }

    pub fn getReason2(self: *Self) ?*String {
        return self.getReason2Fn(self.pointer);
    }

    pub fn getReason3(self: *Self) ?*String {
        return self.getReason3Fn(self.pointer);
    }

    pub fn getException1(self: *Self) ?*String {
        return self.getException1Fn(self.pointer);
    }

    pub fn getException2(self: *Self) ?*String {
        return self.getException2Fn(self.pointer);
    }

    pub fn getException3(self: *Self) ?*String {
        return self.getException3Fn(self.pointer);
    }

    pub fn getException4(self: *Self) ?*String {
        return self.getException4Fn(self.pointer);
    }

    pub fn getException5(self: *Self) ?*String {
        return self.getException5Fn(self.pointer);
    }

    pub fn getException6(self: *Self) ?*String {
        return self.getException6Fn(self.pointer);
    }

    pub fn getException7(self: *Self) ?*String {
        return self.getException7Fn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "toString").toString());
            }
            fn getValues(interface_pointer: *anyopaque) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(implementation, "getValues").getValues());
            }
            fn getResult(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getResult").getResult());
            }
            fn getPnRef(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPnRef").getPnRef());
            }
            fn getRespMsg(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getRespMsg").getRespMsg());
            }
            fn getAvsAddr(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getAvsAddr").getAvsAddr());
            }
            fn getAvsZip(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getAvsZip").getAvsZip());
            }
            fn getOrigResult(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getOrigResult").getOrigResult());
            }
            fn getStatus(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getStatus").getStatus());
            }
            fn getFraudCode(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFraudCode").getFraudCode());
            }
            fn getFraudMsg(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getFraudMsg").getFraudMsg());
            }
            fn getErrCode(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getErrCode").getErrCode());
            }
            fn getScore(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getScore").getScore());
            }
            fn getReason1(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getReason1").getReason1());
            }
            fn getReason2(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getReason2").getReason2());
            }
            fn getReason3(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getReason3").getReason3());
            }
            fn getException1(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException1").getException1());
            }
            fn getException2(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException2").getException2());
            }
            fn getException3(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException3").getException3());
            }
            fn getException4(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException4").getException4());
            }
            fn getException5(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException5").getException5());
            }
            fn getException6(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException6").getException6());
            }
            fn getException7(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getException7").getException7());
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .toStringFn = Methods.toString, .getValuesFn = Methods.getValues, .getResultFn = Methods.getResult, .getPnRefFn = Methods.getPnRef, .getRespMsgFn = Methods.getRespMsg, .getAvsAddrFn = Methods.getAvsAddr, .getAvsZipFn = Methods.getAvsZip, .getOrigResultFn = Methods.getOrigResult, .getStatusFn = Methods.getStatus, .getFraudCodeFn = Methods.getFraudCode, .getFraudMsgFn = Methods.getFraudMsg, .getErrCodeFn = Methods.getErrCode, .getScoreFn = Methods.getScore, .getReason1Fn = Methods.getReason1, .getReason2Fn = Methods.getReason2, .getReason3Fn = Methods.getReason3, .getException1Fn = Methods.getException1, .getException2Fn = Methods.getException2, .getException3Fn = Methods.getException3, .getException4Fn = Methods.getException4, .getException5Fn = Methods.getException5, .getException6Fn = Methods.getException6, .getException7Fn = Methods.getException7 };
        return this;
    }
};

