// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.logic.io.file

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayOutputStream = @import("java/io/ByteArrayOutputStream.zig").ByteArrayOutputStream;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const OutputStream = @import("java/io/OutputStream.zig").OutputStream;
const Reader = @import("java/io/Reader.zig").Reader;
const Writer = @import("java/io/Writer.zig").Writer;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullOutputStream = @import("org/allbinary/logic/io/NullOutputStream.zig").NullOutputStream;
const NullReader = @import("org/allbinary/logic/io/NullReader.zig").NullReader;
const NullWriter = @import("org/allbinary/logic/io/NullWriter.zig").NullWriter;
const StreamUtil = @import("org/allbinary/logic/io/StreamUtil.zig").StreamUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const SimpleFileUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.io.file.SimpleFileUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    NULL_WRITER: ?*Writer = null,
    NULL_READER: ?*Reader = null,
    commonStrings: ?*CommonStrings = null,
    nullUtil: ?*NullUtil = null,
    streamUtil: ?*StreamUtil = null,
    var instance: ?*SimpleFileUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = SimpleFileUtil.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.NULL_WRITER = Inheritance.upcast(?*Writer, SimpleFileUtil.nullWriter());
        this.NULL_READER = Inheritance.upcast(?*Reader, SimpleFileUtil.nullReader());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.streamUtil = Inheritance.upcast(?*StreamUtil, StreamUtil.getInstance());
    }

    pub fn create() *Self {
        Self.jclinit();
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
    

    pub fn getInstance() ?*SimpleFileUtil {
        Self.jclinit();
        return Inheritance.upcast(?*SimpleFileUtil, Inheritance.upcast(?*SimpleFileUtil, SimpleFileUtil.instance));
    }
    

    pub fn nullOutputStream() ?*OutputStream {
        Self.jclinit();
        return Inheritance.upcast(?*OutputStream, Inheritance.upcast(?*OutputStream, (jclinit_N66146: { Inheritance.clinit(NullOutputStream); break :jclinit_N66146 Inheritance.Declaring(NullOutputStream, "NULL_OUTPUT_STREAM").NULL_OUTPUT_STREAM; })));
    }
    

    pub fn nullWriter() ?*Writer {
        Self.jclinit();
        return Inheritance.upcast(?*Writer, Inheritance.upcast(?*Writer, (jclinit_N66200: { Inheritance.clinit(NullWriter); break :jclinit_N66200 Inheritance.Declaring(NullWriter, "NULL_WRITER").NULL_WRITER; })));
    }
    

    pub fn nullReader() ?*Reader {
        Self.jclinit();
        return Inheritance.upcast(?*Reader, Inheritance.upcast(?*Reader, (jclinit_N66254: { Inheritance.clinit(NullReader); break :jclinit_N66254 Inheritance.Declaring(NullReader, "NULL_READER").NULL_READER; })));
    }
    

    pub fn loadFileAsList(self: *Self, inputStream: ?*InputStream, max: i32, byteArray1: []i8) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, Inheritance.call(self, "loadFileAsListReturnLine", .{ inputStream, max, byteArray1, 0 }));
    }
    

    pub fn loadFileAsListReturnLine(self: *Self, inputStream: ?*InputStream, max: i32, byteArray1: []i8, includeReturnLine: i32) ?*BasicArrayList {
        const stringList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        if (Object.isNull(inputStream)) {
            return Inheritance.upcast(?*BasicArrayList, stringList);
        }
        var byteArray: []i8 = Inheritance.fieldPointer(self.nullUtil.?, "NULL_BYTE_ARRAY").*;
        { // try
            const outputStream2: ?*ByteArrayOutputStream = Inheritance.callStatic(ByteArrayOutputStream, "create1", .{ max });
            byteArray = Inheritance.upcast(@TypeOf(byteArray), Inheritance.call(self.streamUtil.?, "getByteArray", .{ inputStream, outputStream2, byteArray1 }));
            _ = Inheritance.call(self.streamUtil.?, "close", .{ inputStream });
        }
        // catch (Exception e):
//             _ = Inheritance.call(self.streamUtil.?, "close", .{ inputStream });
//             _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(self.commonStrings.?, "ADD").*, e });
        if (Object.isNull(byteArray)) {
            return Inheritance.upcast(?*BasicArrayList, stringList);
        }
        const size: i32 = @as(i32, @intCast(byteArray.len));
        var index: i32 = 0;
        var startIndex: i32 = 0;
        var returnLine: i32 = 0;
        while (index < size) {
            startIndex = index;
            while (index < size - 1 and byteArray[@intCast(index)] != Inheritance.number(i8, '\n')) {
                index += 1;
            }
            if (includeReturnLine == 0) {
                if (index > 0 and byteArray[@intCast(index - 1)] == Inheritance.number(i8, '\r')) {
                    returnLine = 1;
                } else {
                    returnLine = 0;
                }
            }
            const s: ?*String = Inheritance.callStatic(String, "create3", .{ byteArray, startIndex, (index + includeReturnLine - returnLine - startIndex) });
            _ = Inheritance.call(stringList.?, "add", .{ s });
            index += 1;
        }
        return Inheritance.upcast(?*BasicArrayList, stringList);
    }
    

    pub fn createStringFromArrayOfStrings(self: *Self, stringArray: []?*String) ?*String {
        _ = &self;
        const stringMaker: ?*StringMaker = StringMaker.create();
        const size: i32 = @as(i32, @intCast(stringArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(stringMaker.?, "append", .{ stringArray[@intCast(index)] });
            }
        }
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringMaker)));
    }
};

