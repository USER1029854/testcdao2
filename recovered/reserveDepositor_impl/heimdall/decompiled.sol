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
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_w;
    address storage_map_v[(storage_map_t[var_c] * 0x05) + keccak256(var_c)];
    address public stakingPool;
    address storage_map_w[(storage_map_t[var_c] * 0x05) + keccak256(var_c)];
    address public base;
    mapping(bytes32 => bytes32) storage_map_s;
    address public OHM;
    mapping(bytes32 => bytes32) storage_map_j;
    address public principle;
    address public treasury;
    address public unresolved_aaaa02a6;
    mapping(bytes32 => bytes32) storage_map_i;
    address storage_map_y[(storage_map_t[var_c] * 0x05) + keccak256(var_c)];
    bytes32 store_l;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_e;
    address storage_map_x[(storage_map_t[var_c] * 0x05) + keccak256(var_c)];
    bytes32 store_p;
    uint256 public bondPriceInUSD;
    mapping(bytes32 => bytes32) storage_map_v;
    address public sOHM;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_t;
    uint256 store_q;
    mapping(bytes32 => bytes32) storage_map_y;
    uint256 storage_map_u[storage_map_t[var_c] * 0x05];
    mapping(bytes32 => bytes32) storage_map_u;
    uint256 store_o;
    
    error CustomError_00000000();
    event BondRedeemed(address, uint256, uint256);
    event Initialized(uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x7927ebf8
    /// @custom:signature   payoutFor(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function payoutFor(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 | (0x64 == ((arg0 * 0x64) / arg0)));
        require(!bondPriceInUSD);
        return (arg0 * 0x64) / bondPriceInUSD;
    }
    
    /// @custom:selector    0x1c32af43
    /// @custom:signature   getBondInfo(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getBondInfo(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        address var_k = storage_map_g[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_7965d56d(var_k); // staticcall
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
    }
    
    /// @custom:selector    0x9c889ffd
    /// @custom:signature   bondCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function bondCount(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0xd7c41c79
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(!(uint64(store_l)), CustomError_1e4fbdf7());
        require(0x01 == (uint64(store_l)), CustomError_1e4fbdf7());
        require(!(!uint64(store_l)), CustomError_1e4fbdf7());
        require(address(this).code.length, CustomError_1e4fbdf7());
        store_l = 0x01 | (uint192(store_l));
        require(!(bytes1(store_l >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_l >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_l >> 0x40)), CustomError_1e4fbdf7());
        require(!(address(msg.sender)), CustomError_1e4fbdf7());
        store_l = (address(msg.sender)) | (uint96(store_l));
        emit OwnershipTransferred(address(store_l), address(msg.sender));
        base = (address(arg0)) | (uint96(base));
        OHM = (address(arg1)) | (uint96(OHM));
        sOHM = (address(arg2)) | (uint96(sOHM));
        principle = (address(arg1)) | (uint96(principle));
        treasury = (address(arg3)) | (uint96(treasury));
        require(((var_b + 0x80) < var_b) | ((var_b + 0x80) > 0xffffffffffffffff), CustomError_1e4fbdf7());
        bondPriceInUSD = arg4;
        store_o = arg5;
        store_p = 0;
        store_q = (uint248(store_q)) | 0x01;
        require(!(bytes1(store_l >> 0x40)), CustomError_1e4fbdf7());
        return ;
        store_l = uint248(store_l);
        emit Initialized(0x01);
        return ;
        store_l = 0x010000000000000001 | (uint184(store_l));
        require(!(bytes1(store_l >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_l >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_l)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x9cd396cd
    /// @custom:signature   Unresolved_9cd396cd(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9cd396cd(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5168b5d7());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_e[var_a])), CustomError_5168b5d7());
        require(!(arg0 < 0x64), CustomError_5168b5d7());
        bondPriceInUSD = arg0;
        return ;
    }
    
    /// @custom:selector    0x2bf6e0a5
    /// @custom:signature   setContract(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setContract(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        unresolved_aaaa02a6 = (uint96(unresolved_aaaa02a6)) | (address(arg1));
        stakingPool = (uint96(stakingPool)) | (address(arg0));
    }
    
    /// @custom:selector    0xea0ddabe
    /// @custom:signature   Unresolved_ea0ddabe(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ea0ddabe(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        store_q = (bytes1(arg0)) | (uint248(store_q));
        return ;
    }
    
    /// @custom:selector    0x13e7c9d8
    /// @custom:signature   operators(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operators(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0x3796c67e
    /// @custom:signature   pendingPayoutFor(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function pendingPayoutFor(address arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!(arg1 < storage_map_e[var_a]), CustomError_c55de20b());
        var_a = address(arg0);
        require(!(arg1 < storage_map_e[var_a]), CustomError_c55de20b());
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), CustomError_c55de20b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(var_j), CustomError_c55de20b());
        require((block.number - (var_k)) > block.number, CustomError_c55de20b());
        require(!(var_l), CustomError_c55de20b());
        require(!((!block.number - (var_k)) | (0x2710 == (((block.number - (var_k)) * 0x2710) / (block.number - (var_k))))), CustomError_c55de20b());
        require(!(var_l), CustomError_c55de20b());
    }
    
    /// @custom:selector    0xbe641077
    /// @custom:signature   Unresolved_be641077(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_be641077(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        address var_d = storage_map_g[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_7965d56d(var_d); // staticcall
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
    }
    
    /// @custom:selector    0x1e9a6950
    /// @custom:signature   redeem(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function redeem(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(address(arg0) - msg.sender, CustomError_71498370());
        address var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!var_j);
        require((block.number - (var_k)) > block.number);
        require(!var_l);
        require(!(!block.number - (var_k)) | (0x2710 == (((block.number - (var_k)) * 0x2710) / (block.number - (var_k)))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!var_l);
        require(((block.number - (var_k)) * 0x2710) / (var_l) < 0x2710);
        storage_map_j[(arg1 * 0x05) + keccak256(var_a)] = uint248(storage_map_j[(arg1 * 0x05) + keccak256(var_a)]);
        uint256 var_n = 0;
        emit BondRedeemed(address(arg0), storage_map_f[arg1 * 0x05], 0);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        require(storage_map_f[arg1 * 0x05]);
        require(!storage_map_f[arg1 * 0x05]);
        var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        address var_o = storage_map_g[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).balanceForGons(var_o); // staticcall
        require(storage_map_f[arg1 * 0x05] > 0, CustomError_1bd6189c());
        var_o = address(this);
        address var_p = address(stakingPool);
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_dd62ed3e(var_o, var_p); // staticcall
        require(0 > (0 + (storage_map_f[arg1 * 0x05])), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        address var_d = address(stakingPool);
        address var_q = var_n + (storage_map_f[arg1 * 0x05]);
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_q); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(stakingPool);
        var_q = 0;
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_q); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(stakingPool);
        var_q = var_n + (storage_map_f[arg1 * 0x05]);
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_q); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_c = var_c;
        require(!address(stakingPool).code.length);
        var_o = storage_map_f[arg1 * 0x05];
        var_p = 0x01;
        (bool success, bytes memory ret0) = address(stakingPool).Unresolved_9ebea88c(var_o, var_p); // call
        require(((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(sOHM).code.length) & (success)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(sOHM).code.length) & (success)), CustomError_5274afe7());
        var_c = var_c;
        if (!((!ret0.length) & (address(sOHM).code.length)) & (success)) {
        }
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        if (0x20 > ret0.length) {
        }
        require(!(storage_map_f[arg1 * 0x05] * (((block.number - (var_k)) * 0x2710) / (var_l)) / (storage_map_f[arg1 * 0x05]) == (((block.number - (var_k)) * 0x2710) / (var_l)) | (!storage_map_f[arg1 * 0x05])), CustomError_c55de20b());
    }
    
    /// @custom:selector    0x9cb9da41
    /// @custom:signature   Unresolved_9cb9da41(address arg0, uint256 arg1, bool arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9cb9da41(address arg0, uint256 arg1, bool arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg2 - (bytes1(arg2)));
        require(address(arg0) - msg.sender, CustomError_71498370());
        address var_a = address(arg0);
        require(!(arg3 < storage_map_e[var_a]), CustomError_c55de20b());
        var_a = address(arg0);
        require(!(arg3 < storage_map_e[var_a]), CustomError_c55de20b());
        var_a = address(arg0);
        require(!(arg3 < storage_map_e[var_a]), CustomError_c55de20b());
        var_a = keccak256(var_a);
        require(!(bytes1(storage_map_s[(arg3 * 0x05) + keccak256(var_a)])), CustomError_c55de20b());
    }
    
    /// @custom:selector    0x6e979c6a
    /// @custom:signature   percentVestedFor(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function percentVestedFor(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!(arg1 < storage_map_e[var_a]), CustomError_c55de20b());
        var_a = address(arg0);
        require(!(arg1 < storage_map_e[var_a]), CustomError_c55de20b());
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), CustomError_c55de20b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(var_j), CustomError_c55de20b());
        require((block.number - (var_k)) > block.number, CustomError_c55de20b());
        require(!(var_l), CustomError_c55de20b());
        require(!((!block.number - (var_k)) | (0x2710 == (((block.number - (var_k)) * 0x2710) / (block.number - (var_k))))), CustomError_c55de20b());
        require(!(var_l), CustomError_c55de20b());
        return ((block.number - (var_k)) * 0x2710) / (var_l);
        return 0;
    }
    
    /// @custom:selector    0x8ad59c70
    /// @custom:signature   bondInfo(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function bondInfo(address arg0, uint256 arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        return abi.encodePacked(storage_map_f[arg1 * 0x05], storage_map_g[(arg1 * 0x05) + keccak256(var_a)], storage_map_h[(arg1 * 0x05) + keccak256(var_a)], storage_map_i[(arg1 * 0x05) + keccak256(var_a)], (bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)])));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        store_l = (address(arg0)) | (uint96(store_l));
        emit OwnershipTransferred(address(store_l), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x419d58d8
    /// @custom:signature   getBondCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getBondCount(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x584b62a1
    /// @custom:signature   stakes(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function stakes(address arg0, uint256 arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_e[var_a]);
        require(!arg1 < storage_map_e[var_a]);
        var_a = keccak256(var_a);
        return abi.encodePacked(storage_map_f[arg1 * 0x05], storage_map_g[(arg1 * 0x05) + keccak256(var_a)], storage_map_h[(arg1 * 0x05) + keccak256(var_a)], storage_map_i[(arg1 * 0x05) + keccak256(var_a)], (bytes1(storage_map_j[(arg1 * 0x05) + keccak256(var_a)])));
    }
    
    /// @custom:selector    0xd46b3e96
    /// @custom:signature   Unresolved_d46b3e96(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d46b3e96(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_e[var_a] = (bytes1(arg1)) | (uint248(storage_map_e[var_a]));
        return ;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_l);
    }
    
    /// @custom:selector    0xfad3cc4b
    /// @custom:signature   Unresolved_fad3cc4b(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fad3cc4b(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg3 - (address(arg3)));
        address var_b = address(arg3);
        (bool success, bytes memory ret0) = address(base).Unresolved_f4b35538(var_b); // staticcall
        require(0);
        var_b = address(arg3);
        (bool success, bytes memory ret0) = address(base).Unresolved_3d9b4c6a(var_b); // staticcall
        require(!0, CustomError_cfaa360a());
        require(!(bytes1(store_q)), CustomError_cfaa360a());
        require(arg2 < bondPriceInUSD, CustomError_cfaa360a());
        require(!(!bondPriceInUSD | (0x989680 == ((bondPriceInUSD * 0x989680) / bondPriceInUSD))), CustomError_5274afe7());
        require(!(!arg1 | (0x64 == ((arg1 * 0x64) / arg1))), CustomError_5274afe7());
        require(!bondPriceInUSD, CustomError_5274afe7());
        var_c = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_d = msg.sender;
        (bool success, bytes memory ret0) = address(principle).Unresolved_23b872dd(var_d); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        uint256 var_h = 0;
        var_b = address(this);
        (bool success, bytes memory ret0) = address(principle).Unresolved_dd62ed3e(var_b); // staticcall
        require(0 > (0 + arg1), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(treasury);
        var_e = var_h + arg1;
        (bool success, bytes memory ret0) = address(principle).Unresolved_095ea7b3(var_d, var_e); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(treasury);
        var_e = 0;
        (bool success, bytes memory ret0) = address(principle).Unresolved_095ea7b3(var_d, var_e); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_c = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(treasury);
        var_e = var_h + arg1;
        (bool success, bytes memory ret0) = address(principle).Unresolved_095ea7b3(var_d, var_e); // call
        require(!(success & (var_c == 0x01)), CustomError_5274afe7());
        var_g = var_g;
        var_b = address(principle);
        (bool success, bytes memory ret0) = address(treasury).Unresolved_b5d67e50(var_b); // call
        require(((var_g + 0xa0) > 0xffffffffffffffff) | ((var_g + 0xa0) < var_g));
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_g = var_g + 0xa0;
        require(!storage_map_t[var_c] < 0x010000000000000000);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_t[var_c] = storage_map_t[var_c] + 0x01;
        require(!storage_map_t[var_c] < storage_map_t[var_c]);
        require(0);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_u[storage_map_t[var_c] * 0x05] = var_g.length;
        storage_map_v[(storage_map_t[var_c] * 0x05) + keccak256(var_c)] = var_p;
        storage_map_w[(storage_map_t[var_c] * 0x05) + keccak256(var_c)] = var_q;
        storage_map_x[(storage_map_t[var_c] * 0x05) + keccak256(var_c)] = var_r;
        storage_map_y[(storage_map_t[var_c] * 0x05) + keccak256(var_c)] = (bytes1(var_s)) | (uint248(storage_map_y[(storage_map_t[var_c] * 0x05) + keccak256(var_c)]));
        var_c = address(arg3);
        require(storage_map_t[var_c] > (storage_map_t[var_c] + 0x01));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(bytes1(!success));
        require(!((!ret0.length) & (address(principle).code.length) & (success)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(principle).code.length) & (success)), CustomError_5274afe7());
        var_g = var_g;
        if (!((!ret0.length) & (address(principle).code.length)) & (success)) {
        }
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(bytes1(!success));
        require(!((!ret0.length) & (address(principle).code.length) & (success)), CustomError_5274afe7());
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x87b00ae9
    /// @custom:signature   Unresolved_87b00ae9(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_87b00ae9(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        require(arg0 < 0x2710, CustomError_9012b446());
        store_o = arg0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_l)), CustomError_118cdaa7());
        store_l = uint96(store_l);
        emit OwnershipTransferred(address(store_l), 0);
    }
}