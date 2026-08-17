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
    address public proToken;
    address public unresolved_3130f95b;
    address public unresolved_1282331a;
    bytes32 store_c;
    
    error OwnableInvalidOwner(address);
    event Initialized(uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x260fbfb9
    /// @custom:signature   Unresolved_260fbfb9() public payable returns (uint256)
    function Unresolved_260fbfb9() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_3130f95b)), CustomError_094c1ba4());
        require(!address(proToken).code.length);
        (bool success, bytes memory ret0) = address(proToken).balancePool(); // call
        return ;
        if (((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c)) {
        }
    }
    
    /// @custom:selector    0xaa3ec930
    /// @custom:signature   Unresolved_aa3ec930(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aa3ec930(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_a832781a());
        unresolved_1282331a = (uint96(unresolved_1282331a)) | (address(arg0));
        return ;
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(uint64(store_c)), CustomError_1e4fbdf7());
        require(0x01 == (uint64(store_c)), CustomError_1e4fbdf7());
        require(!(!uint64(store_c)), CustomError_1e4fbdf7());
        require(address(this).code.length, CustomError_1e4fbdf7());
        store_c = 0x01 | (uint192(store_c));
        require(!(bytes1(store_c >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_c >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_c >> 0x40)), CustomError_1e4fbdf7());
        require(!(address(msg.sender)), CustomError_1e4fbdf7());
        store_c = (address(msg.sender)) | (uint96(store_c));
        emit OwnershipTransferred(address(store_c), address(msg.sender));
        proToken = (uint96(proToken)) | (address(arg0));
        require(!(bytes1(store_c >> 0x40)), CustomError_1e4fbdf7());
        return ;
        store_c = uint248(store_c);
        emit Initialized(0x01);
        return ;
        store_c = 0x010000000000000001 | (uint184(store_c));
        require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_c)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        store_c = (address(arg0)) | (uint96(store_c));
        emit OwnershipTransferred(address(store_c), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x55ebc363
    /// @custom:signature   updateFeeRatio(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateFeeRatio(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_094c1ba4());
        require(msg.sender - (address(unresolved_1282331a)), CustomError_094c1ba4());
        require(!address(proToken).code.length);
        uint256 var_c = arg0;
        (bool success, bytes memory ret0) = address(proToken).Unresolved_74c6bf41(var_c); // call
        return ;
        require(((var_d + 0) > 0xffffffffffffffff) | ((var_d + 0) < var_d));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return address(store_c);
    }
    
    /// @custom:selector    0x9a799e0f
    /// @custom:signature   Unresolved_9a799e0f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9a799e0f(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_a832781a());
        unresolved_3130f95b = (uint96(unresolved_3130f95b)) | (address(arg0));
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable returns (uint256)
    function renounceOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        store_c = uint96(store_c);
        emit OwnershipTransferred(address(store_c), 0);
        return ;
    }
}