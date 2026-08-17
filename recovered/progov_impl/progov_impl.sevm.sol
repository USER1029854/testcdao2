// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://Qmc7tJbARtMCSqNrGFFvK5RfeV9oUEYH7VKGsKNV5DMnzM
pragma solidity 0.8.30;

contract Contract {

    event 8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0;
    event c7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2;

    unknown var1__1; // Slot #2
    unknown var2__2; // Slot #1
    unknown var3__3; // Slot #0

    // error 094c1ba4
    // error 118cdaa7
    // error a832781a
    // error 1e4fbdf7
    // error d7e6bcf8
    // error f92ee8a9

    fallback() external payable {
        require((msg.data.length < 0x4) == 0);
        undefined local1 = msg.data >>> 0xe0; // #refs 9
        if (msg.sig == 1282331a) {
            $1282331a();
        } else {
            if (msg.sig == 260fbfb9) {
                $260fbfb9();
            } else {
                if (msg.sig == 3130f95b) {
                    $3130f95b();
                } else {
                    if (msg.sig == 55ebc363) {
                        $55ebc363();
                    } else {
                        if (msg.sig == 715018a6) {
                            $715018a6();
                        } else {
                            if (msg.sig == 79fafc69) {
                                $79fafc69();
                            } else {
                                if (msg.sig == 8da5cb5b) {
                                    $8da5cb5b();
                                } else {
                                    if (msg.sig == 9a799e0f) {
                                        $9a799e0f();
                                    } else {
                                        if (msg.sig == aa3ec930) {
                                            $aa3ec930();
                                        } else {
                                            if (msg.sig == c4d66de8) {
                                                $c4d66de8();
                                            } else {
                                                if (msg.sig == f2fde38b) {
                                                    $f2fde38b();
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

    function 1282331a(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_1;
            }
            revert();
        }
        revert();
    }

    function 260fbfb9(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & var_2)) == 0) {
                    if (address((0x1 << 0xa0) - 0x1 & var_3).code.length == 0 == 0) {
                        undefined local4 = memory[0x40]; // #refs 2
                        if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,0x0,local4,0x4,local4,0x0) == 0 == 0) {
                            if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,0x0,local4,0x4,local4,0x0) == 0) {
                                return;
                            }
                            return;
                        }
                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                    }
                    revert();
                }
                revert 094c1ba4();
            }
            revert();
        }
        revert();
    }

    function 3130f95b(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            undefined local2 = 0x0; // #refs 1
            if ((msg.data.length + ~0x3 < local2) == 0) {
                return var_2;
            }
            revert();
        }
        revert();
    }

    function 55ebc363(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & var_1)) == 0) {
                    undefined local2 = 0x0; // #refs 6
                    if (address((0x1 << 0xa0) - 0x1 & var_3).code.length == 0 == 0) {
                        undefined local4 = memory[0x40]; // #refs 3
                        if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local2,local4,0x24,local4,local2) == 0 == 0) {
                            if (call(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local2,local4,0x24,local4,local2) == 0) {
                                return;
                            }
                            return;
                        }
                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                    }
                    revert();
                }
                revert 094c1ba4();
            }
            revert();
        }
        revert();
    }

    function 715018a6(/*no signature*/) public payable {
        if (msg.value == 0) {
            undefined local2 = 0x0; // #refs 5
            if ((msg.data.length + ~0x3 < local2) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    storage[this.code[0x621:(0x621+0x20)]] = storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local2);
                    return;
                }
                revert 118cdaa7(msg.sender);
            }
            revert();
        }
        revert();
    }

    function 79fafc69(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            undefined local2 = 0x0; // #refs 1
            if ((msg.data.length + ~0x3 < local2) == 0) {
                return var_3;
            }
            revert();
        }
        revert();
    }

    function 8da5cb5b(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            undefined local2 = 0x0; // #refs 1
            if ((msg.data.length + ~0x3 < local2) == 0) {
                return storage[this.code[0x621:(0x621+0x20)]];
            }
            revert();
        }
        revert();
    }

    function 9a799e0f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local3 = _arg0 & (0x1 << 0xa0) - 0x1; // #refs 1
                if ((_arg0 - local3) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        if (local3 == 0 == 0) {
                            var_2 = var_2 & 0xffffffffffffffffffffffff << 0xa0 | local3;
                            return;
                        }
                        revert a832781a();
                    }
                    revert 118cdaa7(msg.sender);
                }
                revert();
            }
        }
    }

    function aa3ec930(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local3 = _arg0 & (0x1 << 0xa0) - 0x1; // #refs 1
                if ((_arg0 - local3) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                        if (local3 == 0 == 0) {
                            var_1 = var_1 & 0xffffffffffffffffffffffff << 0xa0 | local3;
                            return;
                        }
                        revert a832781a();
                    }
                    revert 118cdaa7(msg.sender);
                }
            }
        }
    }

    function c4d66de8(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((_arg0 - _arg0 & (0x1 << 0xa0) - 0x1) == 0) {
                    undefined local4 = storage[memory[0x0]]; // #refs 9
                    if (local4 & 0xffffffffffffffff == 0 == 0) {
                        if (0x1 == local4 & 0xffffffffffffffff == 0) {
                            if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                if (local4 & 0xffffffffffffffff == 0 == 0 == 0) {
                                    storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                                if (local10 == 0 == 0) {
                                                    storage[this.code[0x621:(0x621+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                    undefined local14 = 0x0; // #refs 2
                                                    var_3 = ~((0x1 << 0xa0) - 0x1) & var_3 | _arg0 & (0x1 << 0xa0) - 0x1;
                                                    if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x641:(0x641+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                revert 1e4fbdf7(0x0);
                                            }
                                            revert d7e6bcf8();
                                        }
                                        revert d7e6bcf8();
                                    }
                                    storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                            if (local10 == 0 == 0) {
                                                storage[this.code[0x621:(0x621+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                undefined local14 = 0x0; // #refs 2
                                                var_3 = ~((0x1 << 0xa0) - 0x1) & var_3 | _arg0 & (0x1 << 0xa0) - 0x1;
                                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0x641:(0x641+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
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
                                storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                            if (local10 == 0 == 0) {
                                                storage[this.code[0x621:(0x621+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                undefined local14 = 0x0; // #refs 2
                                                var_3 = ~((0x1 << 0xa0) - 0x1) & var_3 | _arg0 & (0x1 << 0xa0) - 0x1;
                                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0x641:(0x641+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                return;
                                            }
                                            revert 1e4fbdf7(0x0);
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert d7e6bcf8();
                                }
                                storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                        if (local10 == 0 == 0) {
                                            storage[this.code[0x621:(0x621+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                            undefined local14 = 0x0; // #refs 2
                                            var_3 = ~((0x1 << 0xa0) - 0x1) & var_3 | _arg0 & (0x1 << 0xa0) - 0x1;
                                            if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                return;
                                            }
                                            storage[this.code[0x641:(0x641+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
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
                                storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            undefined local10 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                            if (local10 == 0 == 0) {
                                                storage[this.code[0x621:(0x621+0x20)]] = local10 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local10);
                                                undefined local14 = 0x0; // #refs 2
                                                var_3 = ~((0x1 << 0xa0) - 0x1) & var_3 | _arg0 & (0x1 << 0xa0) - 0x1;
                                                if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0x641:(0x641+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                return;
                                            }
                                            revert 1e4fbdf7(0x0);
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert d7e6bcf8();
                                }
                                storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                }
                                revert d7e6bcf8();
                            }
                            revert f92ee8a9();
                        }
                        if (address(address(this)).code.length == 0 == 0 == 0) {
                            storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                            if ((local4 >>> 0x40 & 0xff) == 0 == 0) {
                            }
                            storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                        }
                        revert f92ee8a9();
                    }
                    undefined local7 = (local4 >>> 0x40 & 0xff) == 0; // #refs 4
                    if (0x1 == local4 & 0xffffffffffffffff == 0) {
                        if (local7 == 0 == 0) {
                            if (local7 == 0 == 0) {
                                storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                                if (local7 == 0) {
                                }
                                storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                            }
                            revert f92ee8a9();
                        }
                        if (0x1 == local4 & 0xffffffffffffffff == 0 == 0) {
                            storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                            if (local7 == 0) {
                            }
                            storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                        }
                        revert f92ee8a9();
                    }
                    if (local7 == 0 == 0) {
                        if (local7 == 0 == 0) {
                            storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                            if (local7 == 0) {
                            }
                            storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                        }
                        revert f92ee8a9();
                    }
                    if (address(address(this)).code.length == 0 == 0 == 0) {
                        storage[this.code[0x641:(0x641+0x20)]] = 0x1 | local4 & ~0xffffffffffffffff;
                        if (local7 == 0) {
                        }
                        storage[this.code[0x641:(0x641+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local4;
                    }
                    revert f92ee8a9();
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
                            storage[this.code[0x621:(0x621+0x20)]] = local3 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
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

}
