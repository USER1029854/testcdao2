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
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    bool public migrateStatus;
    uint256 public newTimestamp;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_e;
    
    error OwnableInvalidOwner(address);
    event AddressUpdated(address, address);
    event Event_9cf56b2e();
    event Bind(address, address, uint256);
    event Initialized(uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        store_a = uint96(store_a);
        emit OwnershipTransferred(address(store_a), 0);
    }
    
    /// @custom:selector    0x81bac14f
    /// @custom:signature   bind(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function bind(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(bytes1(storage_map_b[var_a]), CustomError_eb31b544());
        var_a = address(arg0);
        require(!(bytes1(storage_map_b[var_a])), CustomError_968fb308());
        var_a = address(arg0);
        require(bytes1(storage_map_b[var_a] >> 0x10), CustomError_968fb308());
        require(!(address(migrateStatus) == (address(arg0))), CustomError_968fb308());
        var_a = msg.sender;
        var_b = 0x01;
        storage_map_d[var_a] = (address(arg0)) | (uint96(storage_map_d[var_a]));
        storage_map_b[var_a] = var_b | (uint248(storage_map_b[var_a]));
        storage_map_d[var_a] = block.timestamp;
        emit Bind(msg.sender, address(arg0), block.timestamp);
    }
    
    /// @custom:selector    0x7ac07dcc
    /// @custom:signature   isCaller(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isCaller(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0x55ec13e7
    /// @custom:signature   Unresolved_55ec13e7(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_55ec13e7(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a] >> 0x10));
    }
    
    /// @custom:selector    0x551a1328
    /// @custom:signature   getReferrerCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getReferrerCount(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x21c36986
    /// @custom:signature   Unresolved_21c36986() public payable
    function Unresolved_21c36986() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_dcad2198());
        var_a = msg.sender;
        require(bytes1(storage_map_b[var_a] >> 0x08), CustomError_dcad2198());
        var_a = msg.sender;
        storage_map_f[var_a] = (uint248(storage_map_f[var_a])) | 0x0100;
        emit Event_9cf56b2e(msg.sender);
    }
    
    /// @custom:selector    0x4a9fefc7
    /// @custom:signature   getReferrer(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getReferrer(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_d[var_a]);
    }
    
    /// @custom:selector    0xf044f4f8
    /// @custom:signature   Unresolved_f044f4f8(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f044f4f8(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!newTimestamp);
        address var_a = address(arg0);
        require(storage_map_d[var_a] < newTimestamp);
        return 0;
        return 0x01;
        return 0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        store_a = (address(arg0)) | (uint96(store_a));
        emit OwnershipTransferred(address(store_a), address(arg0));
    }
    
    /// @custom:selector    0x3d9b4c6a
    /// @custom:signature   isAnswered(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isAnswered(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a] >> 0x08));
    }
    
    /// @custom:selector    0x5c40f6f4
    /// @custom:signature   Unresolved_5c40f6f4(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5c40f6f4(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        migrateStatus = (bytes1(arg0 << 0xa0)) | (uint248(migrateStatus));
    }
    
    /// @custom:selector    0x57ee6eda
    /// @custom:signature   Unresolved_57ee6eda(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_57ee6eda(address arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((arg1 << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_c + (uint248((arg1 << 0x05) + 0x3f))) < var_c));
        uint256 var_c = var_c + (uint248((arg1 << 0x05) + 0x3f));
        require(((arg1 + (arg1 << 0x05)) + 0x24) > msg.data.length);
        require((0x24 + arg1) < ((arg1 + (arg1 << 0x05)) + 0x24));
        require(msg.data[0x24 + arg1] - (address(msg.data[0x24 + arg1])));
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        require(!var_c.length, CustomError_e2109c2c());
        require(!(!address(var_e)), CustomError_e2109c2c());
        address var_a = address(var_e);
        require(bytes1(storage_map_b[var_a] >> 0x10), CustomError_e2109c2c());
        require(0, CustomError_e2109c2c());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_e2109c2c());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_c.length), CustomError_e2109c2c());
        require(!(address(var_e)), CustomError_e2109c2c());
        require((var_c.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_c.length, CustomError_6cbeedd1());
    }
    
    /// @custom:selector    0x2f444709
    /// @custom:signature   Unresolved_2f444709(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f444709(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public payable
    function initialize() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(uint64(store_a)), CustomError_1e4fbdf7());
        require(0x01 == (uint64(store_a)), CustomError_1e4fbdf7());
        require(!(!uint64(store_a)), CustomError_1e4fbdf7());
        require(address(this).code.length, CustomError_1e4fbdf7());
        store_a = 0x01 | (uint192(store_a));
        require(!(bytes1(store_a >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_a >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_a >> 0x40)), CustomError_1e4fbdf7());
        require(!(address(msg.sender)), CustomError_1e4fbdf7());
        store_a = (address(msg.sender)) | (uint96(store_a));
        emit OwnershipTransferred(address(store_a), address(msg.sender));
        require(!(bytes1(store_a >> 0x40)), CustomError_1e4fbdf7());
        store_a = uint248(store_a);
        emit Initialized(0x01);
        store_a = 0x010000000000000001 | (uint184(store_a));
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_a)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0xfe0f5b69
    /// @custom:signature   Unresolved_fe0f5b69(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe0f5b69(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_d[var_a]);
    }
    
    /// @custom:selector    0x1c1b8772
    /// @custom:signature   update(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function update(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_d[var_a])), CustomError_ca40dfa3());
        var_a = address(arg0);
        require(!(bytes1(storage_map_b[var_a])), CustomError_ca40dfa3());
        var_a = address(arg0);
        require(!(bytes1(storage_map_d[var_a])), CustomError_ca40dfa3());
        var_a = address(arg0);
        storage_map_d[var_a] = 0x01 | (uint248(storage_map_d[var_a]));
        var_a = address(storage_map_d[var_a]);
        require((storage_map_h[var_a] + 0x01) < (storage_map_h[var_a]), CustomError_ca40dfa3());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_h[var_a] = (storage_map_h[var_a]) + 0x01;
    }
    
    /// @custom:selector    0xbeb92f55
    /// @custom:signature   setCaller(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCaller(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_d[var_a] = (uint248(storage_map_d[var_a])) | (bytes1(!storage_map_d[var_a]));
    }
    
    /// @custom:selector    0x1959a002
    /// @custom:signature   userInfo(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function userInfo(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(address(storage_map_d[var_a]), storage_map_e[var_a], !(!bytes1(storage_map_f[var_a])), !(!bytes1(storage_map_f[var_a] >> 0x08)), (bytes1(storage_map_f[var_a] >> 0x10)));
    }
    
    /// @custom:selector    0x2fef5e5d
    /// @custom:signature   setNewTimestamp(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setNewTimestamp(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_a)), CustomError_118cdaa7());
        newTimestamp = arg0;
    }
    
    /// @custom:selector    0x7b42db0f
    /// @custom:signature   migrateAddress(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function migrateAddress(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(bytes1(migrateStatus >> 0xa0)), CustomError_1bc82a18());
        address var_a = msg.sender;
        require(address(storage_map_d[var_a]), CustomError_1bc82a18());
        var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_eb31b544());
        var_a = address(arg0);
        require(bytes1(storage_map_b[var_a]), CustomError_eb31b544());
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), CustomError_ca40dfa3());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        var_a = address(arg0);
        var_b = 0x01;
        storage_map_d[var_a] = (address(var_c.length)) | (uint96(storage_map_d[var_a]));
        storage_map_h[var_a] = var_j;
        storage_map_b[var_a] = var_b | (bytes1((var_k) << 0x10) | (bytes1((var_l) << 0x08) | (uint232(storage_map_b[var_a]))));
        var_a = msg.sender;
        storage_map_d[var_a] = (address(arg0)) | (uint96(storage_map_d[var_a]));
        var_a = address(arg0);
        storage_map_d[var_a] = storage_map_d[var_a];
        emit AddressUpdated(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_a);
    }
    
    /// @custom:selector    0x8b1b925f
    /// @custom:signature   isValid(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValid(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0xf4b35538
    /// @custom:signature   isBind(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isBind(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
}