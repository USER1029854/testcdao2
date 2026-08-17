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
    uint256 public epochLength;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_v;
    uint256 storage_map_v[store_g << 0x01];
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_j;
    address public token;
    address public treasury;
    mapping(bytes32 => bytes32) storage_map_k;
    bytes32 store_c;
    uint256 store_e;
    mapping(bytes32 => bytes32) storage_map_i;
    uint256 public daoRewardRatio;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_l;
    address public dao;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_u;
    bytes32 storage_map_w[(store_g << 0x01) + keccak256(var_a)];
    mapping(bytes32 => bytes32) storage_map_o;
    
    error OwnableInvalidOwner(address);
    event Initialized(uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        store_c = uint96(store_c);
        emit OwnershipTransferred(address(store_c), 0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        store_c = (address(arg0)) | (uint96(store_c));
        emit OwnershipTransferred(address(store_c), address(arg0));
    }
    
    /// @custom:selector    0xeb990c59
    /// @custom:signature   initialize(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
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
        treasury = (uint96(treasury)) | (address(arg0));
        token = (uint96(token)) | (address(arg1));
        epochLength = arg2;
        store_e = arg3;
        daoRewardRatio = 0x64;
        require(!(bytes1(store_c >> 0x40)), CustomError_1e4fbdf7());
        store_c = uint248(store_c);
        emit Initialized(0x01);
        store_c = 0x010000000000000001 | (uint184(store_c));
        require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_c)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0xfe3fbbad
    /// @custom:signature   removeRecipient(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function removeRecipient(uint256 arg0, address arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!arg0 < store_g);
        var_a = 0x07;
        require(address(arg1) - (address(storage_map_h[(arg0 << 0x01) + keccak256(var_a)])));
        require(!arg0 < store_g);
    }
    
    /// @custom:selector    0x2e340599
    /// @custom:signature   info(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function info(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_g);
        require(!arg0 < store_g);
        var_a = 0x07;
        return abi.encodePacked(storage_map_i[arg0 << 0x01], address(storage_map_j[(arg0 << 0x01) + keccak256(var_a)]));
    }
    
    /// @custom:selector    0xbc3b2b12
    /// @custom:signature   adjustments(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function adjustments(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_k[var_a])), storage_map_l[var_a], storage_map_m[var_a]);
    }
    
    /// @custom:selector    0xe4fc6b6d
    /// @custom:signature   distribute() public payable returns (bool)
    function distribute() public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(store_e > block.number);
        return 0;
        require(store_e > (store_e + epochLength));
        store_e = store_e + epochLength;
        require(!0 < store_g);
        require(!0 < store_g);
        var_b = 0x07;
        require(storage_map_n[var_b]);
        require(!0 < store_g);
        require(!0 < store_g);
        var_b = 0x07;
        (bool success, bytes memory ret0) = address(token).totalSupply(); // staticcall
        require(!(((0 * (storage_map_n[var_b])) / 0) == (storage_map_n[var_b])) | !0);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!address(treasury).code.length);
        address var_d = address(storage_map_o[0 + keccak256(var_b)]);
        (bool success, bytes memory ret0) = address(treasury).Unresolved_6a20de92(var_d); // call
        require(((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_g = var_g + 0x60;
        require(storage_map_q[var_b]);
        require(!bytes1(storage_map_p[var_b]));
        require(!0 < store_g);
        var_b = 0x07;
        require(storage_map_n[var_b] > (storage_map_n[var_b] + (var_j)));
        require(((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        if (store_g) {
            if (daoRewardRatio) {
                if (address(dao)) {
                    if (!store_g) {
                        return 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x36d33f44
    /// @custom:signature   nextRewardFor(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nextRewardFor(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(0 < store_g);
        require(!0 < store_g);
        var_a = 0x07;
        require(address(storage_map_t[0 + keccak256(var_a)]) == (address(arg0)));
        require(!0 < store_g);
        var_a = 0x07;
        (bool success, bytes memory ret0) = address(token).totalSupply(); // staticcall
        require(!(((0 * (storage_map_u[var_a])) / 0) == (storage_map_u[var_a])) | !0);
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return 0;
    }
    
    /// @custom:selector    0x5db854b0
    /// @custom:signature   Unresolved_5db854b0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5db854b0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - arg1);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
        uint256 var_c = var_c + 0x60;
        uint256 var_a = arg0;
        storage_map_k[var_a] = (bytes1(var_c.length)) | (uint248(storage_map_k[var_a]));
        storage_map_l[var_a] = var_h;
        storage_map_m[var_a] = var_i;
        return ;
    }
    
    /// @custom:selector    0xf7982243
    /// @custom:signature   addRecipient(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function addRecipient(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!address(arg0));
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        uint256 var_c = var_c + 0x40;
        require(!store_g < 0x010000000000000000);
        store_g = store_g + 0x01;
        require(!store_g < store_g);
        require(0);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_v[store_g << 0x01] = var_c.length;
        storage_map_w[(store_g << 0x01) + keccak256(var_a)] = (uint96(storage_map_w[(store_g << 0x01) + keccak256(var_a)])) | (address(var_f));
        return ;
    }
    
    /// @custom:selector    0x87d66e58
    /// @custom:signature   Unresolved_87d66e58(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_87d66e58(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_118cdaa7());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        epochLength = arg0;
        store_e = arg1;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_c);
    }
    
    /// @custom:selector    0x5db5790e
    /// @custom:signature   setDaoRewardRatio(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDaoRewardRatio(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0 > 0x64);
        daoRewardRatio = arg0;
    }
    
    /// @custom:selector    0x815e1ac2
    /// @custom:signature   setDaoRewardAddress(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setDaoRewardAddress(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!address(arg0));
        dao = (uint96(dao)) | (address(arg0));
        return ;
    }
    
    /// @custom:selector    0xc9fa8b2a
    /// @custom:signature   nextRewardAt(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nextRewardAt(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        (bool success, bytes memory ret0) = address(token).totalSupply(); // staticcall
        require(!(((0 * arg0) / 0) == arg0) | !0);
        return (0 * arg0) / 0x0f4240;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
    }
}