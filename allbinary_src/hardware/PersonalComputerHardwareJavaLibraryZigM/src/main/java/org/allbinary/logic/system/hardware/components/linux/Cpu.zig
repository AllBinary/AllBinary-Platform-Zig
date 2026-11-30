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
// package org.allbinary.logic.system.hardware.components.linux

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FileReader = @import("java/io/FileReader.zig").FileReader;
// const LineNumberReader = @import("java/io/LineNumberReader.zig").LineNumberReader;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const AbFile = @import("org/allbinary/logic/io/file/AbFile.zig").AbFile;
const FilePathData = @import("org/allbinary/logic/io/file/FilePathData.zig").FilePathData;
const SubDirectory = @import("org/allbinary/logic/io/file/directory/SubDirectory.zig").SubDirectory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CpuInterface = @import("org/allbinary/logic/system/hardware/components/interfaces/CpuInterface.zig").CpuInterface;
const HardwareComponentInterface = @import("org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface.zig").HardwareComponentInterface;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const CpuInfo = @import("org/allbinary/logic/system/hardware/components/linux/CpuInfo.zig").CpuInfo;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const Cpu = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.hardware.components.linux.Cpu";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    CPUFILE: ?*String = null,
    cpuHashMap: ?*HashMap = null,
    // Implements CpuInterface
    // Implements HardwareComponentInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.CPUFILE = String.literal("/proc/cpuinfo");
        this.cpuHashMap = null;
    }
    

    pub fn create1(filePath: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(filePath);
        return this;
    }

    pub fn jinit1(this: *Self, filePath: ?*String) void {
        _ = &this;
        this.initFields();
        _ = Inheritance.call(this, "init", .{ filePath });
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
        _ = Inheritance.call(this, "init", .{ this.CPUFILE });
    }
    

    // throws Exception
    pub fn init(self: *Self, filePath: ?*String) void {
        const lineNumberReader: ?*LineNumberReader = null;
        { // try
            _ = Inheritance.call(self, "init", .{ lineNumberReader, filePath });
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66568: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66568 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "OS").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Cpu Data: ") }).?, "append", .{ Object.toString(Object.of(self)) }))), self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").*, e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    // throws Exception
    pub fn init2(self: *Self, lineNumberReaderParameter: ?*LineNumberReader, filePath: ?*String) void {
        var lineNumberReader = lineNumberReaderParameter;
        { // try
            const fileReader: ?*FileReader = Inheritance.callStatic(FileReader, "create1", .{ filePath });
            lineNumberReader = Inheritance.callStatic(LineNumberReader, "create1", .{ fileReader });
            self.cpuHashMap = Inheritance.upcast(@TypeOf(self.cpuHashMap), Inheritance.receiverOf(StdUtil.getInstance().?, "createHashMap").createHashMap());
            if (Object.isNull(lineNumberReader)) {
                const fileVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(SubDirectory.getInstance().?, "search", .{ filePath, Inheritance.callStatic(AbFile, "createAbFile", .{ Inheritance.fieldPointer(FilePathData.getInstance().?, "PATH_START").* }) }));
                if (Inheritance.call((jclinit_N67162: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67162 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "OS").* })) {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("Cpu File BasicArrayList Size: ") }).?, "appendint", .{ fileVector.?.size() }))), self, Inheritance.fieldPointer(self.commonStrings.?, "CONSTRUCTOR").* });
                }
                if (!fileVector.?.isEmpty()) {
                    const file: ?*AbFile = Inheritance.upcast(?*AbFile, Inheritance.cast(?*AbFile, Inheritance.call(fileVector.?, "get", .{ 0 })));
                    lineNumberReader = Inheritance.callStatic(LineNumberReader, "create1", .{ Inheritance.callStatic(FileReader, "create1", .{ file.?.getPath() }) });
                }
            }
            if (!Object.isNull(lineNumberReader)) {
                var nextLine: ?*String = Inheritance.upcast(?*String, lineNumberReader.?.readLine());
                while (!Object.isNull(nextLine)) {
                    const index: i32 = Inheritance.call(nextLine.?, "indexOf", .{ ':' });
                    if (index >= 0) {
                        const key: ?*String = Inheritance.upcast(?*String, nextLine.?.substring2(0, index));
                        const valueIndex: i32 = index + 1;
                        const value: ?*String = Inheritance.upcast(?*String, nextLine.?.substring2(valueIndex, nextLine.?.length()));
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N67833: { Inheritance.clinit(CpuInfo); break :jclinit_N67833 Inheritance.Declaring(CpuInfo, "PROCESSOR").PROCESSOR; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N67880: { Inheritance.clinit(CpuInfo); break :jclinit_N67880 Inheritance.Declaring(CpuInfo, "PROCESSOR").PROCESSOR; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N67939: { Inheritance.clinit(CpuInfo); break :jclinit_N67939 Inheritance.Declaring(CpuInfo, "VENDORID").VENDORID; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N67986: { Inheritance.clinit(CpuInfo); break :jclinit_N67986 Inheritance.Declaring(CpuInfo, "VENDORID").VENDORID; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68045: { Inheritance.clinit(CpuInfo); break :jclinit_N68045 Inheritance.Declaring(CpuInfo, "CPUFAMILY").CPUFAMILY; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68092: { Inheritance.clinit(CpuInfo); break :jclinit_N68092 Inheritance.Declaring(CpuInfo, "CPUFAMILY").CPUFAMILY; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68151: { Inheritance.clinit(CpuInfo); break :jclinit_N68151 Inheritance.Declaring(CpuInfo, "MODEL").MODEL; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68198: { Inheritance.clinit(CpuInfo); break :jclinit_N68198 Inheritance.Declaring(CpuInfo, "MODEL").MODEL; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68257: { Inheritance.clinit(CpuInfo); break :jclinit_N68257 Inheritance.Declaring(CpuInfo, "MODELNAME").MODELNAME; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68304: { Inheritance.clinit(CpuInfo); break :jclinit_N68304 Inheritance.Declaring(CpuInfo, "MODELNAME").MODELNAME; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68363: { Inheritance.clinit(CpuInfo); break :jclinit_N68363 Inheritance.Declaring(CpuInfo, "STEPPING").STEPPING; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68410: { Inheritance.clinit(CpuInfo); break :jclinit_N68410 Inheritance.Declaring(CpuInfo, "STEPPING").STEPPING; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68469: { Inheritance.clinit(CpuInfo); break :jclinit_N68469 Inheritance.Declaring(CpuInfo, "CPUMHZ").CPUMHZ; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68516: { Inheritance.clinit(CpuInfo); break :jclinit_N68516 Inheritance.Declaring(CpuInfo, "CPUMHZ").CPUMHZ; }), value });
                        }
                        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(key.?, "indexOf", .{ Object.toString(Object.of((jclinit_N68575: { Inheritance.clinit(CpuInfo); break :jclinit_N68575 Inheritance.Declaring(CpuInfo, "CACHESIZE").CACHESIZE; }))) }), 0)) {
                            _ = Inheritance.call(self.cpuHashMap.?, "put", .{ (jclinit_N68622: { Inheritance.clinit(CpuInfo); break :jclinit_N68622 Inheritance.Declaring(CpuInfo, "CACHESIZE").CACHESIZE; }), value });
                        }
                    }
                    nextLine = Inheritance.upcast(@TypeOf(nextLine), lineNumberReader.?.readLine());
                }
            }
        }
        { // finally
            if (!Object.isNull(lineNumberReader)) {
                _ = lineNumberReader.?.close();
            }
        }
    }
    

    pub fn getProcessor(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N68814: { Inheritance.clinit(CpuInfo); break :jclinit_N68814 Inheritance.Declaring(CpuInfo, "PROCESSOR").PROCESSOR; }) }))));
    }
    

    pub fn getVendorId(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N68898: { Inheritance.clinit(CpuInfo); break :jclinit_N68898 Inheritance.Declaring(CpuInfo, "VENDORID").VENDORID; }) }))));
    }
    

    pub fn getCpuFamily(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N68982: { Inheritance.clinit(CpuInfo); break :jclinit_N68982 Inheritance.Declaring(CpuInfo, "CPUFAMILY").CPUFAMILY; }) }))));
    }
    

    pub fn getModel(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N69066: { Inheritance.clinit(CpuInfo); break :jclinit_N69066 Inheritance.Declaring(CpuInfo, "MODEL").MODEL; }) }))));
    }
    

    pub fn getModelName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N69150: { Inheritance.clinit(CpuInfo); break :jclinit_N69150 Inheritance.Declaring(CpuInfo, "MODELNAME").MODELNAME; }) }))));
    }
    

    pub fn getStepping(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N69234: { Inheritance.clinit(CpuInfo); break :jclinit_N69234 Inheritance.Declaring(CpuInfo, "STEPPING").STEPPING; }) }))));
    }
    

    pub fn getCpuSpeed(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N69318: { Inheritance.clinit(CpuInfo); break :jclinit_N69318 Inheritance.Declaring(CpuInfo, "CPUMHZ").CPUMHZ; }) }))));
    }
    

    pub fn getCacheSize(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(self.cpuHashMap.?, "get", .{ (jclinit_N69402: { Inheritance.clinit(CpuInfo); break :jclinit_N69402 Inheritance.Declaring(CpuInfo, "CACHESIZE").CACHESIZE; }) }))));
    }
    

    pub fn compareTo__CpuInterface(self: *Self, cpuInterface: ?*CpuInterface) bool {
        _ = cpuInterface;
        _ = &self;
        return true;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn compareTo__HardwareComponentInterface(self: *Self, componentInterface: ?*HardwareComponentInterface) bool {
        _ = componentInterface;
        _ = &self;
        return true;
    }
    

    pub fn toString(self: *Self) ?*String {
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, CommonLabels.getInstance());
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const stringMaker: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N69755: { Inheritance.clinit(CpuInfo); break :jclinit_N69755 Inheritance.Declaring(CpuInfo, "PROCESSOR").PROCESSOR; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getProcessor() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N69890: { Inheritance.clinit(CpuInfo); break :jclinit_N69890 Inheritance.Declaring(CpuInfo, "VENDORID").VENDORID; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getVendorId() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70025: { Inheritance.clinit(CpuInfo); break :jclinit_N70025 Inheritance.Declaring(CpuInfo, "CPUFAMILY").CPUFAMILY; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getCpuFamily() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70160: { Inheritance.clinit(CpuInfo); break :jclinit_N70160 Inheritance.Declaring(CpuInfo, "MODEL").MODEL; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getModel() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70295: { Inheritance.clinit(CpuInfo); break :jclinit_N70295 Inheritance.Declaring(CpuInfo, "MODELNAME").MODELNAME; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getModelName() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70430: { Inheritance.clinit(CpuInfo); break :jclinit_N70430 Inheritance.Declaring(CpuInfo, "STEPPING").STEPPING; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getStepping() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70565: { Inheritance.clinit(CpuInfo); break :jclinit_N70565 Inheritance.Declaring(CpuInfo, "CPUMHZ").CPUMHZ; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getCpuSpeed() });
        _ = Inheritance.call(stringMaker.?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "NEW_LINE").* });
        _ = Inheritance.call(Inheritance.call(Inheritance.call(stringMaker.?, "append", .{ Object.toString(Object.of((jclinit_N70700: { Inheritance.clinit(CpuInfo); break :jclinit_N70700 Inheritance.Declaring(CpuInfo, "CACHESIZE").CACHESIZE; }))) }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "COLON_SEP").* }).?, "append", .{ self.getCacheSize() });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringMaker)));
    }
};

