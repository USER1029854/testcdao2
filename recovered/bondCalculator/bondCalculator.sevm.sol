// ==== sevm decompilation ====
// SPDX-License-Identifier: UNLICENSED
// Metadata ipfs://Qme3q1mQG5bXEUEYP2o4cP6kiKgkZy2CjSWkTCPshTdecN
pragma solidity 0.8.30;

contract Contract {

    fallback() external payable {
        undefined local0 = 0x80; // #refs 3
        require((msg.data.length < 0x4) == 0);
        undefined local1 = msg.data >>> 0xe0; // #refs 3
        if (msg.sig == 32da80a3) {
            $32da80a3();
        } else {
            if (msg.sig == 4249719f) {
                $4249719f();
            } else {
                if (msg.sig == 490084ef) {
                    $490084ef();
                } else {
                    if (msg.sig == 68637549) {
                        $68637549();
                    } else {
                        revert();
                    }
                }
            }
        }
    }

    function 68637549(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = memory[0x40]; // #refs 3
                    undefined local4 = (0x1 << 0xa0) - 0x1 & local2; // #refs 2
                    if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0 == 0) {
                        if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0) {
                            undefined local6 = memory[0x40]; // #refs 2
                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0 == 0) {
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0) {
                                    undefined local8 = memory[0x40]; // #refs 3
                                    if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0 == 0) {
                                        if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0) {
                                            undefined local10 = memory[0x40]; // #refs 2
                                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0 == 0) {
                                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0) {
                                                    undefined local13 = 0x0 & 0xff; // #refs 1
                                                    undefined local14 = local13 + (0x0 & 0xff); // #refs 1
                                                    undefined local15 = memory[0x40]; // #refs 2
                                                    if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0 == 0) {
                                                        if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0) {
                                                        }
                                                        if ((0x20 > returndatasize()) == 0) {
                                                        }
                                                    }
                                                }
                                                if ((0x20 > returndatasize()) == 0) {
                                                }
                                            }
                                        }
                                        undefined local10 = 0x20; // #refs 2
                                        if ((local10 > returndatasize()) == 0) {
                                        }
                                    }
                                }
                                if ((0x20 > returndatasize()) == 0) {
                                }
                            }
                        }
                        undefined local6 = 0x20; // #refs 2
                        if ((local6 > returndatasize()) == 0) {
                        }
                    }
                }
            }
            revert();
        }
        revert();
    }

    function 32da80a3(/*no signature*/) public payable returns (unknown) {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = local2 & (0x1 << 0xa0) - 0x1; // #refs 1
                    if (staticcall(gasleft(),local3,local0,0x4,local0,0x60) == 0 == 0) {
                        if (staticcall(gasleft(),local3,local0,0x4,local0,0x60) == 0) {
                            undefined local5 = memory[0x40]; // #refs 3
                            if (staticcall(gasleft(),local3,local5,0x4,local5,0x20) == 0 == 0) {
                                if (staticcall(gasleft(),local3,local5,0x4,local5,0x20) == 0) {
                                    undefined local8 = (0x1 << 0xa0) - 0x1 & 0x8d65744527f55d0b2338350912d5c99a81ddf0e2; // #refs 1
                                    undefined local9 = memory[0x40]; // #refs 6
                                    if (staticcall(gasleft(),local3,local9,0x4,local9,0x20) == 0 == 0) {
                                        require(staticcall(gasleft(),local3,local9,0x4,local9,0x20), "Invalid pair");
                                        if ((0x20 > returndatasize()) == 0) {
                                            undefined local14 = memory[local9]; // #refs 1
                                            if ((local14 - (local14 & (0x1 << 0xa0) - 0x1)) == 0) {
                                                if ((((0x1 << 0xa0) - 0x1 & local14) - local8) == 0) {
                                                    undefined local15 = memory[0x40]; // #refs 3
                                                    if (staticcall(gasleft(),local8,local15,0x4,local15,0x20) == 0 == 0) {
                                                        if (staticcall(gasleft(),local8,local15,0x4,local15,0x20) == 0) {
                                                            undefined local18 = 0xa ** 0x0 & 0xff; // #refs 1
                                                            undefined local20 = memory[0x40]; // #refs 3
                                                            undefined local21 = (0x1 << 0xa0) - 0x1 & local2; // #refs 2
                                                            if (staticcall(gasleft(),local21,local20,0x4,local20,0x20) == 0 == 0) {
                                                                if (staticcall(gasleft(),local21,local20,0x4,local20,0x20) == 0) {
                                                                    undefined local23 = memory[0x40]; // #refs 3
                                                                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local23,0x4,local23,0x20) == 0 == 0) {
                                                                        if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local23,0x4,local23,0x20) == 0) {
                                                                            undefined local25 = memory[0x40]; // #refs 3
                                                                            if (staticcall(gasleft(),local21,local25,0x4,local25,0x20) == 0 == 0) {
                                                                                if (staticcall(gasleft(),local21,local25,0x4,local25,0x20) == 0) {
                                                                                    undefined local27 = memory[0x40]; // #refs 3
                                                                                    if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local27,0x4,local27,0x20) == 0 == 0) {
                                                                                        if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local27,0x4,local27,0x20) == 0) {
                                                                                            undefined local30 = 0x0 & 0xff; // #refs 1
                                                                                            undefined local31 = local30 + (0x0 & 0xff); // #refs 3
                                                                                            undefined local32 = memory[0x40]; // #refs 3
                                                                                            if (staticcall(gasleft(),local21,local32,0x4,local32,0x20) == 0 == 0) {
                                                                                                if (staticcall(gasleft(),local21,local32,0x4,local32,0x20) == 0) {
                                                                                                    undefined local34 = memory[0x40]; // #refs 2
                                                                                                    undefined local38 = local31 - 0x0 & 0xff; // #refs 3
                                                                                                    undefined local39 = memory[0x40]; // #refs 8
                                                                                                    if (staticcall(gasleft(),local21,local39,0x4,local39,0x60) == 0 == 0) {
                                                                                                        if (staticcall(gasleft(),local21,local39,0x4,local39,0x60) == 0) {
                                                                                                            undefined local43 = memory[0x40]; // #refs 2
                                                                                                            undefined local46 = 0xa ** local38; // #refs 5
                                                                                                            undefined local48 = 0x0; // #refs 1
                                                                                                            undefined local49 = local48 / local46; // #refs 2
                                                                                                            undefined local50 = local46 * local49; // #refs 1
                                                                                                            if ((local50 / local46 == local49 | local46 == 0) == 0 == 0) {
                                                                                                                undefined local53 = memory[0x40]; // #refs 3
                                                                                                                undefined local59 = memory[0x40]; // #refs 3
                                                                                                                revert('Invalid instruction (0x5e)');
                                                                                                            }
                                                                                                            revert 4e487b71(0x11);
                                                                                                        }
                                                                                                        if ((0x60 > returndatasize()) == 0) {
                                                                                                            undefined local45 = memory[local39]; // #refs 1
                                                                                                            if ((local45 - (local45 & (0x1 << 0x70) - 0x1)) == 0) {
                                                                                                                undefined local46 = memory[local39 + 0x20]; // #refs 1
                                                                                                                if ((local46 - (local46 & (0x1 << 0x70) - 0x1)) == 0) {
                                                                                                                    undefined local47 = memory[local39 + 0x40]; // #refs 1
                                                                                                                    if ((local47 - (local47 & 0xffffffff)) == 0) {
                                                                                                                        undefined local49 = local45 & (0x1 << 0x70) - 0x1; // #refs 4
                                                                                                                        if (local49 == 0 == 0) {
                                                                                                                            undefined local50 = local46 & (0x1 << 0x70) - 0x1; // #refs 1
                                                                                                                            undefined local51 = local49 * local50; // #refs 3
                                                                                                                            if ((local51 / local49 == local50 | local49 == 0) == 0 == 0) {
                                                                                                                                if (local49 == 0 == 0) {
                                                                                                                                    if ((local51 / local49 - local50) == 0) {
                                                                                                                                        undefined local52 = memory[0x40]; // #refs 2
                                                                                                                                        undefined local55 = 0xa ** local38; // #refs 5
                                                                                                                                        undefined local57 = local51 / local55; // #refs 15
                                                                                                                                        undefined local58 = local55 * local57; // #refs 1
                                                                                                                                        if ((local58 / local55 == local57 | local55 == 0) == 0 == 0) {
                                                                                                                                            if ((local58 > local58 + local51 % local55) == 0) {
                                                                                                                                                if ((local58 + local51 % local55 - local51) == 0) {
                                                                                                                                                    if ((local57 > 0x3) == 0 == 0) {
                                                                                                                                                        undefined local60 = memory[0x40]; // #refs 2
                                                                                                                                                        undefined local64 = local57 >>> 0x1; // #refs 3
                                                                                                                                                        undefined local65 = local64 * 0x2; // #refs 1
                                                                                                                                                        if ((local64 - local65 / 0x2) == 0) {
                                                                                                                                                            if ((local65 > local65 + (local57 & 0x1)) == 0) {
                                                                                                                                                                if ((local65 + (local57 & 0x1) - local57) == 0) {
                                                                                                                                                                    undefined local67 = local64 + 0x1; // #refs 16
                                                                                                                                                                    if ((local64 > local67) == 0) {
                                                                                                                                                                        if ((local67 < local64) == 0) {
                                                                                                                                                                            if ((local67 < local57) == 0) {
                                                                                                                                                                                if (local57 == 0 == 0) {
                                                                                                                                                                                    undefined local68 = local57 * 0x2; // #refs 7
                                                                                                                                                                                    if ((local57 == 0 | 0x2 == local68 / local57) == 0 == 0) {
                                                                                                                                                                                        if (local57 == 0 == 0) {
                                                                                                                                                                                            if ((local68 / local57 - 0x2) == 0) {
                                                                                                                                                                                                undefined local69 = memory[0x40]; // #refs 3
                                                                                                                                                                                                if (local68 == 0 == 0 == 0 == 0) {
                                                                                                                                                                                                    undefined local74 = 0x0; // #refs 1
                                                                                                                                                                                                    if (local68 == 0 == 0) {
                                                                                                                                                                                                        undefined local76 = local68 * local74 / local68; // #refs 1
                                                                                                                                                                                                        if ((local76 / local68 == local74 / local68 | local68 == 0) == 0 == 0) {
                                                                                                                                                                                                            if (local68 == 0 == 0) {
                                                                                                                                                                                                                if ((local76 > local76 + local74 % local68) == 0) {
                                                                                                                                                                                                                    if ((local76 + local74 % local68 - local74) == 0) {
                                                                                                                                                                                                                        return 0x0 / memory[0xe0] * memory[0x100] * 0x2;
                                                                                                                                                                                                                    }
                                                                                                                                                                                                                    revert 4e487b71(0x1);
                                                                                                                                                                                                                }
                                                                                                                                                                                                                revert 4e487b71(0x11);
                                                                                                                                                                                                            }
                                                                                                                                                                                                            revert 4e487b71(0x12);
                                                                                                                                                                                                        }
                                                                                                                                                                                                        revert 4e487b71(0x11);
                                                                                                                                                                                                    }
                                                                                                                                                                                                    revert 4e487b71(0x12);
                                                                                                                                                                                                }
                                                                                                                                                                                                undefined local74 = memory[0x40]; // #refs 3
                                                                                                                                                                                                revert('Invalid instruction (0x5e)');
                                                                                                                                                                                            }
                                                                                                                                                                                            undefined local69 = memory[0x40]; // #refs 3
                                                                                                                                                                                            revert 08c379a0(0x20, 0x21, 0x536166654d6174683a206d756c7469706c69636174696f6e206f766572666c6f, 0x7700000000000000000000000000000000000000000000000000000000000000);
                                                                                                                                                                                        }
                                                                                                                                                                                        revert 4e487b71(0x12);
                                                                                                                                                                                    }
                                                                                                                                                                                    revert 4e487b71(0x11);
                                                                                                                                                                                }
                                                                                                                                                                                undefined local68 = memory[0x40]; // #refs 3
                                                                                                                                                                                undefined local74 = memory[0x40]; // #refs 3
                                                                                                                                                                                revert('Invalid instruction (0x5e)');
                                                                                                                                                                            }
                                                                                                                                                                            undefined local68 = memory[0x40]; // #refs 3
                                                                                                                                                                            if (local67 == 0 == 0 == 0 == 0) {
                                                                                                                                                                                if (local67 == 0 == 0) {
                                                                                                                                                                                    undefined local72 = local57 / local67; // #refs 3
                                                                                                                                                                                    undefined local73 = local67 * local72; // #refs 1
                                                                                                                                                                                    if ((local73 / local67 == local72 | local67 == 0) == 0 == 0) {
                                                                                                                                                                                        if (local67 == 0 == 0) {
                                                                                                                                                                                            if ((local73 > local73 + local57 % local67) == 0) {
                                                                                                                                                                                                if ((local73 + local57 % local67 - local57) == 0) {
                                                                                                                                                                                                    undefined local75 = local72 + local67; // #refs 3
                                                                                                                                                                                                    if ((local72 > local75) == 0) {
                                                                                                                                                                                                        if ((local75 < local72) == 0) {
                                                                                                                                                                                                            undefined local76 = memory[0x40]; // #refs 2
                                                                                                                                                                                                            undefined local80 = local75 >>> 0x1; // #refs 3
                                                                                                                                                                                                            undefined local81 = local80 * 0x2; // #refs 1
                                                                                                                                                                                                            if ((local80 - local81 / 0x2) == 0) {
                                                                                                                                                                                                                if ((local81 > local81 + (local75 & 0x1)) == 0) {
                                                                                                                                                                                                                    if ((local81 + (local75 & 0x1) - local75) == 0) {
                                                                                                                                                                                                                        if ((local80 < local67) == 0) {
                                                                                                                                                                                                                            if (local67 == 0 == 0) {
                                                                                                                                                                                                                                undefined local83 = local67 * 0x2; // #refs 1
                                                                                                                                                                                                                                if ((local67 == 0 | 0x2 == local83 / local67) == 0 == 0) {
                                                                                                                                                                                                                                    if (local67 == 0 == 0) {
                                                                                                                                                                                                                                        if ((local83 / local67 - 0x2) == 0) {
                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                        undefined local84 = memory[0x40]; // #refs 3
                                                                                                                                                                                                                                        revert 08c379a0(0x20, 0x21, 0x536166654d6174683a206d756c7469706c69636174696f6e206f766572666c6f, 0x7700000000000000000000000000000000000000000000000000000000000000);
                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                    revert 4e487b71(0x12);
                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                revert 4e487b71(0x11);
                                                                                                                                                                                                                            }
                                                                                                                                                                                                                        }
                                                                                                                                                                                                                    }
                                                                                                                                                                                                                    revert 4e487b71(0x1);
                                                                                                                                                                                                                }
                                                                                                                                                                                                                revert 4e487b71(0x11);
                                                                                                                                                                                                            }
                                                                                                                                                                                                            revert 4e487b71(0x11);
                                                                                                                                                                                                        }
                                                                                                                                                                                                        undefined local76 = memory[0x40]; // #refs 2
                                                                                                                                                                                                        revert("SafeMath: addition overflow");
                                                                                                                                                                                                    }
                                                                                                                                                                                                    revert 4e487b71(0x11);
                                                                                                                                                                                                }
                                                                                                                                                                                                revert 4e487b71(0x1);
                                                                                                                                                                                            }
                                                                                                                                                                                            revert 4e487b71(0x11);
                                                                                                                                                                                        }
                                                                                                                                                                                        revert 4e487b71(0x12);
                                                                                                                                                                                    }
                                                                                                                                                                                    revert 4e487b71(0x11);
                                                                                                                                                                                }
                                                                                                                                                                                revert 4e487b71(0x12);
                                                                                                                                                                            }
                                                                                                                                                                            undefined local72 = memory[0x40]; // #refs 3
                                                                                                                                                                            revert('Invalid instruction (0x5e)');
                                                                                                                                                                        }
                                                                                                                                                                        undefined local68 = memory[0x40]; // #refs 2
                                                                                                                                                                        revert("SafeMath: addition overflow");
                                                                                                                                                                    }
                                                                                                                                                                    revert 4e487b71(0x11);
                                                                                                                                                                }
                                                                                                                                                                revert 4e487b71(0x1);
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                    if (local57 == 0) {
                                                                                                                                                    }
                                                                                                                                                    undefined local60 = 0x1; // #refs 4
                                                                                                                                                    undefined local61 = local60 * 0x2; // #refs 1
                                                                                                                                                    if ((local60 == 0 | 0x2 == local61 / local60) == 0 == 0) {
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                                revert 4e487b71(0x1);
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                    undefined local52 = memory[0x40]; // #refs 3
                                                                                                                                    revert 08c379a0(0x20, 0x21, 0x536166654d6174683a206d756c7469706c69636174696f6e206f766572666c6f, 0x7700000000000000000000000000000000000000000000000000000000000000);
                                                                                                                                }
                                                                                                                                revert 4e487b71(0x12);
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                    revert();
                                                                                                                }
                                                                                                                revert();
                                                                                                            }
                                                                                                            revert();
                                                                                                        }
                                                                                                    }
                                                                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                                                }
                                                                                                if ((0x20 > returndatasize()) == 0) {
                                                                                                }
                                                                                            }
                                                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                                        }
                                                                                        if ((0x20 > returndatasize()) == 0) {
                                                                                        }
                                                                                    }
                                                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                                }
                                                                                undefined local27 = 0x20; // #refs 2
                                                                                if ((local27 > returndatasize()) == 0) {
                                                                                }
                                                                            }
                                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                        }
                                                                        if ((0x20 > returndatasize()) == 0) {
                                                                        }
                                                                    }
                                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                                }
                                                                undefined local23 = 0x20; // #refs 2
                                                                if ((local23 > returndatasize()) == 0) {
                                                                }
                                                            }
                                                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                        }
                                                        if ((0x20 > returndatasize()) == 0) {
                                                        }
                                                    }
                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                }
                                                undefined local15 = memory[0x40]; // #refs 2
                                                revert("Invalid pair");
                                            }
                                            revert();
                                        }
                                    }
                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                }
                                if ((0x20 > returndatasize()) == 0) {
                                }
                            }
                            revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                        }
                        if ((0x60 > returndatasize()) == 0) {
                        }
                    }
                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 4249719f(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x40) == 0) {
                undefined local2 = _arg0; // #refs 2
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = memory[0x40]; // #refs 3
                    undefined local4 = (0x1 << 0xa0) - 0x1 & local2; // #refs 2
                    if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0 == 0) {
                        if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0) {
                            undefined local6 = memory[0x40]; // #refs 3
                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0 == 0) {
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0) {
                                    undefined local8 = memory[0x40]; // #refs 3
                                    if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0 == 0) {
                                        if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0) {
                                            undefined local10 = memory[0x40]; // #refs 3
                                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0 == 0) {
                                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0) {
                                                    undefined local13 = 0x0 & 0xff; // #refs 1
                                                    undefined local14 = local13 + (0x0 & 0xff); // #refs 1
                                                    undefined local15 = memory[0x40]; // #refs 3
                                                    if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0 == 0) {
                                                        if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0) {
                                                        }
                                                        if ((0x20 > returndatasize()) == 0) {
                                                        }
                                                    }
                                                    revert(memory[memory[0x40]:(memory[0x40]+returndatasize())]);
                                                }
                                                if ((0x20 > returndatasize()) == 0) {
                                                }
                                            }
                                        }
                                        undefined local10 = 0x20; // #refs 2
                                        if ((local10 > returndatasize()) == 0) {
                                        }
                                    }
                                }
                                if ((0x20 > returndatasize()) == 0) {
                                }
                            }
                        }
                        undefined local6 = 0x20; // #refs 2
                        if ((local6 > returndatasize()) == 0) {
                        }
                    }
                }
                revert();
            }
            revert();
        }
        revert();
    }

    function 490084ef(/*no signature*/) public payable {
        if (msg.value == 0) {
            if ((~0x3 + msg.data.length < 0x20) == 0) {
                undefined local2 = _arg0; // #refs 1
                if ((local2 - (local2 & (0x1 << 0xa0) - 0x1)) == 0) {
                    undefined local3 = memory[0x40]; // #refs 3
                    undefined local4 = (0x1 << 0xa0) - 0x1 & local2; // #refs 2
                    if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0 == 0) {
                        if (staticcall(gasleft(),local4,local3,0x4,local3,0x20) == 0) {
                            undefined local6 = memory[0x40]; // #refs 3
                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0 == 0) {
                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local6,0x4,local6,0x20) == 0) {
                                    undefined local8 = memory[0x40]; // #refs 3
                                    if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0 == 0) {
                                        if (staticcall(gasleft(),local4,local8,0x4,local8,0x20) == 0) {
                                            undefined local10 = memory[0x40]; // #refs 3
                                            if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0 == 0) {
                                                if (staticcall(gasleft(),(0x1 << 0xa0) - 0x1 & 0x0,local10,0x4,local10,0x20) == 0) {
                                                    undefined local13 = 0x0 & 0xff; // #refs 1
                                                    undefined local14 = local13 + (0x0 & 0xff); // #refs 1
                                                    undefined local15 = memory[0x40]; // #refs 3
                                                    if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0 == 0) {
                                                        if (staticcall(gasleft(),local4,local15,0x4,local15,0x20) == 0) {
                                                        }
                                                        if ((0x20 > returndatasize()) == 0) {
                                                        }
                                                    }
                                                }
                                                if ((0x20 > returndatasize()) == 0) {
                                                }
                                            }
                                        }
                                        undefined local10 = 0x20; // #refs 2
                                        if ((local10 > returndatasize()) == 0) {
                                        }
                                    }
                                }
                                if ((0x20 > returndatasize()) == 0) {
                                }
                            }
                        }
                        undefined local6 = 0x20; // #refs 2
                        if ((local6 > returndatasize()) == 0) {
                        }
                    }
                }
                revert();
            }
            revert();
        }
        revert();
    }

}
