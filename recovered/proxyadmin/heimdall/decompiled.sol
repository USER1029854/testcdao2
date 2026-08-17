// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    
    address public owner;
    
    error OwnableInvalidOwner(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x9623609d
    /// @custom:signature   Unresolved_9623609d(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9623609d(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(!((arg2 + 0x23) < msg.data.length), CustomError_118cdaa7());
        require(arg2 > 0xffffffffffffffff, CustomError_118cdaa7());
        require(((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) < var_c), CustomError_118cdaa7());
        uint256 var_c = var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f));
        require(((arg2 + (arg2)) + 0x24) > msg.data.length, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: msg.value }upgradeToAndCall_23573451(); // call
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
}