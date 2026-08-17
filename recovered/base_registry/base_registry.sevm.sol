// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://QmV9XL3ScqXp1EcHY3ESkWubPEKcxdv98Pn99H443PfevC
pragma solidity 0.8.30;

contract Contract {

    event 9cf56b2eda110de145fda7e29ddbd587b28af9c9de630157fbff9e885437d1fa;
    event 134e488c9ec34adcb877a470e73f71dd0073b0ec5910a13a4da0b02d0aec3c7b;
    event 53d43647b4e7165b1dd70c590a9244d650c4d257cbb62b799357578e780579ad;
    event 8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0;
    event c7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2;

    mapping (address => unknown) mapping1;
    mapping (address => unknown) mapping2;
    mapping (unknown => unknown) mapping3;
    mapping (address => unknown) mapping4;
    mapping (address => unknown) mapping5;

    unknown var1__1; // Slot #6
    unknown var2__2; // Slot #3

    // error ca40dfa3
    // error 23b990d1
    // error dcad2198
    // error 118cdaa7
    // error e2109c2c
    // error 6cbeedd1
    // error eb31b544
    // error 1bc82a18
    // error 4ad6521d
    // error 1e4fbdf7
    // error d7e6bcf8
    // error f92ee8a9
    // error 968fb308

    fallback() external payable {
        undefined local0 = 0x80; // #refs 3
        require((msg.data.length < 0x4) == 0);
        undefined local1 = msg.data >>> 0xe0; // #refs 36
        if (msg.sig == 1959a002) {
            $1959a002();
        } else {
            if (msg.sig == 1c1b8772) {
                $1c1b8772();
            } else {
                if (msg.sig == 21c36986) {
                    $21c36986();
                } else {
                    if (msg.sig == 2f444709) {
                        $2f444709();
                    } else {
                        if (msg.sig == 2fef5e5d) {
                            $2fef5e5d();
                        } else {
                            if (msg.sig == 3d9b4c6a) {
                                $3d9b4c6a();
                            } else {
                                if (msg.sig == 4a9fefc7) {
                                    $4a9fefc7();
                                } else {
                                    if (msg.sig == 551a1328) {
                                        $551a1328();
                                    } else {
                                        if (msg.sig == 55ec13e7) {
                                            $55ec13e7();
                                        } else {
                                            if (msg.sig == 57ee6eda) {
                                                $57ee6eda();
                                            } else {
                                                if (msg.sig == 5c40f6f4) {
                                                    $5c40f6f4();
                                                } else {
                                                    if (msg.sig == 715018a6) {
                                                        $715018a6();
                                                    } else {
                                                        if (msg.sig == 7ac07dcc) {
                                                            $7ac07dcc();
                                                        } else {
                                                            if (msg.sig == 7b42db0f) {
                                                                $7b42db0f();
                                                            } else {
                                                                if (msg.sig == 8129fc1c) {
                                                                    $8129fc1c();
                                                                } else {
                                                                    if (msg.sig == 81bac14f) {
                                                                        $81bac14f();
                                                                    } else {
                                                                        if (msg.sig == 8b1b925f) {
                                                                            $8b1b925f();
                                                                        } else {
                                                                            if (msg.sig == 8da5cb5b) {
                                                                                $8da5cb5b();
                                                                            } else {
                                                                                if (msg.sig == 9e0b54ee) {
                                                                                    $9e0b54ee();
                                                                                } else {
                                                                                    if (msg.sig == a0cb8ea3) {
                                                                                        $a0cb8ea3();
                                                                                    } else {
                                                                                        if (msg.sig == b8bdcba2) {
                                                                                            $b8bdcba2();
                                                                                        } else {
                                                                                            if (msg.sig == beb92f55) {
                                                                                                $beb92f55();
                                                                                            } else {
                                                                                                if (msg.sig == f044f4f8) {
                                                                                                    $f044f4f8();
                                                                                                } else {
                                                                                                    if (msg.sig == f2fde38b) {
                                                                                                        $f2fde38b();
                                                                                                    } else {
                                                                                                        if (msg.sig == f4b35538) {
                                                                                                            $f4b35538();
                                                                                                        } else {
                                                                                                            if (msg.sig == fe0f5b69) {
                                                                                                                $fe0f5b69();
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
                    }
                }
            }
        }
    }

    function 1959a002(/*no signature*/) public payable returns (unknown, unknown, unknown, unknown, unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local5 = keccak256(_arg0, 0x1); // #refs 1
                    undefined local6 = 0xff; // #refs 1
                    undefined local7 = storage[local5 + 0x2]; // #refs 1
                    return (storage[keccak256(_arg0, 0x1)], storage[keccak256(_arg0, 0x1) + 0x1], storage[keccak256(_arg0, 0x1) + 0x2], storage[keccak256(_arg0, 0x1) + 0x2] >>> 0x8, storage[keccak256(_arg0, 0x1) + 0x2] >>> 0x10);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 1c1b8772(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((mapping1[msg.sender] & 0xff) == 0 == 0) {
                        if ((0xff & mapping2[_arg0][2]) == 0 == 0) {
                            if ((0xff & mapping3[_arg0]) == 0 == 0) {
                                return;
                            }
                            undefined local6 = 0x0; // #refs 1
                            undefined local8 = 0x40; // #refs 1
                            undefined local10 = 0x1; // #refs 1
                            storage[keccak256(_arg0, 0x2)] = local10 | ~0xff & storage[keccak256(_arg0, 0x2)];
                            if ((storage[local10 + keccak256(mapping2[_arg0], 0x1)] + local10 < storage[local10 + keccak256(mapping2[_arg0], 0x1)]) == 0) {
                                storage[0x1 + keccak256(mapping2[_arg0], 0x1)] += 0x1;
                                return;
                            }
                            revert 4e487b71(0x11);
                        }
                        revert ca40dfa3();
                    }
                    revert 23b990d1();
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 21c36986(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                if ((0xff & mapping2[msg.sender][2]) == 0 == 0) {
                    if ((0xff & mapping2[msg.sender][2] >>> 0x8) == 0) {
                        storage[keccak256(msg.sender, 0x1) + 0x2] = storage[keccak256(msg.sender, 0x1) + 0x2] & ~0xff00 | 0x100;
                        log(0x9cf56b2eda110de145fda7e29ddbd587b28af9c9de630157fbff9e885437d1fa, msg.sender);
                        return;
                    }
                    revert dcad2198();
                }
                revert ca40dfa3();
            }
            revert();
        }
        revert();
    }

    function 2f444709(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping6[_arg0];
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 2fef5e5d(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                    var_1 = _arg0;
                    return;
                }
                revert 118cdaa7(msg.sender);
            }
        }
    }

    function 3d9b4c6a(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping2[_arg0][2] >>> 0x8;
                }
            }
        }
    }

    function 4a9fefc7(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping2[_arg0];
                }
            }
        }
    }

    function 551a1328(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping2[_arg0][1];
                }
            }
        }
    }

    function 55ec13e7(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping2[_arg0][2] >>> 0x10;
                }
            }
        }
    }

    function 57ee6eda(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg0; // #refs 5
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = _arg1; // #refs 3
                    if ((local3 > 0xffffffffffffffff) == 0) {
                        if ((local3 + 0x23 < msg.data.length) == 0 == 0) {
                            if ((msg.data[0x4 + local3] > 0xffffffffffffffff) == 0) {
                                undefined local6 = memory[0x40]; // #refs 50
                                if ((local6 + (msg.data[0x4 + local3] << 0x5 + 0x3f & ~0x1f) > 0xffffffffffffffff | local6 + (msg.data[0x4 + local3] << 0x5 + 0x3f & ~0x1f) < local6) == 0) {
                                    undefined local8 = local3 + msg.data[0x4 + local3] << 0x5 + 0x24; // #refs 11
                                    if ((local8 > msg.data.length) == 0) {
                                        undefined local9 = 0x24 + local3; // #refs 1
                                        if ((local9 < local8) == 0) {
                                            if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                if (memory[local6] == 0 == 0) {
                                                    undefined local10 = memory[local6]; // #refs 11
                                                    undefined local11 = 0x0; // #refs 4
                                                    if ((local11 < local10) == 0) {
                                                        undefined local12 = local10 + ~0x0; // #refs 1
                                                        if ((local12 > local10) == 0) {
                                                            if ((local12 < memory[local6]) == 0 == 0) {
                                                                var_2 = var_2 & 0xffffffffffffffffffffffff << 0xa0 | memory[(local12 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1;
                                                                return;
                                                            }
                                                            revert 4e487b71(0x32);
                                                        }
                                                        revert 4e487b71(0x11);
                                                    }
                                                    if ((local11 < memory[local6]) == 0 == 0) {
                                                        undefined local12 = memory[(local11 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1; // #refs 1
                                                        if (local12 == 0 == 0 == 0) {
                                                            if (local12 == 0 == 0) {
                                                                undefined local14 = 0x1; // #refs 3
                                                                storage[keccak256(memory[0xa0], 0x1)] = storage[keccak256(memory[0xa0], 0x1)] & 0xffffffffffffffffffffffff << 0xa0 | local2 & (local14 << 0xa0) - local14;
                                                                storage[keccak256(memory[0xa0], 0x1) + 0x2] = storage[keccak256(memory[0xa0], 0x1) + 0x2] & ~0xffffff | 0x101 | 0x10000;
                                                                log([object Object], [object Object], [object Object], memory[memory[0x40]:0x20 ]ii);
                                                                undefined local18 = local11 + local14; // #refs 8
                                                                if ((local18 < local10) == 0) {
                                                                    undefined local19 = local10 + ~0x0; // #refs 1
                                                                    if ((local19 > local10) == 0) {
                                                                        if ((local19 < memory[local6]) == 0 == 0) {
                                                                            var_2 = var_2 & 0xffffffffffffffffffffffff << 0xa0 | memory[(local19 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1;
                                                                            return;
                                                                        }
                                                                        revert 4e487b71(0x32);
                                                                    }
                                                                    revert 4e487b71(0x11);
                                                                }
                                                                if ((local18 < memory[local6]) == 0 == 0) {
                                                                    undefined local19 = memory[(local18 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1; // #refs 1
                                                                    if (local19 == 0 == 0 == 0) {
                                                                        if (local19 == 0 == 0) {
                                                                            undefined local21 = local18 + ~0x0; // #refs 1
                                                                            if ((local21 < memory[local6]) == 0 == 0) {
                                                                                undefined local22 = 0x1; // #refs 3
                                                                                storage[keccak256(memory[0xc0], 0x1)] = storage[keccak256(memory[0xc0], 0x1)] & 0xffffffffffffffffffffffff << 0xa0 | memory[(local21 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1 & (local22 << 0xa0) - local22;
                                                                                storage[keccak256(memory[0xc0], 0x1) + 0x2] = storage[keccak256(memory[0xc0], 0x1) + 0x2] & ~0xffffff | 0x101 | 0x10000;
                                                                                log([object Object], [object Object], [object Object], memory[memory[0x40]:0x20 ]ii);
                                                                                undefined local27 = local18 + local22; // #refs 8
                                                                                if ((local27 < local10) == 0) {
                                                                                    undefined local28 = local10 + ~0x0; // #refs 1
                                                                                    if ((local28 > local10) == 0) {
                                                                                        if ((local28 < memory[local6]) == 0 == 0) {
                                                                                            var_2 = var_2 & 0xffffffffffffffffffffffff << 0xa0 | memory[(local28 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1;
                                                                                            return;
                                                                                        }
                                                                                        revert 4e487b71(0x32);
                                                                                    }
                                                                                    revert 4e487b71(0x11);
                                                                                }
                                                                                if ((local27 < memory[local6]) == 0 == 0) {
                                                                                    undefined local28 = memory[(local27 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1; // #refs 1
                                                                                    if (local28 == 0 == 0 == 0) {
                                                                                        if (local28 == 0 == 0) {
                                                                                            undefined local30 = local27 + ~0x0; // #refs 1
                                                                                            if ((local30 < memory[local6]) == 0 == 0) {
                                                                                                undefined local31 = 0x1; // #refs 3
                                                                                                storage[keccak256(memory[0xe0], 0x1)] = storage[keccak256(memory[0xe0], 0x1)] & 0xffffffffffffffffffffffff << 0xa0 | memory[(local30 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1 & (local31 << 0xa0) - local31;
                                                                                                storage[keccak256(memory[0xe0], 0x1) + 0x2] = storage[keccak256(memory[0xe0], 0x1) + 0x2] & ~0xffffff | 0x101 | 0x10000;
                                                                                                log([object Object], [object Object], [object Object], memory[memory[0x40]:0x20 ]ii);
                                                                                                undefined local36 = local27 + local31; // #refs 8
                                                                                                if ((local36 < local10) == 0) {
                                                                                                    undefined local37 = local10 + ~0x0; // #refs 1
                                                                                                    if ((local37 > local10) == 0) {
                                                                                                        if ((local37 < memory[local6]) == 0 == 0) {
                                                                                                            var_2 = var_2 & 0xffffffffffffffffffffffff << 0xa0 | memory[(local37 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1;
                                                                                                            return;
                                                                                                        }
                                                                                                        revert 4e487b71(0x32);
                                                                                                    }
                                                                                                    revert 4e487b71(0x11);
                                                                                                }
                                                                                                if ((local36 < memory[local6]) == 0 == 0) {
                                                                                                    undefined local37 = memory[(local36 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1; // #refs 1
                                                                                                    if (local37 == 0 == 0 == 0) {
                                                                                                        if (local37 == 0 == 0) {
                                                                                                            undefined local39 = local36 + ~0x0; // #refs 1
                                                                                                            if ((local39 < memory[local6]) == 0 == 0) {
                                                                                                                undefined local40 = 0x1; // #refs 3
                                                                                                                storage[keccak256(memory[0x100], 0x1)] = storage[keccak256(memory[0x100], 0x1)] & 0xffffffffffffffffffffffff << 0xa0 | memory[(local39 << 0x5) + local6 + 0x20] & (0x1 << 0xa0) - 0x1 & (local40 << 0xa0) - local40;
                                                                                                                storage[keccak256(memory[0x100], 0x1) + 0x2] = storage[keccak256(memory[0x100], 0x1) + 0x2] & ~0xffffff | 0x101 | 0x10000;
                                                                                                                log([object Object], [object Object], [object Object], memory[memory[0x40]:0x20 ]ii);
                                                                                                                undefined local45 = local36 + local40; // #refs 1
                                                                                                                if ((local45 < local10) == 0) {
                                                                                                                    if ((local10 + ~0x0 > local10) == 0) {
                                                                                                                    }
                                                                                                                    revert 4e487b71(0x11);
                                                                                                                }
                                                                                                            }
                                                                                                            revert 4e487b71(0x32);
                                                                                                        }
                                                                                                        revert e2109c2c();
                                                                                                    }
                                                                                                    if ((0xff & mapping2[memory[0x100]][2] >>> 0x10) == 0) {
                                                                                                    }
                                                                                                    revert e2109c2c();
                                                                                                }
                                                                                                revert 4e487b71(0x32);
                                                                                            }
                                                                                            revert 4e487b71(0x32);
                                                                                        }
                                                                                        revert e2109c2c();
                                                                                    }
                                                                                    if ((0xff & mapping2[memory[0xe0]][2] >>> 0x10) == 0) {
                                                                                    }
                                                                                    revert e2109c2c();
                                                                                }
                                                                                revert 4e487b71(0x32);
                                                                            }
                                                                            revert 4e487b71(0x32);
                                                                        }
                                                                        revert e2109c2c();
                                                                    }
                                                                    if ((0xff & mapping2[memory[0xc0]][2] >>> 0x10) == 0) {
                                                                    }
                                                                    revert e2109c2c();
                                                                }
                                                                revert 4e487b71(0x32);
                                                            }
                                                            revert e2109c2c();
                                                        }
                                                        if ((0xff & mapping2[memory[0xa0]][2] >>> 0x10) == 0) {
                                                            undefined local15 = 0x1; // #refs 3
                                                            storage[keccak256(memory[0xa0], 0x1)] = storage[keccak256(memory[0xa0], 0x1)] & 0xffffffffffffffffffffffff << 0xa0 | local2 & (local15 << 0xa0) - local15;
                                                            storage[keccak256(memory[0xa0], 0x1) + 0x2] = storage[keccak256(memory[0xa0], 0x1) + 0x2] & ~0xffffff | 0x101 | 0x10000;
                                                            log([object Object], [object Object], [object Object], memory[memory[0x40]:0x20 ]ii);
                                                            undefined local19 = local11 + local15; // #refs 1
                                                            if ((local19 < local10) == 0) {
                                                                if ((local10 + ~0x0 > local10) == 0) {
                                                                }
                                                                revert 4e487b71(0x11);
                                                            }
                                                        }
                                                        revert e2109c2c();
                                                    }
                                                    revert 4e487b71(0x32);
                                                }
                                                revert 6cbeedd1();
                                            }
                                            revert 118cdaa7(msg.sender);
                                        }
                                        if ((msg.data[local9] - (msg.data[local9] & (0x1 << 0xa0) - 0x1)) == 0) {
                                            undefined local13 = 0x20 + local9; // #refs 1
                                            if ((local13 < local8) == 0) {
                                                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                    if (memory[local6] == 0 == 0) {
                                                        undefined local14 = memory[local6]; // #refs 1
                                                        undefined local15 = 0x0; // #refs 1
                                                        if ((local15 < local14) == 0) {
                                                            if ((local14 + ~0x0 > local14) == 0) {
                                                            }
                                                            revert 4e487b71(0x11);
                                                        }
                                                    }
                                                    revert 6cbeedd1();
                                                }
                                                revert 118cdaa7(msg.sender);
                                            }
                                            if ((msg.data[local13] - (msg.data[local13] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                undefined local17 = 0x20 + local13; // #refs 1
                                                if ((local17 < local8) == 0) {
                                                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                        if (memory[local6] == 0 == 0) {
                                                            undefined local18 = memory[local6]; // #refs 1
                                                            undefined local19 = 0x0; // #refs 1
                                                            if ((local19 < local18) == 0) {
                                                                if ((local18 + ~0x0 > local18) == 0) {
                                                                }
                                                                revert 4e487b71(0x11);
                                                            }
                                                        }
                                                        revert 6cbeedd1();
                                                    }
                                                    revert 118cdaa7(msg.sender);
                                                }
                                                if ((msg.data[local17] - (msg.data[local17] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                    undefined local21 = 0x20 + local17; // #refs 1
                                                    if ((local21 < local8) == 0) {
                                                        if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                            if (memory[local6] == 0 == 0) {
                                                                undefined local22 = memory[local6]; // #refs 1
                                                                undefined local23 = 0x0; // #refs 1
                                                                if ((local23 < local22) == 0) {
                                                                    if ((local22 + ~0x0 > local22) == 0) {
                                                                    }
                                                                    revert 4e487b71(0x11);
                                                                }
                                                            }
                                                            revert 6cbeedd1();
                                                        }
                                                        revert 118cdaa7(msg.sender);
                                                    }
                                                    if ((msg.data[local21] - (msg.data[local21] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                        undefined local25 = 0x20 + local21; // #refs 1
                                                        if ((local25 < local8) == 0) {
                                                            if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                if (memory[local6] == 0 == 0) {
                                                                    undefined local26 = memory[local6]; // #refs 1
                                                                    undefined local27 = 0x0; // #refs 1
                                                                    if ((local27 < local26) == 0) {
                                                                        if ((local26 + ~0x0 > local26) == 0) {
                                                                        }
                                                                        revert 4e487b71(0x11);
                                                                    }
                                                                }
                                                                revert 6cbeedd1();
                                                            }
                                                            revert 118cdaa7(msg.sender);
                                                        }
                                                        if ((msg.data[local25] - (msg.data[local25] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                            undefined local29 = 0x20 + local25; // #refs 1
                                                            if ((local29 < local8) == 0) {
                                                                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                    if (memory[local6] == 0 == 0) {
                                                                        undefined local30 = memory[local6]; // #refs 1
                                                                        undefined local31 = 0x0; // #refs 1
                                                                        if ((local31 < local30) == 0) {
                                                                            if ((local30 + ~0x0 > local30) == 0) {
                                                                            }
                                                                        }
                                                                    }
                                                                    revert 6cbeedd1();
                                                                }
                                                                revert 118cdaa7(msg.sender);
                                                            }
                                                            if ((msg.data[local29] - (msg.data[local29] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                                undefined local33 = 0x20 + local29; // #refs 1
                                                                if ((local33 < local8) == 0) {
                                                                    if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                        if (memory[local6] == 0 == 0) {
                                                                        }
                                                                        revert 6cbeedd1();
                                                                    }
                                                                    revert 118cdaa7(msg.sender);
                                                                }
                                                                if ((msg.data[local33] - (msg.data[local33] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                                    undefined local37 = 0x20 + local33; // #refs 1
                                                                    if ((local37 < local8) == 0) {
                                                                        if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                            if (memory[local6] == 0 == 0) {
                                                                            }
                                                                            revert 6cbeedd1();
                                                                        }
                                                                        revert 118cdaa7(msg.sender);
                                                                    }
                                                                    if ((msg.data[local37] - (msg.data[local37] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                                        undefined local41 = 0x20 + local37; // #refs 1
                                                                        if ((local41 < local8) == 0) {
                                                                            if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                                if (memory[local6] == 0 == 0) {
                                                                                }
                                                                                revert 6cbeedd1();
                                                                            }
                                                                            revert 118cdaa7(msg.sender);
                                                                        }
                                                                        if ((msg.data[local41] - (msg.data[local41] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                                            undefined local45 = 0x20 + local41; // #refs 1
                                                                            if ((local45 < local8) == 0) {
                                                                                if ((msg.sender - ((0x1 << 0xa0) - 0x1 & storage[memory[0x0]])) == 0) {
                                                                                    if (memory[local6] == 0 == 0) {
                                                                                    }
                                                                                    revert 6cbeedd1();
                                                                                }
                                                                                revert 118cdaa7(msg.sender);
                                                                            }
                                                                            if ((msg.data[local45] - (msg.data[local45] & (0x1 << 0xa0) - 0x1)) == 0) {
                                                                                undefined local49 = 0x20 + local45; // #refs 1
                                                                                if ((local49 < local8) == 0) {
                                                                                }
                                                                                if ((msg.data[local49] - (msg.data[local49] & (0x1 << 0xa0) - 0x1)) == 0) {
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
                                revert 4e487b71(0x41);
                            }
                            revert 4e487b71(0x41);
                        }
                    }
                }
            }
        }
    }

    function 5c40f6f4(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                if ((_arg0 - _arg0 == 0 == 0) == 0) {
                }
            }
        }
    }

    function 715018a6(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
            }
        }
    }

    function 7ac07dcc(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    return mapping1[_arg0];
                }
            }
        }
    }

    function 7b42db0f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((var_2 >>> 0xa0 & 0xff) == 0 == 0) {
                        if (((0x1 << 0xa0) - 0x1 & mapping5[msg.sender]) == 0) {
                            if ((0xff & mapping2[msg.sender][2]) == 0 == 0) {
                                if ((0xff & mapping2[_arg0][2]) == 0) {
                                    undefined local6 = memory[0x40]; // #refs 5
                                    undefined local8 = 0x40; // #refs 3
                                    undefined local9 = keccak256(msg.sender, 0x1); // #refs 1
                                    undefined local10 = (0x1 << 0xa0) - 0x1; // #refs 1
                                    undefined local11 = 0x1; // #refs 1
                                    undefined local15 = 0xff; // #refs 1
                                    undefined local16 = storage[0x2 + local9]; // #refs 1
                                    undefined local22 = 0x0; // #refs 4
                                    undefined local23 = keccak256(_arg0, 0x1); // #refs 1
                                    storage[keccak256(_arg0, 0x1)] = local10 & memory[local6] | ~((0x1 << 0xa0) - 0x1) & storage[local23];
                                    storage[0x1 + keccak256(_arg0, 0x1)] = memory[local6 + 0x20];
                                    storage[0x2 + keccak256(_arg0, 0x1)] = local11 | 0xff0000 & memory[local6 + 0x80] == 0 == 0 << 0x10 | 0xff00 & memory[local6 + 0x60] == 0 == 0 << 0x8 | storage[0x2 + local23] & ~0xffffff;
                                    storage[keccak256(msg.sender, 0x4)] = local10 & local2 | ~((0x1 << 0xa0) - 0x1) & storage[keccak256(msg.sender, 0x4)];
                                    mapping6[_arg0] = mapping6[msg.sender];
                                    log(0x53d43647b4e7165b1dd70c590a9244d650c4d257cbb62b799357578e780579ad, msg.sender, local10 & local2);
                                    return;
                                }
                                revert eb31b544();
                            }
                            revert ca40dfa3();
                        }
                        revert 1bc82a18();
                    }
                    revert 4ad6521d();
                }
            }
        }
    }

    function 8129fc1c(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                undefined local2 = storage[memory[0x0]]; // #refs 9
                if (local2 & 0xffffffffffffffff == 0 == 0) {
                    if (0x1 == local2 & 0xffffffffffffffff == 0) {
                        if (local2 & 0xffffffffffffffff == 0 == 0 == 0) {
                            if (local2 & 0xffffffffffffffff == 0 == 0 == 0) {
                                storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                                if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                            undefined local8 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                            if (local8 == 0 == 0) {
                                                storage[this.code[0xf19:(0xf19+0x20)]] = local8 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                                log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local8);
                                                if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                                    return;
                                                }
                                                storage[this.code[0xf39:(0xf39+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                                log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                                return;
                                            }
                                            revert 1e4fbdf7(0x0);
                                        }
                                        revert d7e6bcf8();
                                    }
                                    revert d7e6bcf8();
                                }
                                storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        undefined local8 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                        if (local8 == 0 == 0) {
                                            storage[this.code[0xf19:(0xf19+0x20)]] = local8 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local8);
                                            if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                                return;
                                            }
                                            storage[this.code[0xf39:(0xf39+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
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
                        if (0x1 == local2 & 0xffffffffffffffff == 0 == 0) {
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                            if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        undefined local8 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                        if (local8 == 0 == 0) {
                                            storage[this.code[0xf19:(0xf19+0x20)]] = local8 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local8);
                                            if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                                return;
                                            }
                                            storage[this.code[0xf39:(0xf39+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                            log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                            return;
                                        }
                                        revert 1e4fbdf7(0x0);
                                    }
                                    revert d7e6bcf8();
                                }
                                revert d7e6bcf8();
                            }
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    undefined local8 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                    if (local8 == 0 == 0) {
                                        storage[this.code[0xf19:(0xf19+0x20)]] = local8 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                        log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local8);
                                        if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                            return;
                                        }
                                        storage[this.code[0xf39:(0xf39+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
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
                    if (local2 & 0xffffffffffffffff == 0 == 0 == 0) {
                        if (local2 & 0xffffffffffffffff == 0 == 0 == 0) {
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                            if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                    if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                                        undefined local8 = (0x1 << 0xa0) - 0x1 & msg.sender; // #refs 1
                                        if (local8 == 0 == 0) {
                                            storage[this.code[0xf19:(0xf19+0x20)]] = local8 | storage[memory[0x0]] & ~((0x1 << 0xa0) - 0x1);
                                            log(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0, (0x1 << 0xa0) - 0x1 & storage[memory[0x0]], local8);
                                            if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                                                return;
                                            }
                                            storage[this.code[0xf39:(0xf39+0x20)]] = storage[memory[0x0]] & ~0xff0000000000000000;
                                            log(0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2, 0x1);
                                            return;
                                        }
                                        revert 1e4fbdf7(0x0);
                                    }
                                    revert d7e6bcf8();
                                }
                                revert d7e6bcf8();
                            }
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                            if ((storage[memory[0x0]] >>> 0x40 & 0xff) == 0 == 0) {
                            }
                            revert d7e6bcf8();
                        }
                        revert f92ee8a9();
                    }
                    if (address(address(this)).code.length == 0 == 0 == 0) {
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                        if ((local2 >>> 0x40 & 0xff) == 0 == 0) {
                        }
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                    }
                    revert f92ee8a9();
                }
                undefined local5 = (local2 >>> 0x40 & 0xff) == 0; // #refs 4
                if (0x1 == local2 & 0xffffffffffffffff == 0) {
                    if (local5 == 0 == 0) {
                        if (local5 == 0 == 0) {
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                            if (local5 == 0) {
                            }
                            storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                        }
                        revert f92ee8a9();
                    }
                    if (0x1 == local2 & 0xffffffffffffffff == 0 == 0) {
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                        if (local5 == 0) {
                        }
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                    }
                    revert f92ee8a9();
                }
                if (local5 == 0 == 0) {
                    if (local5 == 0 == 0) {
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                        if (local5 == 0) {
                        }
                        storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                    }
                    revert f92ee8a9();
                }
                if (address(address(this)).code.length == 0 == 0 == 0) {
                    storage[this.code[0xf39:(0xf39+0x20)]] = 0x1 | local2 & ~0xffffffffffffffff;
                    if (local5 == 0) {
                    }
                    storage[this.code[0xf39:(0xf39+0x20)]] = 0x10000000000000001 | ~0xffffffffffffffffff & local2;
                }
                revert f92ee8a9();
            }
        }
    }

    function 81bac14f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 4
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    if ((0xff & mapping2[msg.sender][2]) == 0) {
                        if ((0xff & mapping2[_arg0][2]) == 0 == 0) {
                            if (0xff & mapping2[_arg0][2] >>> 0x10 == 0) {
                                if (0xff & mapping2[_arg0][2] >>> 0x10 == 0) {
                                    undefined local11 = 0x40; // #refs 1
                                    storage[keccak256(msg.sender, 0x1)] = (0x1 << 0xa0) - 0x1 & local2 | ~((0x1 << 0xa0) - 0x1) & storage[keccak256(msg.sender, 0x1)];
                                    storage[0x2 + keccak256(msg.sender, 0x1)] = 0x1 | ~0xff & storage[0x2 + keccak256(msg.sender, 0x1)];
                                    mapping6[msg.sender] = block.timestamp;
                                    log(0x134e488c9ec34adcb877a470e73f71dd0073b0ec5910a13a4da0b02d0aec3c7b, msg.sender, (0x1 << 0xa0) - 0x1 & local2, block.timestamp);
                                    return;
                                }
                                revert 968fb308();
                            }
                            if ((var_2 & (0x1 << 0xa0) - 0x1) != ((0x1 << 0xa0) - 0x1 & local2) == 0) {
                                undefined local12 = 0x40; // #refs 1
                                storage[keccak256(msg.sender, 0x1)] = (0x1 << 0xa0) - 0x1 & local2 | ~((0x1 << 0xa0) - 0x1) & storage[keccak256(msg.sender, 0x1)];
                                storage[0x2 + keccak256(msg.sender, 0x1)] = 0x1 | ~0xff & storage[0x2 + keccak256(msg.sender, 0x1)];
                                mapping6[msg.sender] = block.timestamp;
                                log(0x134e488c9ec34adcb877a470e73f71dd0073b0ec5910a13a4da0b02d0aec3c7b, msg.sender, (0x1 << 0xa0) - 0x1 & local2, block.timestamp);
                                return;
                            }
                            revert 968fb308();
                        }
                        revert ca40dfa3();
                    }
                    revert eb31b544();
                }
            }
        }
    }

    function 8b1b925f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

    function 8da5cb5b(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return storage[this.code[0xf19:(0xf19+0x20)]];
            }
        }
    }

    function 9e0b54ee(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_1;
            }
        }
    }

    function a0cb8ea3(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_2;
            }
        }
    }

    function b8bdcba2(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x0) == 0) {
                return var_2 >>> 0xa0;
            }
        }
    }

    function beb92f55(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

    function f044f4f8(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

    function f2fde38b(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

    function f4b35538(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

    function fe0f5b69(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
            }
        }
    }

}
