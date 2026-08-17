// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://QmZnPaYKLkxeJXtF1JDU88T5rnFwmML2tB9rcerW3iq29w
pragma solidity 0.8.30;

contract Contract {

    event 2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d;
    event f6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b;
    event c7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2;

    mapping (address => unknown) mapping1;
    mapping (address => unknown) mapping2;

    uint256 var1__1; // Slot #3
    unknown var2__2; // Slot #4
    unknown var3__3; // Slot #0
    uint256 var4__4; // Slot #5
    unknown var5__5; // Slot #1
    unknown var6__6; // Slot #2

    // error e2517d3f
    // error 6697b232
    // error d92e233d
    // error aabd5a09
    // error 4e23d035
    // error d7e6bcf8
    // error f92ee8a9
    // error 5274afe7

    fallback() external payable {
        require((msg.data.length < 0x4) == 0);
        undefined local1 = msg.data >>> 0xe0; // #refs 32
        if (msg.sig == 01ffc9a7) {
            $01ffc9a7();
        } else {
            if (msg.sig == 248a9ca3) {
                $248a9ca3();
            } else {
                if (msg.sig == 2f2ff15d) {
                    $2f2ff15d();
                } else {
                    if (msg.sig == 36568abe) {
                        $36568abe();
                    } else {
                        if (msg.sig == 42cde4e8) {
                            $42cde4e8();
                        } else {
                            if (msg.sig == 69d83ed1) {
                                $69d83ed1();
                            } else {
                                if (msg.sig == 75b238fc) {
                                    $75b238fc();
                                } else {
                                    if (msg.sig == 79b07b38) {
                                        $79b07b38();
                                    } else {
                                        if (msg.sig == 91d14854) {
                                            $91d14854();
                                        } else {
                                            if (msg.sig == 960bfe04) {
                                                $960bfe04();
                                            } else {
                                                if (msg.sig == a217fddf) {
                                                    $a217fddf();
                                                } else {
                                                    if (msg.sig == af056847) {
                                                        $af056847();
                                                    } else {
                                                        if (msg.sig == bfd772fc) {
                                                            $bfd772fc();
                                                        } else {
                                                            if (msg.sig == c0c53b8b) {
                                                                $c0c53b8b();
                                                            } else {
                                                                if (msg.sig == c1c0e9c4) {
                                                                    $c1c0e9c4();
                                                                } else {
                                                                    if (msg.sig == c31c9c07) {
                                                                        $c31c9c07();
                                                                    } else {
                                                                        if (msg.sig == d547741f) {
                                                                            $d547741f();
                                                                        } else {
                                                                            if (msg.sig == d63a6ccd) {
                                                                                $d63a6ccd();
                                                                            } else {
                                                                                if (msg.sig == fc0c546a) {
                                                                                    $fc0c546a();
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

    function 01ffc9a7(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local3 = _arg0 & 0xffffffff << 0xe0; // #refs 1
                if ((_arg0 - local3) == 0) {
                    if (local3 == 0x7965db0b << 0xe0 == 0 == 0) {
                        return (_arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
                    }
                    return 0x1ffc9a700000000000000000000000000000000000000000000000000000000 == (_arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 248a9ca3(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                return storage[keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]) + 0x1];
            }
            revert();
        }
        revert();
    }

    function 2f2ff15d(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg1; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((0xff & storage[keccak256(msg.sender, keccak256(storage[keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]) + 0x1], this.code[0x1067:(0x1067+0x20)]))]) == 0 == 0) {
                        if ((0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))]) == 0) {
                            undefined local11 = 0x0; // #refs 2
                            storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))] = 0x1 | ~0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))];
                            log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, _arg0, (0x1 << 0xa0) - 0x1 & local2, msg.sender);
                            return;
                        }
                        return;
                    }
                    revert e2517d3f(msg.sender, storage[keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]) + 0x1]);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 36568abe(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg1; // #refs 3
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if (((local2 & (0x1 << 0xa0) - 0x1) - msg.sender) == 0) {
                        if ((0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))]) == 0 == 0) {
                            undefined local7 = 0x0; // #refs 2
                            storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))] = ~0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))];
                            log(0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b, _arg0, (0x1 << 0xa0) - 0x1 & local2, msg.sender);
                            return;
                        }
                        return;
                    }
                    revert 6697b232();
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 42cde4e8(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_1;
            }
        }
    }

    function 69d83ed1(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0 == 0) {
                        if ((local2 & (0x1 << 0xa0) - 0x1) == 0 == 0) {
                            undefined local4 = var_2; // #refs 2
                            if ((local4 < 0x10000000000000000) == 0 == 0) {
                                var_2 += 0x1;
                                if ((local4 < var_2) == 0 == 0) {
                                    storage[keccak256(0x4) + var_2] = ~((0x1 << 0xa0) - 0x1 << 0x0 << 0x3) & storage[keccak256(0x4) + local4] | ((0x1 << 0xa0) - 0x1 & local2) << 0x0 << 0x3;
                                    return;
                                }
                                revert 4e487b71(0x32);
                            }
                            revert 4e487b71(0x41);
                        }
                        revert d92e233d();
                    }
                    revert e2517d3f(msg.sender, 0x0);
                }
            }
        }
    }

    function 75b238fc(/*no signature*/) public payable returns (uint256) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775;
            }
        }
    }

    function 79b07b38(/*no signature*/) public payable returns (unknown, unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                undefined local2 = var_2; // #refs 6
                if (local2 == 0 == 0) {
                    undefined local3 = memory[0x40]; // #refs 9
                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local3,0x24,local3,0x20) == 0 == 0) {
                        if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local3,0x24,local3,0x20) == 0) {
                            if ((local2 - var_4 > local2) == 0) {
                                if (local2 != var_4) {
                                    return (0x0 / (var_2 - var_4), 0x0 / (var_2 - var_4) >= var_1);
                                }
                                revert 4e487b71(0x12);
                            }
                            revert 4e487b71(0x11);
                        }
                        if ((0x20 > returndatasize()) == 0) {
                            if ((local2 - var_4 > local2) == 0) {
                                if (local2 != var_4) {
                                    return (memory[0x80] / (var_2 - var_4), memory[0x80] / (var_2 - var_4) >= var_1);
                                }
                                revert 4e487b71(0x12);
                            }
                            revert 4e487b71(0x11);
                        }
                        if ((local3 + (returndatasize() + 0x1f & ~0x1f) > 0xffffffffffffffff | local3 + (returndatasize() + 0x1f & ~0x1f) < local3) == 0) {
                            if ((local3 + returndatasize() - local3 < 0x20) == 0) {
                                if ((local2 - var_4 > local2) == 0) {
                                    if (local2 != var_4) {
                                        return memory[memory[0x40]:(memory[0x40]+0x40)];
                                    }
                                    revert 4e487b71(0x12);
                                }
                                revert 4e487b71(0x11);
                            }
                        }
                        revert 4e487b71(0x41);
                    }
                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                }
                return (0x0, 0x0);
            }
        }
    }

    function 91d14854(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg1; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))];
                }
            }
        }
    }

    function 960bfe04(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0 == 0) {
                    if (_arg0 == 0 == 0) {
                        var_1 = _arg0;
                        return;
                    }
                    revert aabd5a09();
                }
                revert e2517d3f(msg.sender, 0x0);
            }
        }
    }

    function a217fddf(/*no signature*/) public payable returns (uint256) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return 0x0;
            }
        }
    }

    function af056847(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0 == 0) {
                    undefined local3 = var_2; // #refs 1
                    undefined local4 = _arg0; // #refs 2
                    if ((local4 < local3) == 0 == 0) {
                        undefined local5 = local3 + ~0x0; // #refs 2
                        if ((local5 > local3) == 0) {
                            if ((local4 - local5) == 0) {
                                if (var_2 == 0 == 0) {
                                    undefined local7 = ~0x0 + var_2; // #refs 1
                                    if ((local7 < var_2) == 0 == 0) {
                                        storage[keccak256(0x4) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_2] = ~((0x1 << 0xa0) - 0x1 << 0x0 << 0x3) & storage[keccak256(0x4) + local7];
                                        var_2 += 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
                                        return;
                                    }
                                    revert 4e487b71(0x32);
                                }
                                revert 4e487b71(0x31);
                            }
                            if ((local5 < var_2) == 0 == 0) {
                                if ((local4 < var_2) == 0 == 0) {
                                    storage[keccak256(0x4) + _arg0] = ~((0x1 << 0xa0) - 0x1 << 0x0 << 0x3) & storage[keccak256(0x4) + local4] | ((0x1 << 0xa0) - 0x1 & (0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + local5] >>> 0x0 << 0x3) << 0x0 << 0x3;
                                    if (var_2 == 0 == 0) {
                                        undefined local10 = ~0x0 + var_2; // #refs 1
                                        if ((local10 < var_2) == 0 == 0) {
                                            storage[keccak256(0x4) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_2] = ~((0x1 << 0xa0) - 0x1 << 0x0 << 0x3) & storage[keccak256(0x4) + local10];
                                            var_2 += 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
                                            return;
                                        }
                                        revert 4e487b71(0x32);
                                    }
                                    revert 4e487b71(0x31);
                                }
                                revert 4e487b71(0x32);
                            }
                            revert 4e487b71(0x32);
                        }
                        revert 4e487b71(0x11);
                    }
                    revert 4e23d035();
                }
                revert e2517d3f(msg.sender, 0x0);
            }
        }
    }

    function bfd772fc(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 < var_2) == 0 == 0) {
                    if ((local2 < var_2) == 0 == 0) {
                        return storage[keccak256(0x4) + _arg0] >>> 0x0;
                    }
                    revert 4e487b71(0x32);
                }
            }
        }
    }

    function c0c53b8b(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x60) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = _arg1; // #refs 1
                    if ((local3 - (local3 & (0x1 << 0xa0) - 0x1)) == 0) {
                        if ((_arg2 - _arg2 & (0x1 << 0xa0) - 0x1) == 0) {
                            undefined local6 = storage[memory[0x0]]; // #refs 9
                            if (local6 & 0xffffffffffffffff == 0 == 0) {
                                if (0x1 == local6 & 0xffffffffffffffff == 0) {
                                    if (local6 & 0xffffffffffffffff == 0 == 0 == 0) {
                                        if (local6 & 0xffffffffffffffff == 0 == 0 == 0) {
                                            storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                            if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                    if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                        undefined local15 = 0x0; // #refs 2
                                                        storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                        log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                        if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                            undefined local20 = 0x0; // #refs 1
                                                            storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                            log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                            var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                            var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                            var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                            var_1 = 0xb2d05e00;
                                                            if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                                return;
                                                            }
                                                            storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                            log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                            return;
                                                        }
                                                        var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                        var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                        var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                        var_1 = 0xb2d05e00;
                                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                            return;
                                                        }
                                                        storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                        log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                        return;
                                                    }
                                                    if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                        undefined local17 = 0x0; // #refs 1
                                                        storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                        log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                        var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                        var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                        var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                        var_1 = 0xb2d05e00;
                                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                            return;
                                                        }
                                                        storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                        log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                        return;
                                                    }
                                                    var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                    var_1 = 0xb2d05e00;
                                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                revert d7e6bcf8();
                                            }
                                            storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                    undefined local15 = 0x0; // #refs 2
                                                    storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                        undefined local20 = 0x0; // #refs 1
                                                        storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                        log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                        var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                        var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                        var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                        var_1 = 0xb2d05e00;
                                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                            return;
                                                        }
                                                        storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                        log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                        return;
                                                    }
                                                    var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                    var_1 = 0xb2d05e00;
                                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                    undefined local17 = 0x0; // #refs 1
                                                    storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                    var_1 = 0xb2d05e00;
                                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                var_1 = 0xb2d05e00;
                                                if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                return;
                                            }
                                            revert d7e6bcf8();
                                        }
                                        revert f92ee8a9();
                                    }
                                    if (0x1 == local6 & 0xffffffffffffffff == 0 == 0) {
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                    undefined local15 = 0x0; // #refs 2
                                                    storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                        undefined local20 = 0x0; // #refs 1
                                                        storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                        log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                        var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                        var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                        var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                        var_1 = 0xb2d05e00;
                                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                            return;
                                                        }
                                                        storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                        log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                        return;
                                                    }
                                                    var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                    var_1 = 0xb2d05e00;
                                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                                if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                    undefined local17 = 0x0; // #refs 1
                                                    storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    var_3 = var_3 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local2;
                                                    var_5 = var_5 & (0x1 << 0x60) - 0x1 << 0xa0 | (0x1 << 0xa0) - 0x1 & local3;
                                                    var_6 = var_6 & (0x1 << 0x60) - 0x1 << 0xa0 | _arg2 & (0x1 << 0xa0) - 0x1;
                                                    var_1 = 0xb2d05e00;
                                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                                        return;
                                                    }
                                                    storage[this.code[0x1087:(0x1087+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                    log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                    return;
                                                }
                                            }
                                            revert d7e6bcf8();
                                        }
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                undefined local15 = 0x0; // #refs 2
                                                storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                    undefined local20 = 0x0; // #refs 1
                                                    storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                }
                                            }
                                            if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                undefined local17 = 0x0; // #refs 1
                                                storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                            }
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert f92ee8a9();
                                }
                                if (local6 & 0xffffffffffffffff == 0 == 0 == 0) {
                                    if (local6 & 0xffffffffffffffff == 0 == 0 == 0) {
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                        if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                    undefined local15 = 0x0; // #refs 2
                                                    storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                        undefined local20 = 0x0; // #refs 1
                                                        storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                        log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                    }
                                                }
                                            }
                                            revert d7e6bcf8();
                                        }
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                undefined local15 = 0x0; // #refs 2
                                                storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                    undefined local20 = 0x0; // #refs 1
                                                    storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                }
                                            }
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert f92ee8a9();
                                }
                                if (address(address(this)).code.length == 0 == 0 == 0) {
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                    if ((local6 >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                undefined local15 = 0x0; // #refs 2
                                                storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                if ((0xff & mapping8.025467130305375e+76[msg.sender]) == 0) {
                                                    undefined local20 = 0x0; // #refs 1
                                                    storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb16e88c42fd4e48df2dd6a2eabd6bc9aec654ec170056b470819f8892cc6431c)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                }
                                            }
                                        }
                                        revert d7e6bcf8();
                                    }
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                            undefined local15 = 0x0; // #refs 2
                                            storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                            log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                        }
                                    }
                                    revert d7e6bcf8();
                                }
                                revert f92ee8a9();
                            }
                            undefined local9 = (local6 >>> 0x40 & 0xff) == 0; // #refs 4
                            if (0x1 == local6 & 0xffffffffffffffff == 0) {
                                if (local9 == 0 == 0) {
                                    if (local9 == 0 == 0) {
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                        if (local9 == 0) {
                                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                                if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                    undefined local15 = 0x0; // #refs 2
                                                    storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                    log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                                }
                                            }
                                            revert d7e6bcf8();
                                        }
                                        storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                undefined local15 = 0x0; // #refs 2
                                                storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                            }
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert f92ee8a9();
                                }
                                if (0x1 == local6 & 0xffffffffffffffff == 0 == 0) {
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                    if (local9 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            if ((0xff & mapping8.316050699932205e+76[msg.sender]) == 0) {
                                                undefined local15 = 0x0; // #refs 2
                                                storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)] = 0x1 | ~0xff & storage[keccak256(msg.sender, 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d)];
                                                log(0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d, local15, (0x1 << 0xa0) - 0x1 & msg.sender, msg.sender);
                                            }
                                        }
                                        revert d7e6bcf8();
                                    }
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                }
                                revert f92ee8a9();
                            }
                            if (local9 == 0 == 0) {
                                if (local9 == 0 == 0) {
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                    if (local9 == 0) {
                                    }
                                    storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                                }
                                revert f92ee8a9();
                            }
                            if (address(address(this)).code.length == 0 == 0 == 0) {
                                storage[this.code[0x1087:(0x1087+0x20)]] = 0x1 | local6 & ~0xffffffffffffffff;
                                if (local9 == 0) {
                                }
                                storage[this.code[0x1087:(0x1087+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local6;
                            }
                            revert f92ee8a9();
                        }
                    }
                }
            }
        }
    }

    function c1c0e9c4(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                undefined local2 = var_2; // #refs 2
                if (local2 == 0 == 0) {
                    undefined local3 = memory[0x40]; // #refs 5
                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local3,0x24,local3,0x20) == 0 == 0) {
                        if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & var_3,local3,0x24,local3,0x20) == 0) {
                            if ((local2 - var_4 > local2) == 0) {
                                if (local2 != var_4) {
                                    undefined local7 = 0x0 / local2 - var_4; // #refs 1
                                    if ((local7 < var_1) == 0 == 0 == 0) {
                                        undefined local8 = 0x0; // #refs 1
                                        undefined local9 = memory[0x40]; // #refs 6
                                        undefined local12 = var_3 & (0x1 << 0xa0) - 0x1; // #refs 22
                                        if (staticcall(gasleft(),local12,local9,0x44,local9,0x20) == 0 == 0) {
                                            if (staticcall(gasleft(),local12,local9,0x44,local9,0x20) == 0) {
                                                if ((0x0 > 0x0 + local7) == 0) {
                                                    undefined local16 = 0x0; // #refs 1
                                                    if ((call(gasleft(),local12,local16,local16,0x44,local16,0x20) & memory[0x0] == 0x1) == 0 == 0) {
                                                        if (call(gasleft(),local12,local16,local16,0x44,local16,0x20) == 0 == 0) {
                                                            if ((var_4 < var_2) == 0 == 0) {
                                                                if ((0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + var_4] >>> 0x0 << 0x3 == 0) {
                                                                    return;
                                                                }
                                                                if ((0x2540be400 < local7) == 0) {
                                                                    undefined local20 = memory[0x40]; // #refs 8
                                                                    undefined local26 = memory[0x40]; // #refs 11
                                                                    undefined local28 = memory[local20]; // #refs 2
                                                                    undefined local39 = var_6 & (0x1 << 0xa0) - 0x1; // #refs 1
                                                                    if (staticcall(gasleft(),local39,local26,0x20 + 0x20 + local26 + 0x44 + 0x20 - local26,local26,0x0) == 0 == 0) {
                                                                        if (staticcall(gasleft(),local39,local26,0x20 + 0x20 + local26 + 0x44 + 0x20 - local26,local26,0x0) == 0) {
                                                                            undefined local42 = memory[0x40 + 0x0]; // #refs 1
                                                                            if ((local42 == 0 | 0x251c == local42 * 0x251c / local42) == 0 == 0) {
                                                                                if (address(local39).code.length == 0 == 0) {
                                                                                    undefined local45 = memory[0x40]; // #refs 9
                                                                                    undefined local47 = memory[local20]; // #refs 2
                                                                                    if (call(gasleft(),local39,0x0,local45,0x20 + 0x20 + local45 + 0xa4 + 0x20 - local45,local45,0x0) == 0 == 0) {
                                                                                        if (call(gasleft(),local39,0x0,local45,0x20 + 0x20 + local45 + 0xa4 + 0x20 - local45,local45,0x0) == 0) {
                                                                                            undefined local60 = var_4 + 0x1; // #refs 1
                                                                                            if ((var_4 > local60) == 0) {
                                                                                                if ((local60 < var_2) == 0) {
                                                                                                    var_4 = local8;
                                                                                                    undefined local61 = 0x0; // #refs 2
                                                                                                    return;
                                                                                                }
                                                                                                var_4 += 0x1;
                                                                                                undefined local61 = 0x0; // #refs 2
                                                                                                return;
                                                                                            }
                                                                                            revert 4e487b71(0x11);
                                                                                        }
                                                                                        undefined local62 = var_4 + 0x1; // #refs 1
                                                                                        if ((var_4 > local62) == 0) {
                                                                                            if ((local62 < var_2) == 0) {
                                                                                                var_4 = 0x0;
                                                                                                undefined local63 = 0x0; // #refs 2
                                                                                                return;
                                                                                            }
                                                                                            var_4 += 0x1;
                                                                                            undefined local63 = 0x0; // #refs 2
                                                                                            return;
                                                                                        }
                                                                                        revert 4e487b71(0x11);
                                                                                    }
                                                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                                }
                                                                            }
                                                                            revert 4e487b71(0x11);
                                                                        }
                                                                        uint local41 = returndatasize(); // #refs 1
                                                                        if ((local26 + (local41 + 0x1f & ~0x1f) > 0xffffffffffffffff | local26 + (local41 + 0x1f & ~0x1f) < local26) == 0) {
                                                                            if ((local26 + local41 - local26 < 0x20) == 0) {
                                                                            }
                                                                        }
                                                                        revert 4e487b71(0x41);
                                                                    }
                                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                }
                                                                undefined local20 = memory[0x40]; // #refs 8
                                                                undefined local26 = memory[0x40]; // #refs 11
                                                                undefined local29 = memory[local20]; // #refs 2
                                                                undefined local40 = var_6 & (0x1 << 0xa0) - 0x1; // #refs 1
                                                                if (staticcall(gasleft(),local40,local26,0x20 + 0x20 + local26 + 0x44 + 0x20 - local26,local26,0x0) == 0 == 0) {
                                                                    if (staticcall(gasleft(),local40,local26,0x20 + 0x20 + local26 + 0x44 + 0x20 - local26,local26,0x0) == 0) {
                                                                        undefined local43 = memory[0x40 + 0x0]; // #refs 1
                                                                        if ((local43 == 0 | 0x251c == local43 * 0x251c / local43) == 0 == 0) {
                                                                            if (address(local40).code.length == 0 == 0) {
                                                                                undefined local46 = memory[0x40]; // #refs 6
                                                                                undefined local48 = memory[local20]; // #refs 1
                                                                            }
                                                                        }
                                                                        revert 4e487b71(0x11);
                                                                    }
                                                                    uint local42 = returndatasize(); // #refs 1
                                                                    if ((local26 + (local42 + 0x1f & ~0x1f) > 0xffffffffffffffff | local26 + (local42 + 0x1f & ~0x1f) < local26) == 0) {
                                                                        if ((local26 + local42 - local26 < 0x20) == 0) {
                                                                        }
                                                                    }
                                                                    revert 4e487b71(0x41);
                                                                }
                                                                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                            }
                                                            revert 4e487b71(0x32);
                                                        }
                                                        undefined local18 = 0x0; // #refs 1
                                                        undefined local19 = call(gasleft(),local12,local18,local18,0x44,local18,0x20); // #refs 1
                                                        if ((local19 & memory[0x0] == 0x1) == 0 == 0) {
                                                            if (local19 == 0 == 0) {
                                                                undefined local20 = 0x0; // #refs 1
                                                                undefined local21 = call(gasleft(),local12,local20,local20,0x44,local20,0x20); // #refs 1
                                                                if ((local21 & memory[0x0] == 0x1) == 0 == 0) {
                                                                    if (local21 == 0 == 0) {
                                                                        if ((var_4 < var_2) == 0 == 0) {
                                                                            if ((0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + var_4] >>> 0x0 << 0x3 == 0) {
                                                                                return;
                                                                            }
                                                                            if ((0x2540be400 < local7) == 0) {
                                                                                undefined local24 = memory[0x40]; // #refs 7
                                                                                undefined local30 = memory[0x40]; // #refs 4
                                                                            }
                                                                            undefined local24 = memory[0x40]; // #refs 7
                                                                            undefined local30 = memory[0x40]; // #refs 4
                                                                        }
                                                                        revert 4e487b71(0x32);
                                                                    }
                                                                    revert 5274afe7(var_3);
                                                                }
                                                                if ((local21 == 0 & 0x1) == 0) {
                                                                    if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local21) == 0 == 0) {
                                                                        if ((var_4 < var_2) == 0 == 0) {
                                                                            if ((0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + var_4] >>> 0x0 << 0x3 == 0) {
                                                                            }
                                                                            if ((0x2540be400 < local7) == 0) {
                                                                                undefined local24 = memory[0x40]; // #refs 7
                                                                                undefined local30 = memory[0x40]; // #refs 4
                                                                            }
                                                                            undefined local24 = memory[0x40]; // #refs 7
                                                                            undefined local30 = memory[0x40]; // #refs 4
                                                                        }
                                                                        revert 4e487b71(0x32);
                                                                    }
                                                                    revert 5274afe7(var_3);
                                                                }
                                                                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                            }
                                                            revert 5274afe7(var_3);
                                                        }
                                                        if ((local19 == 0 & 0x1) == 0) {
                                                            if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local19) == 0 == 0) {
                                                                undefined local20 = 0x0; // #refs 1
                                                                undefined local21 = call(gasleft(),local12,local20,local20,0x44,local20,0x20); // #refs 1
                                                                if ((local21 & memory[0x0] == 0x1) == 0 == 0) {
                                                                    if (local21 == 0 == 0) {
                                                                        if ((var_4 < var_2) == 0 == 0) {
                                                                            if ((0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + var_4] >>> 0x0 << 0x3 == 0) {
                                                                            }
                                                                            if ((0x2540be400 < local7) == 0) {
                                                                            }
                                                                        }
                                                                        revert 4e487b71(0x32);
                                                                    }
                                                                    revert 5274afe7(var_3);
                                                                }
                                                                if ((local21 == 0 & 0x1) == 0) {
                                                                    if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local21) == 0 == 0) {
                                                                        if ((var_4 < var_2) == 0 == 0) {
                                                                            if ((0x1 << 0xa0) - 0x1 & storage[keccak256(0x4) + var_4] >>> 0x0 << 0x3 == 0) {
                                                                            }
                                                                            if ((0x2540be400 < local7) == 0) {
                                                                            }
                                                                        }
                                                                        revert 4e487b71(0x32);
                                                                    }
                                                                    revert 5274afe7(var_3);
                                                                }
                                                                revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                            }
                                                            revert 5274afe7(var_3);
                                                        }
                                                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                    }
                                                    if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & call(gasleft(),local12,local16,local16,0x44,local16,0x20)) == 0 == 0) {
                                                    }
                                                    undefined local18 = 0x0; // #refs 1
                                                    undefined local19 = call(gasleft(),local12,local18,local18,0x44,local18,0x20); // #refs 1
                                                    if ((local19 & memory[0x0] == 0x1) == 0 == 0) {
                                                        if (local19 == 0 == 0) {
                                                            undefined local20 = 0x0; // #refs 1
                                                            undefined local21 = call(gasleft(),local12,local20,local20,0x44,local20,0x20); // #refs 1
                                                            if ((local21 & memory[0x0] == 0x1) == 0 == 0) {
                                                                if (local21 == 0 == 0) {
                                                                }
                                                                revert 5274afe7(var_3);
                                                            }
                                                            if ((local21 == 0 & 0x1) == 0) {
                                                                if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local21) == 0 == 0) {
                                                                }
                                                                revert 5274afe7(var_3);
                                                            }
                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                        }
                                                        revert 5274afe7(var_3);
                                                    }
                                                    if ((local19 == 0 & 0x1) == 0) {
                                                        if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local19) == 0 == 0) {
                                                            undefined local20 = 0x0; // #refs 1
                                                            undefined local21 = call(gasleft(),local12,local20,local20,0x44,local20,0x20); // #refs 1
                                                            if ((local21 & memory[0x0] == 0x1) == 0 == 0) {
                                                                if (local21 == 0 == 0) {
                                                                }
                                                                revert 5274afe7(var_3);
                                                            }
                                                            if ((local21 == 0 & 0x1) == 0) {
                                                                if ((returndatasize() == 0 & address(local12).code.length == 0 == 0 & local21) == 0 == 0) {
                                                                }
                                                                revert 5274afe7(var_3);
                                                            }
                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                        }
                                                        revert 5274afe7(var_3);
                                                    }
                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                }
                                                revert 4e487b71(0x11);
                                            }
                                            if ((0x20 > returndatasize()) == 0) {
                                            }
                                        }
                                        revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                    }
                                }
                                revert 4e487b71(0x12);
                            }
                            revert 4e487b71(0x11);
                        }
                        if ((0x20 > returndatasize()) == 0) {
                        }
                    }
                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                }
            }
        }
    }

    function c31c9c07(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_6;
            }
        }
    }

    function d547741f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg1; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((0xff & storage[keccak256(msg.sender, keccak256(storage[keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]) + 0x1], this.code[0x1067:(0x1067+0x20)]))]) == 0 == 0) {
                        if ((0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))]) == 0 == 0) {
                            undefined local11 = 0x0; // #refs 2
                            storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))] = ~0xff & storage[keccak256(_arg1, keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]))];
                            log(0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b, _arg0, (0x1 << 0xa0) - 0x1 & local2, msg.sender);
                        }
                    }
                    revert e2517d3f(msg.sender, storage[keccak256(_arg0, this.code[0x1067:(0x1067+0x20)]) + 0x1]);
                }
            }
        }
    }

    function d63a6ccd(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_5;
            }
        }
    }

    function fc0c546a(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_3;
            }
        }
    }

}
