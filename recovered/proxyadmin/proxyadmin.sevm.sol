// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://QmcKmVs23nzZy6yY2SudeZEGVq49ygTE3RbcCBqMQfUrNu
pragma solidity 0.8.30;

contract Contract {

    event 8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0;

    unknown var1__1; // Slot #0

    // error 118cdaa7
    // error 1e4fbdf7

    fallback() external payable {
        require((msg.data.length < 0x4) == 0);
        undefined local0 = msg.data >>> 0xe0; // #refs 3
        if (msg.sig == 715018a6) {
            $715018a6();
        } else {
            if (msg.sig == 8da5cb5b) {
                $8da5cb5b();
            } else {
                if (msg.sig == 9623609d) {
                    $9623609d();
                } else {
                    if (msg.sig == ad3cb1cc) {
                        $ad3cb1cc();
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

    function 715018a6(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & var_1)) == 0) {
                    undefined local1 = 0x0; // #refs 2
                    var_1 = var_1 & ~((0x1 << 0xa0) - 0x1);
                    log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & var_1, local1);
                    return;
                }
                revert 118cdaa7(msg.sender);
            }
            revert();
        }
        revert();
    }

    function 8da5cb5b(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_1;
            }
            revert();
        }
        revert();
    }

    function 9623609d(/*no signature*/) public payable {
        if ((~0x3 + msg.data.length < 0x60) == 0) {
            undefined local2 = _arg0 & (0x1 << 0xa0) - 0x1; // #refs 1
            if ((_arg0 - local2) == 0) {
                if ((_arg1 - _arg1 & (0x1 << 0xa0) - 0x1) == 0) {
                    undefined local5 = _arg2; // #refs 3
                    if ((local5 > 0xffffffffffffffff) == 0) {
                        if ((local5 + 0x23 < msg.data.length) == 0 == 0) {
                            undefined local6 = msg.data[0x4 + local5]; // #refs 3
                            if ((local6 > 0xffffffffffffffff) == 0) {
                                undefined local7 = memory[0x40]; // #refs 4
                                if ((local7 + (0x20 + (~0x1f & local6 + 0x1f) + 0x1f & ~0x1f) > 0xffffffffffffffff | local7 + (0x20 + (~0x1f & local6 + 0x1f) + 0x1f & ~0x1f) < local7) == 0) {
                                    if ((local5 + local6 + 0x24 > msg.data.length) == 0) {
                                        if ((msg.sender - ((0x1 << 0xa0) - 0x1 & var_1)) == 0) {
                                            if (address(local2).code.length == 0 == 0) {
                                                undefined local11 = memory[0x40]; // #refs 5
                                                undefined local14 = 0x20; // #refs 1
                                                revert('Invalid instruction (0x5e)');
                                            }
                                            revert();
                                        }
                                        revert 118cdaa7(msg.sender);
                                    }
                                    revert();
                                }
                                revert 4e487b71(0x41);
                            }
                            revert 4e487b71(0x41);
                        }
                        revert();
                    }
                    revert();
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function ad3cb1cc(/*no signature*/) public payable {
        if (msg.value == 0) {
            undefined local1 = 0x0; // #refs 1
            if ((msg.data.length + ~0x3 < local1) == 0) {
                undefined local2 = memory[0x40]; // #refs 3
                undefined local5 = memory[0x40]; // #refs 1
                undefined local8 = 0x20; // #refs 1
                revert('Invalid instruction (0x5e)');
            }
            revert();
        }
        revert();
    }

    function f2fde38b(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0 & (0x1 << 0xa0) - 0x1; // #refs 2
                if ((_arg0 - local2) == 0) {
                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & var_1)) == 0) {
                        if (local2 == 0 == 0) {
                            undefined local3 = 0x0; // #refs 3
                            var_1 = local2 | var_1 & ~((0x1 << 0xa0) - 0x1);
                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & var_1, local2);
                            return;
                        }
                        revert 1e4fbdf7(0x0);
                    }
                    revert 118cdaa7(msg.sender);
                }
                revert();
            }
            revert();
        }
        revert();
    }

}
