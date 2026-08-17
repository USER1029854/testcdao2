// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://QmV2rmmYSQGwNf5RHqqbsWoLCiJ6r1KfwJE3witoaLeLJq
pragma solidity 0.8.30;

contract Contract {

    event 8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0;
    event c7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2;

    unknown var1__1; // Slot #5
    unknown var2__2; // Slot #7
    unknown var3__3; // Slot #2
    unknown var4__4; // Slot #4
    uint256 var5__5; // Slot #3
    unknown var6__6; // Slot #1
    unknown var7__7; // Slot #0
    unknown var8__8; // Slot #75276140696391174450305814049576319106646922510300487059720162673006384432776

    // error 118cdaa7
    // error 1e4fbdf7
    // error d7e6bcf8
    // error f92ee8a9

    fallback() external payable {
        require((msg.data.length < 0x4) == 0);
        undefined local1 = msg.data >>> 0xe0; // #refs 31
        if (msg.sig == 00640c2e) {
            $00640c2e();
        } else {
            if (msg.sig == 2e340599) {
                $2e340599();
            } else {
                if (msg.sig == 36d33f44) {
                    $36d33f44();
                } else {
                    if (msg.sig == 4162169f) {
                        $4162169f();
                    } else {
                        if (msg.sig == 57d775f8) {
                            $57d775f8();
                        } else {
                            if (msg.sig == 5db5790e) {
                                $5db5790e();
                            } else {
                                if (msg.sig == 5db854b0) {
                                    $5db854b0();
                                } else {
                                    if (msg.sig == 5fcca022) {
                                        $5fcca022();
                                    } else {
                                        if (msg.sig == 61d027b3) {
                                            $61d027b3();
                                        } else {
                                            if (msg.sig == 715018a6) {
                                                $715018a6();
                                            } else {
                                                if (msg.sig == 815e1ac2) {
                                                    $815e1ac2();
                                                } else {
                                                    if (msg.sig == 87d66e58) {
                                                        $87d66e58();
                                                    } else {
                                                        if (msg.sig == 8da5cb5b) {
                                                            $8da5cb5b();
                                                        } else {
                                                            if (msg.sig == bc3b2b12) {
                                                                $bc3b2b12();
                                                            } else {
                                                                if (msg.sig == c9fa8b2a) {
                                                                    $c9fa8b2a();
                                                                } else {
                                                                    if (msg.sig == e4fc6b6d) {
                                                                        $e4fc6b6d();
                                                                    } else {
                                                                        if (msg.sig == eb990c59) {
                                                                            $eb990c59();
                                                                        } else {
                                                                            if (msg.sig == f2fde38b) {
                                                                                $f2fde38b();
                                                                            } else {
                                                                                if (msg.sig == f7982243) {
                                                                                    $f7982243();
                                                                                } else {
                                                                                    if (msg.sig == fc0c546a) {
                                                                                        $fc0c546a();
                                                                                    } else {
                                                                                        if (msg.sig == fe3fbbad) {
                                                                                            $fe3fbbad();
                                                                                        } else {
                                                                                            revert();
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    function 00640c2e(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_1;
            }
            revert();
        }
        revert();
    }

    function 2e340599(/*no signature*/) public payable returns (unknown, unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 < var_2) == 0 == 0) {
                    if ((local2 < var_2) == 0 == 0) {
                        return (storage[(_arg0 << 0x1) + keccak256(0x7)], storage[(_arg0 << 0x1) + keccak256(0x7) + 0x1]);
                    }
                    revert 4e487b71(0x32);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 36d33f44(/*no signature*/) public payable returns (uint256) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = 0x0; // #refs 4
                    undefined local4 = var_2; // #refs 10
                    if ((local3 < local4) == 0) {
                        return 0x0;
                    }
                    undefined local5 = (0x1 << 0xa0) - 0x1 & local2; // #refs 10
                    if ((local3 < var_2) == 0 == 0) {
                        if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local3 << 0x1) + keccak256(0x7)]) != local5) {
                            undefined local6 = 0x1 + local3; // #refs 3
                            if ((local6 < local4) == 0) {
                                return 0x0;
                            }
                            if ((local6 < var_2) == 0 == 0) {
                                if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local6 << 0x1) + keccak256(0x7)]) != local5) {
                                    undefined local7 = 0x1 + local6; // #refs 3
                                    if ((local7 < local4) == 0) {
                                        return 0x0;
                                    }
                                    if ((local7 < var_2) == 0 == 0) {
                                        if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local7 << 0x1) + keccak256(0x7)]) != local5) {
                                            undefined local8 = 0x1 + local7; // #refs 3
                                            if ((local8 < local4) == 0) {
                                                return 0x0;
                                            }
                                            if ((local8 < var_2) == 0 == 0) {
                                                if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local8 << 0x1) + keccak256(0x7)]) != local5) {
                                                    undefined local9 = 0x1 + local8; // #refs 3
                                                    if ((local9 < local4) == 0) {
                                                        return 0x0;
                                                    }
                                                    if ((local9 < var_2) == 0 == 0) {
                                                        if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local9 << 0x1) + keccak256(0x7)]) != local5) {
                                                            undefined local10 = 0x1 + local9; // #refs 3
                                                            if ((local10 < local4) == 0) {
                                                                return 0x0;
                                                            }
                                                            if ((local10 < var_2) == 0 == 0) {
                                                                if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local10 << 0x1) + keccak256(0x7)]) != local5) {
                                                                    undefined local11 = 0x1 + local10; // #refs 3
                                                                    if ((local11 < local4) == 0) {
                                                                        return 0x0;
                                                                    }
                                                                    if ((local11 < var_2) == 0 == 0) {
                                                                        if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local11 << 0x1) + keccak256(0x7)]) != local5) {
                                                                            undefined local12 = 0x1 + local11; // #refs 3
                                                                            if ((local12 < local4) == 0) {
                                                                                return 0x0;
                                                                            }
                                                                            if ((local12 < var_2) == 0 == 0) {
                                                                                if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local12 << 0x1) + keccak256(0x7)]) != local5) {
                                                                                    undefined local13 = 0x1 + local12; // #refs 3
                                                                                    if ((local13 < local4) == 0) {
                                                                                        return 0x0;
                                                                                    }
                                                                                    if ((local13 < var_2) == 0 == 0) {
                                                                                        if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local13 << 0x1) + keccak256(0x7)]) != local5) {
                                                                                            undefined local14 = 0x1 + local13; // #refs 3
                                                                                            if ((local14 < local4) == 0) {
                                                                                                return 0x0;
                                                                                            }
                                                                                            if ((local14 < var_2) == 0 == 0) {
                                                                                                if (((0x1 << 0xa0) - 0x1 & storage[0x1 + (local14 << 0x1) + keccak256(0x7)]) != local5) {
                                                                                                    undefined local15 = 0x1 + local14; // #refs 1
                                                                                                    if ((local15 < local4) == 0) {
                                                                                                        return 0x0;
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                            revert 4e487b71(0x32);
                                                                                        }
                                                                                    }
                                                                                    revert 4e487b71(0x32);
                                                                                }
                                                                            }
                                                                            revert 4e487b71(0x32);
                                                                        }
                                                                    }
                                                                    revert 4e487b71(0x32);
                                                                }
                                                            }
                                                            revert 4e487b71(0x32);
                                                        }
                                                    }
                                                    revert 4e487b71(0x32);
                                                }
                                            }
                                            revert 4e487b71(0x32);
                                        }
                                    }
                                    revert 4e487b71(0x32);
                                }
                            }
                            revert 4e487b71(0x32);
                        }
                    }
                    revert 4e487b71(0x32);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 4162169f(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_3;
            }
            revert();
        }
        revert();
    }

    function 57d775f8(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_4;
            }
            revert();
        }
    }

    function 5db5790e(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    if ((_arg0 > 0x64) == 0) {
                        var_5 = _arg0;
                        return;
                    }
                }
                revert 118cdaa7(msg.sender);
            }
        }
    }

    function 5db854b0(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x80) == 0) {
                if ((_arg1 - _arg1 == 0 == 0) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        undefined local4 = memory[0x40]; // #refs 3
                        undefined local9 = keccak256(_arg0, 0x6); // #refs 1
                        storage[keccak256(_arg0, 0x6)] = memory[local4] == 0 == 0 & 0xff | storage[local9] & ~0xff;
                        storage[keccak256(_arg0, 0x6) + 0x1] = memory[local4 + 0x20];
                        storage[keccak256(_arg0, 0x6) + 0x2] = memory[local4 + 0x40];
                        return;
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

    function 5fcca022(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_5;
            }
        }
    }

    function 61d027b3(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_6;
            }
        }
    }

    function 715018a6(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    storage[this.code[0xc99:(0xc99+0x20)]] = storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                    undefined local4 = 0x0; // #refs 1
                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local4);
                    return;
                }
                revert 118cdaa7(msg.sender);
            }
        }
    }

    function 815e1ac2(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        if ((0x1 << 0xa0) - 0x1 & local2 == 0 == 0) {
                            var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                            return;
                        }
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

    function 87d66e58(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    var_4 = msg.data[0x4];
                    var_1 = _arg1;
                    return;
                }
                revert 118cdaa7(msg.sender);
            }
        }
    }

    function 8da5cb5b(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return storage[this.code[0xc99:(0xc99+0x20)]];
            }
        }
    }

    function bc3b2b12(/*no signature*/) public payable returns (unknown, unknown, unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = keccak256(_arg0, 0x6); // #refs 1
                undefined local3 = memory[0x40]; // #refs 1
                return (storage[keccak256(_arg0, 0x6)], storage[keccak256(_arg0, 0x6) + 0x1], storage[keccak256(_arg0, 0x6) + 0x2]);
            }
        }
    }

    function c9fa8b2a(/*no signature*/) public payable returns (uint256) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = memory[0x40]; // #refs 8
                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local2,0x4,local2,0x20) == 0 == 0) {
                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local2,0x4,local2,0x20) == 0) {
                        undefined local5 = 0x0; // #refs 1
                        if ((local5 * _arg0 / local5 == _arg0 | local5 == 0) == 0 == 0) {
                            return 0x0;
                        }
                        revert 4e487b71(0x11);
                    }
                    if ((0x20 > returndatasize()) == 0) {
                        undefined local8 = memory[local2]; // #refs 1
                        if ((local8 * _arg0 / local8 == _arg0 | local8 == 0) == 0 == 0) {
                            return memory[0x80] * _arg0 / 0xf4240;
                        }
                        revert 4e487b71(0x11);
                    }
                    if ((local2 + (returndatasize() + 0x1f & ~0x1f) > 0xffffffffffffffff | local2 + (returndatasize() + 0x1f & ~0x1f) < local2) == 0) {
                        if ((local2 + returndatasize() - local2 < 0x20) == 0) {
                            undefined local8 = memory[local2]; // #refs 1
                            if ((local8 * _arg0 / local8 == _arg0 | local8 == 0) == 0 == 0) {
                                return memory[memory[0x40]:(memory[0x40]+0x20)];
                            }
                            revert 4e487b71(0x11);
                        }
                    }
                    revert 4e487b71(0x41);
                }
                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
            }
        }
    }

    function e4fc6b6d(/*no signature*/) public payable returns (uint256) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                undefined local2 = var_1; // #refs 1
                if ((local2 > block.number) == 0) {
                    if ((local2 > local2 + var_4) == 0) {
                        var_1 += var_4;
                        undefined local4 = 0x0; // #refs 1
                        if ((local4 < var_2) == 0 == 0) {
                        }
                        undefined local5 = var_2 == 0 == 0; // #refs 1
                        if (local5 == 0) {
                            if (local5 == 0) {
                                if (local5 == 0) {
                                    return 0x1;
                                }
                                if (var_2 == 0 == 0) {
                                    undefined local6 = memory[0x40]; // #refs 8
                                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local6,0x4,local6,0x20) == 0 == 0) {
                                        if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local6,0x4,local6,0x20) == 0) {
                                            undefined local9 = 0x0; // #refs 1
                                            if ((local9 * var_8 / local9 == var_8 | local9 == 0) == 0 == 0) {
                                                undefined local13 = local9 * var_8 / 0xf4240; // #refs 1
                                                if ((local13 * var_5 / local13 == var_5 | local13 == 0) == 0 == 0) {
                                                    if (address((0x1 << 0xa0) - 0x1 & var_6).code.length == 0 == 0) {
                                                        undefined local16 = memory[0x40]; // #refs 4
                                                        if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local16,0x44,local16,0x0) == 0 == 0) {
                                                            if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local16,0x44,local16,0x0) == 0) {
                                                                return 0x1;
                                                            }
                                                            return 0x1;
                                                        }
                                                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                    }
                                                }
                                                revert 4e487b71(0x11);
                                            }
                                            revert 4e487b71(0x11);
                                        }
                                        if ((0x20 > returndatasize()) == 0) {
                                            undefined local12 = memory[local6]; // #refs 1
                                            if ((local12 * var_8 / local12 == var_8 | local12 == 0) == 0 == 0) {
                                                undefined local16 = local12 * var_8 / 0xf4240; // #refs 1
                                                if ((local16 * var_5 / local16 == var_5 | local16 == 0) == 0 == 0) {
                                                    if (address((0x1 << 0xa0) - 0x1 & var_6).code.length == 0 == 0) {
                                                        undefined local19 = memory[0x40]; // #refs 4
                                                        if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local19,0x44,local19,0x0) == 0 == 0) {
                                                            if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local19,0x44,local19,0x0) == 0) {
                                                                return 0x1;
                                                            }
                                                            return 0x1;
                                                        }
                                                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                    }
                                                }
                                                revert 4e487b71(0x11);
                                            }
                                            revert 4e487b71(0x11);
                                        }
                                        if ((local6 + (returndatasize() + 0x1f & ~0x1f) > 0xffffffffffffffff | local6 + (returndatasize() + 0x1f & ~0x1f) < local6) == 0) {
                                            if ((local6 + returndatasize() - local6 < 0x20) == 0) {
                                                undefined local12 = memory[local6]; // #refs 1
                                                if ((local12 * var_8 / local12 == var_8 | local12 == 0) == 0 == 0) {
                                                    undefined local16 = local12 * var_8 / 0xf4240; // #refs 1
                                                    if ((local16 * var_5 / local16 == var_5 | local16 == 0) == 0 == 0) {
                                                        if (address((0x1 << 0xa0) - 0x1 & var_6).code.length == 0 == 0) {
                                                            undefined local19 = memory[0x40]; // #refs 4
                                                            if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local19,0x44,local19,0x0) == 0 == 0) {
                                                                if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local19,0x44,local19,0x0) == 0) {
                                                                    return memory[memory[0x40]:(memory[0x40]+0x20)];
                                                                }
                                                                if ((local19 + (0x0 + 0x1f & ~0x1f) > 0xffffffffffffffff | local19 + (0x0 + 0x1f & ~0x1f) < local19) == 0) {
                                                                    return memory[memory[0x40]:(memory[0x40]+0x20)];
                                                                }
                                                                revert 4e487b71(0x41);
                                                            }
                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                        }
                                                    }
                                                    revert 4e487b71(0x11);
                                                }
                                                revert 4e487b71(0x11);
                                            }
                                        }
                                        revert 4e487b71(0x41);
                                    }
                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                }
                            }
                            if (((0x1 << 0xa0) - 0x1 & var_3) == 0 == 0 == 0) {
                                return 0x1;
                            }
                            if (var_2 == 0 == 0) {
                                undefined local6 = memory[0x40]; // #refs 8
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local6,0x4,local6,0x20) == 0 == 0) {
                                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local6,0x4,local6,0x20) == 0) {
                                        undefined local9 = 0x0; // #refs 1
                                        if ((local9 * var_8 / local9 == var_8 | local9 == 0) == 0 == 0) {
                                            undefined local13 = local9 * var_8 / 0xf4240; // #refs 1
                                            if ((local13 * var_5 / local13 == var_5 | local13 == 0) == 0 == 0) {
                                                if (address((0x1 << 0xa0) - 0x1 & var_6).code.length == 0 == 0) {
                                                    undefined local16 = memory[0x40]; // #refs 4
                                                    if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local16,0x44,local16,0x0) == 0 == 0) {
                                                        if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_6,0x0,local16,0x44,local16,0x0) == 0) {
                                                            return 0x1;
                                                        }
                                                        return 0x1;
                                                    }
                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                }
                                            }
                                            revert 4e487b71(0x11);
                                        }
                                        revert 4e487b71(0x11);
                                    }
                                    if ((0x20 > returndatasize()) == 0) {
                                    }
                                    if ((local6 + (returndatasize() + 0x1f & ~0x1f) > 0xffffffffffffffff | local6 + (returndatasize() + 0x1f & ~0x1f) < local6) == 0) {
                                        if ((local6 + returndatasize() - local6 < 0x20) == 0) {
                                        }
                                    }
                                    revert 4e487b71(0x41);
                                }
                                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                            }
                        }
                        if (var_5 == 0 == 0 == 0) {
                            if (var_5 == 0 == 0 == 0) {
                                return 0x1;
                            }
                            if (var_2 == 0 == 0) {
                                undefined local7 = memory[0x40]; // #refs 6
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local7,0x4,local7,0x20) == 0 == 0) {
                                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local7,0x4,local7,0x20) == 0) {
                                    }
                                    if ((0x20 > returndatasize()) == 0) {
                                    }
                                }
                                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                            }
                        }
                        if (((0x1 << 0xa0) - 0x1 & var_3) == 0 == 0 == 0) {
                        }
                        if (var_2 == 0 == 0) {
                            undefined local7 = memory[0x40]; // #refs 4
                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local7,0x4,local7,0x20) == 0 == 0) {
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_7,local7,0x4,local7,0x20) == 0) {
                                }
                                if ((0x20 > returndatasize()) == 0) {
                                }
                            }
                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                        }
                    }
                }
            }
        }
    }

    function eb990c59(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x80) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = _arg1; // #refs 1
                    if ((local3 - (local3 & (0x1 << 0xa0) - 0x1)) == 0) {
                        undefined local4 = storage[memory[0x0]]; // #refs 9
                        if (local4 & 0xffffffffffffffff == 0 == 0) {
                            if (0x1 == local4 & 0xffffffffffffffff == 0) {
                                if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                    if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                        storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                        if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                    undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                                    if (local10 == 0 == 0) {
                                                        storage[this.code[0xc99:(0xc99+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                        log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                        var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                        var_7 = var_7 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                        var_4 = _arg2;
                                                        var_1 = _arg3;
                                                        var_5 = 0x64;
                                                        if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                            return;
                                                        }
                                                        storage[this.code[0xcb9:(0xcb9+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                        log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                        return;
                                                    }
                                                    revert 1e4fbdf7(0x0);
                                                }
                                                revert d7e6bcf8();
                                            }
                                            revert d7e6bcf8();
                                        }
                                        storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                                if (local10 == 0 == 0) {
                                                    storage[this.code[0xc99:(0xc99+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_7 = var_7 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_4 = _arg2;
                                                    var_1 = _arg3;
                                                    var_5 = 0x64;
                                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                revert 1e4fbdf7(0x0);
                                            }
                                            revert d7e6bcf8();
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert f92ee8a9();
                                }
                                if (0x1 == local4 & 0xffffffffffffffff == 0 == 0) {
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                                if (local10 == 0 == 0) {
                                                    storage[this.code[0xc99:(0xc99+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_7 = var_7 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_4 = _arg2;
                                                    var_1 = _arg3;
                                                    var_5 = 0x64;
                                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                revert 1e4fbdf7(0x0);
                                            }
                                            revert d7e6bcf8();
                                        }
                                        revert d7e6bcf8();
                                    }
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                            if (local10 == 0 == 0) {
                                                storage[this.code[0xc99:(0xc99+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                var_7 = var_7 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                var_4 = _arg2;
                                                var_1 = _arg3;
                                                var_5 = 0x64;
                                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0xcb9:(0xcb9+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                return;
                                            }
                                            revert 1e4fbdf7(0x0);
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert d7e6bcf8();
                                }
                                revert f92ee8a9();
                            }
                            if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                                if (local10 == 0 == 0) {
                                                    storage[this.code[0xc99:(0xc99+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_7 = var_7 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_4 = _arg2;
                                                    var_1 = _arg3;
                                                    var_5 = 0x64;
                                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                revert 1e4fbdf7(0x0);
                                            }
                                            revert d7e6bcf8();
                                        }
                                        revert d7e6bcf8();
                                    }
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    }
                                    revert d7e6bcf8();
                                }
                                revert f92ee8a9();
                            }
                            if (address(address(this)).code.length == 0 == 0 == 0) {
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                }
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                            }
                            revert f92ee8a9();
                        }
                        undefined local7 = (local4 >>> 0x40 & 0xff) == 0; // #refs 4
                        if (0x1 == local4 & 0xffffffffffffffff == 0) {
                            if (local7 == 0 == 0) {
                                if (local7 == 0 == 0) {
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                    if (local7 == 0) {
                                    }
                                    storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                }
                                revert f92ee8a9();
                            }
                            if (0x1 == local4 & 0xffffffffffffffff == 0 == 0) {
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if (local7 == 0) {
                                }
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                            }
                            revert f92ee8a9();
                        }
                        if (local7 == 0 == 0) {
                            if (local7 == 0 == 0) {
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if (local7 == 0) {
                                }
                                storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                            }
                            revert f92ee8a9();
                        }
                        if (address(address(this)).code.length == 0 == 0 == 0) {
                            storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                            if (local7 == 0) {
                            }
                            storage[this.code[0xcb9:(0xcb9+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                        }
                        revert f92ee8a9();
                    }
                }
            }
        }
    }

    function f2fde38b(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        undefined local3 = (0x1 << 0xa0) - 0x1 & local2; // #refs 1
                        if (local3 == 0 == 0) {
                            storage[this.code[0xc99:(0xc99+0x20)]] = local3 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local3);
                            return;
                        }
                        revert 1e4fbdf7(0x0);
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

    function f7982243(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        if ((0x1 << 0xa0) - 0x1 & local2 == 0 == 0) {
                            undefined local4 = memory[0x40]; // #refs 2
                            undefined local7 = var_2; // #refs 1
                            if ((local7 < 0x10000000000000000) == 0 == 0) {
                                var_2 += 0x1;
                            }
                            revert 4e487b71(0x41);
                        }
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

    function fc0c546a(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_7;
            }
        }
    }

    function fe3fbbad(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg1; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

}
