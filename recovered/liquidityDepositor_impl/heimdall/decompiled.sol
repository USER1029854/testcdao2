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
    mapping(bytes32 => bytes32) storage_map_w;
    uint256 treasuryd;
    bytes32 store_u;
    address public unresolved_aaaa02a6;
    bytes32 treasurya;
    address public sOHM;
    mapping(bytes32 => bytes32) storage_map_j;
    address public principle;
    address public treasury;
    mapping(bytes32 => bytes32) storage_map_k;
    address public stakingHelper;
    uint256 public lastDecay;
    mapping(bytes32 => bytes32) storage_map_i;
    uint256 public totalDebt;
    uint256 store_g;
    uint256 treasurye;
    address public stakingPool;
    uint256 treasuryf;
    uint256 public maxPayout;
    address public DAO;
    address public OHM;
    bytes32 treasuryc;
    bytes public terms;
    mapping(bytes32 => bytes32) storage_map_h;
    address public base;
    uint256 store_y;
    uint256 store_x;
    mapping(bytes32 => bytes32) storage_map_m;
    address public bondCalculator;
    bool public adjustment;
    mapping(bytes32 => bytes32) storage_map_l;
    uint256 store_o;
    
    event ControlVariableAdjustment(uint256, uint256, uint256, bool);
    event BondRedeemed(address, uint256, uint256);
    error ErrorNotInitialized();
    event Initialized(uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x7927ebf8
    /// @custom:signature   payoutFor(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function payoutFor(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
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
        require(!arg1 < storage_map_h[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        address var_k = storage_map_j[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_7965d56d(var_k); // staticcall
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
    }
    
    /// @custom:selector    0x6e5bf8e7
    /// @custom:signature   getNewPrice(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getNewPrice(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_2c446e82());
        require(store_o, CustomError_2c446e82());
        require(!bytes1(DAO >> 0xa0));
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        uint256 var_c = var_c + 0x40;
        var_a = var_a;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: division by zero");
        var_c = var_c + 0x40;
        var_a = var_a;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x9c889ffd
    /// @custom:signature   bondCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function bondCount(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_h[var_a];
    }
    
    /// @custom:selector    0x4458a14c
    /// @custom:signature   Unresolved_4458a14c(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4458a14c(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 - arg2);
        address var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        var_a = keccak256(var_a);
        require(!(bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)])), "SafeMath: subtraction overflow");
        var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), "SafeMath: subtraction overflow");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        require(!(var_j), "SafeMath: subtraction overflow");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        var_c = var_c + 0x40;
        var_a = var_a;
        require(!(!(var_m) > block.number), "SafeMath: subtraction overflow");
        require((block.number - (var_m)) > block.number, "SafeMath: multiplication overflow");
        require(!(var_r), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        require(!((!block.number - (var_m)) | (0x2710 == (((block.number - (var_m)) * 0x2710) / (block.number - (var_m))))), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((block.number - (var_m)) * 0x2710) / (block.number - (var_m)) - 0x2710, "SafeMath: multiplication overflow");
        require(0 < 0x2710);
        storage_map_m[(arg1 * 0x05) + keccak256(var_a)] = uint248(storage_map_m[(arg1 * 0x05) + keccak256(var_a)]);
        uint256 var_u = 0;
        emit BondRedeemed(address(arg0), storage_map_i[arg1 * 0x05], 0);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        require(storage_map_i[arg1 * 0x05]);
        require(!storage_map_i[arg1 * 0x05]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        address var_o = storage_map_j[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).balanceForGons(var_o); // staticcall
        require(storage_map_i[arg1 * 0x05] > 0, CustomError_ed0b467f());
        var_o = address(this);
        var_p = address(stakingPool);
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_dd62ed3e(var_o, var_p); // staticcall
        require(0 > (0 + (storage_map_i[arg1 * 0x05])), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        address var_d = address(stakingPool);
        address var_v = var_u + (storage_map_i[arg1 * 0x05]);
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_v); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(stakingPool);
        var_v = 0;
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_v); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_d = address(stakingPool);
        var_v = var_u + (storage_map_i[arg1 * 0x05]);
        (bool success, bytes memory ret0) = address(sOHM).approve(var_d, var_v); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(!address(stakingPool).code.length);
        var_o = storage_map_i[arg1 * 0x05];
        var_p = 0x01;
        (bool success, bytes memory ret0) = address(stakingPool).Unresolved_9ebea88c(var_o, var_p); // call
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
        require(!(storage_map_i[arg1 * 0x05]), "SafeMath: multiplication overflow");
        require(!(((storage_map_i[arg1 * 0x05] * 0) / (storage_map_i[arg1 * 0x05]) == 0) | (!storage_map_i[arg1 * 0x05])), "SafeMath: multiplication overflow");
        require(!(storage_map_i[arg1 * 0x05]), "SafeMath: multiplication overflow");
        require((storage_map_i[arg1 * 0x05] * 0) / (storage_map_i[arg1 * 0x05]) - 0, "SafeMath: multiplication overflow");
    }
    
    /// @custom:selector    0x844b5c7c
    /// @custom:signature   bondPriceInUSD() public payable
    function bondPriceInUSD() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!bytes1(DAO >> 0xa0));
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xe392a262
    /// @custom:signature   debtDecay() public view
    function debtDecay() public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "SafeMath: subtraction overflow");
        uint256 var_a = var_a + 0x40;
        var_b = var_b;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "SafeMath: division by zero");
        var_a = var_a + 0x40;
        var_b = var_b;
        require(!store_g, "SafeMath: division by zero");
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        store_u = uint96(store_u);
        emit OwnershipTransferred(address(store_u), 0);
    }
    
    /// @custom:selector    0x759076e5
    /// @custom:signature   currentDebt() public view
    function currentDebt() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "SafeMath: subtraction overflow");
        uint256 var_a = var_a + 0x40;
        var_b = var_b;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "SafeMath: division by zero");
        var_a = var_a + 0x40;
        var_b = var_b;
        require(!store_g, "SafeMath: division by zero");
    }
    
    /// @custom:selector    0x13e7c9d8
    /// @custom:signature   operators(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operators(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_h[var_a]));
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
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), "SafeMath: subtraction overflow");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        require(!(var_j), "SafeMath: subtraction overflow");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        var_c = var_c + 0x40;
        var_a = var_a;
        require(!(!(var_m) > block.number), "SafeMath: subtraction overflow");
        require((block.number - (var_m)) > block.number, "SafeMath: multiplication overflow");
        require(!(var_r), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        require(!((!block.number - (var_m)) | (0x2710 == (((block.number - (var_m)) * 0x2710) / (block.number - (var_m))))), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        require(((block.number - (var_m)) * 0x2710) / (block.number - (var_m)) - 0x2710, "SafeMath: multiplication overflow");
    }
    
    /// @custom:selector    0x615dbebb
    /// @custom:signature   setContract(address arg0, address arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function setContract(address arg0, address arg1, address arg2, address arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        unresolved_aaaa02a6 = (address(arg1)) | (uint96(unresolved_aaaa02a6));
        stakingPool = (address(arg0)) | (uint96(stakingPool));
        bondCalculator = (address(arg3)) | (uint96(bondCalculator));
        DAO = (bytes1((address(arg3)) << 0xa0)) | (address(arg2) | (uint88(DAO)));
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
        require(!arg1 < storage_map_h[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        require(!bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)]));
        var_a = address(arg0);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        address var_d = storage_map_j[(arg1 * 0x05) + keccak256(var_a)];
        (bool success, bytes memory ret0) = address(sOHM).Unresolved_7965d56d(var_d); // staticcall
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
    }
    
    /// @custom:selector    0x8dbdbe6d
    /// @custom:signature   Unresolved_8dbdbe6d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8dbdbe6d(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg2 - (address(arg2)));
        address var_b = address(arg2);
        (bool success, bytes memory ret0) = address(base).Unresolved_f4b35538(var_b); // staticcall
        require(0);
        var_b = address(arg2);
        (bool success, bytes memory ret0) = address(base).Unresolved_3d9b4c6a(var_b); // staticcall
        require(!0, "SafeMath: subtraction overflow");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        uint256 var_c = var_c + 0x40;
        var_d = var_d;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: division by zero");
        var_c = var_c + 0x40;
        var_d = var_d;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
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
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        var_a = address(arg0);
        require(!(arg1 < storage_map_h[var_a]), "SafeMath: subtraction overflow");
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), "SafeMath: subtraction overflow");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xa0;
        require(!(var_j), "SafeMath: subtraction overflow");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        var_c = var_c + 0x40;
        var_a = var_a;
        require(!(!(var_m) > block.number), "SafeMath: subtraction overflow");
        require((block.number - (var_m)) > block.number, "SafeMath: multiplication overflow");
        require(!(var_r), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        require(!((!block.number - (var_m)) | (0x2710 == (((block.number - (var_m)) * 0x2710) / (block.number - (var_m))))), "SafeMath: multiplication overflow");
        require(!(block.number - (var_m)), "SafeMath: multiplication overflow");
        require(((block.number - (var_m)) * 0x2710) / (block.number - (var_m)) - 0x2710, "SafeMath: multiplication overflow");
        return 0;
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
        require(address(arg0) - msg.sender, CustomError_311838b6());
        address var_a = address(arg0);
        require(!(arg3 < storage_map_h[var_a]), CustomError_f8f247ca());
        var_a = address(arg0);
        require(!(arg3 < storage_map_h[var_a]), CustomError_f8f247ca());
        var_a = address(arg0);
        require(!(arg3 < storage_map_h[var_a]), CustomError_f8f247ca());
        var_a = keccak256(var_a);
        require(!(bytes1(storage_map_w[(arg3 * 0x05) + keccak256(var_a)])), CustomError_f8f247ca());
    }
    
    /// @custom:selector    0xe2cdbeae
    /// @custom:signature   getNewBCV(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getNewBCV(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_2c446e82());
        require(store_o, CustomError_2c446e82());
        require(!bytes1(DAO >> 0xa0));
        require(!arg0);
        require(arg0 | (0x64 == ((arg0 * 0x64) / arg0)));
        require(!arg0);
        require(((arg0 * 0x64) / arg0) - 0x64);
        address var_d = address(principle);
        (bool success, bytes memory ret0) = address(bondCalculator).Unresolved_32da80a3(var_d); // staticcall
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), "SafeMath: division by zero");
        uint256 var_e = var_e + 0x40;
        var_a = var_a;
        require(!0, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        var_d = address(principle);
        (bool success, bytes memory ret0) = address(bondCalculator).markdown(var_d); // staticcall
        require(!arg0);
        require(arg0 | (0x3b9aca00 == ((arg0 * 0x3b9aca00) / arg0)));
        (bool success, bytes memory ret0) = address(principle).decimals(); // staticcall
        if (0 > 0x4d) {
            require(0 > 0x4d);
        }
    }
    
    /// @custom:selector    0x1e321a0f
    /// @custom:signature   Unresolved_1e321a0f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1e321a0f(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg0 < 0x04);
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        require(arg0, CustomError_f7fbb643());
        require(arg0 - 0x01, CustomError_f7fbb643());
        require(arg1 > 0x1388, CustomError_f7fbb643());
        maxPayout = arg1;
        require(arg0 - 0x02, CustomError_2e369879());
        require(arg1 > 0x2710, CustomError_2e369879());
        store_x = arg1;
        require(0x03 == arg0, CustomError_dea04e10());
        store_y = arg1;
        require(arg1 < 0x2710, CustomError_dea04e10());
        store_g = arg1;
    }
    
    /// @custom:selector    0x71535008
    /// @custom:signature   initializeBondTerms(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function initializeBondTerms(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0, CustomError_118cdaa7());
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        require(!(bytes1(OHM)), CustomError_e2fe8042());
        require(terms, CustomError_e2fe8042());
        require(((var_c + 0xe0) > 0xffffffffffffffff) | ((var_c + 0xe0) < var_c), CustomError_14afe083());
        terms = arg0;
        store_g = arg1;
        store_o = arg2;
        maxPayout = arg3;
        store_x = arg4;
        store_y = arg5;
        treasurya = 0;
        totalDebt = arg6;
        lastDecay = block.number;
        return ;
    }
    
    /// @custom:selector    0x1a3d0068
    /// @custom:signature   Unresolved_1a3d0068(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1a3d0068(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - arg0);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_h[var_a])), CustomError_76be7d57());
        require(!terms, CustomError_76be7d57());
        require(!(!terms | (0x2710 == ((terms * 0x2710) / terms))), CustomError_76be7d57());
        require(!terms, CustomError_76be7d57());
        require(((terms * 0x2710) / terms) - 0x2710, CustomError_76be7d57());
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), CustomError_76be7d57());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + 0x40;
        require(arg1 > ((terms * 0x2710) / 0x03e8), CustomError_76be7d57());
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d), "SafeMath: addition overflow");
        var_d = var_d + 0xa0;
        treasuryb = (bytes1(arg0)) | (uint248(treasuryb));
        treasuryc = arg1;
        treasuryd = arg2;
        treasurye = arg3;
        treasuryf = block.number;
        require(treasuryf > (treasuryf + treasurye), "SafeMath: addition overflow");
        require((treasuryf + treasurye) < treasuryf, "SafeMath: addition overflow");
        require(treasuryc, "SafeMath: addition overflow");
        require(!(block.number < (treasuryf + treasurye)), "SafeMath: addition overflow");
        require(0 == (bytes1(treasuryb)), "SafeMath: addition overflow");
        require(terms > (terms + treasuryc), "SafeMath: addition overflow");
        require((terms + treasuryc) < terms, "SafeMath: addition overflow");
        terms = terms + treasuryc;
        require(!((terms + treasuryc) < treasuryd), "SafeMath: subtraction overflow");
        treasuryf = block.number;
        emit ControlVariableAdjustment(terms, terms, treasuryc, (bytes1(treasuryb)));
        treasuryc = 0;
        terms = treasuryd;
        treasuryf = block.number;
        emit ControlVariableAdjustment(terms, terms, treasuryc, (bytes1(treasuryb)));
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), "SafeMath: subtraction overflow");
        var_d = var_d + 0x40;
        var_a = var_a;
        require(!(!treasuryc > terms), "SafeMath: subtraction overflow");
        require((terms - treasuryc) > terms, "SafeMath: multiplication overflow");
        terms = terms - treasuryc;
        require(!((terms - treasuryc) > treasuryd), "SafeMath: multiplication overflow");
        treasuryf = block.number;
        emit ControlVariableAdjustment(terms, terms, treasuryc, (bytes1(treasuryb)));
        treasuryc = 0;
        terms = treasuryd;
        treasuryf = block.number;
        emit ControlVariableAdjustment(terms, terms, treasuryc, (bytes1(treasuryb)));
        require(treasuryc, "SafeMath: multiplication overflow");
    }
    
    /// @custom:selector    0xcea55f57
    /// @custom:signature   debtRatio() public payable
    function debtRatio() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xd7ccfb0b
    /// @custom:signature   bondPrice() public payable
    function bondPrice() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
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
        require(!arg1 < storage_map_h[var_a]);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        return abi.encodePacked(storage_map_i[arg1 * 0x05], storage_map_j[(arg1 * 0x05) + keccak256(var_a)], storage_map_k[(arg1 * 0x05) + keccak256(var_a)], storage_map_l[(arg1 * 0x05) + keccak256(var_a)], (bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)])));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        store_u = (address(arg0)) | (uint96(store_u));
        emit OwnershipTransferred(address(store_u), address(arg0));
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
        return storage_map_h[var_a];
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
        require(!arg1 < storage_map_h[var_a]);
        require(!arg1 < storage_map_h[var_a]);
        var_a = keccak256(var_a);
        return abi.encodePacked(storage_map_i[arg1 * 0x05], storage_map_j[(arg1 * 0x05) + keccak256(var_a)], storage_map_k[(arg1 * 0x05) + keccak256(var_a)], storage_map_l[(arg1 * 0x05) + keccak256(var_a)], (bytes1(storage_map_m[(arg1 * 0x05) + keccak256(var_a)])));
    }
    
    /// @custom:selector    0xb50fafb7
    /// @custom:signature   Unresolved_b50fafb7(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b50fafb7(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        store_o = arg0;
        return ;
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
        require(msg.sender - (address(store_u)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_h[var_a] = (bytes1(arg1)) | (uint248(storage_map_h[var_a]));
        return ;
    }
    
    /// @custom:selector    0x1459457a
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, address arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1, address arg2, address arg3, address arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require(!(uint64(store_u)), CustomError_1e4fbdf7());
        require(0x01 == (uint64(store_u)), CustomError_1e4fbdf7());
        require(!(!uint64(store_u)), CustomError_1e4fbdf7());
        require(address(this).code.length, CustomError_1e4fbdf7());
        store_u = (uint192(store_u)) | 0x01;
        require(!(bytes1(store_u >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_u >> 0x40)), CustomError_1e4fbdf7());
        require(!(bytes1(store_u >> 0x40)), CustomError_1e4fbdf7());
        require(!(address(msg.sender)), CustomError_1e4fbdf7());
        store_u = (address(msg.sender)) | (uint96(store_u));
        emit OwnershipTransferred(address(store_u), address(msg.sender));
        base = (uint96(base)) | (address(arg0));
        sOHM = (uint96(sOHM)) | (address(arg2));
        principle = (uint96(principle)) | (address(arg3));
        treasury = (uint96(treasury)) | (address(arg4));
        OHM = (uint88(OHM) | (address(arg1 << 0x08))) | 0x01;
        require(!(bytes1(store_u >> 0x40)), CustomError_1e4fbdf7());
        store_u = uint248(store_u);
        emit Initialized(0x01);
        store_u = 0x010000000000000001 | (uint184(store_u));
        require(!(bytes1(store_u >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_u >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_u)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x4b21aaae
    /// @custom:signature   Unresolved_4b21aaae() public payable
    function Unresolved_4b21aaae() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xfad3cc4b
    /// @custom:signature   Unresolved_fad3cc4b(uint256 arg0, address arg1) public payable
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fad3cc4b(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg3 - (address(arg3)));
        address var_b = address(arg3);
        (bool success, bytes memory ret0) = address(base).Unresolved_f4b35538(var_b); // staticcall
        require(0);
        var_b = address(arg3);
        (bool success, bytes memory ret0) = address(base).Unresolved_3d9b4c6a(var_b); // staticcall
        require(!0, "SafeMath: subtraction overflow");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: subtraction overflow");
        uint256 var_c = var_c + 0x40;
        var_d = var_d;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "SafeMath: division by zero");
        var_c = var_c + 0x40;
        var_d = var_d;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_u);
    }
    
    /// @custom:selector    0x904b3ece
    /// @custom:signature   standardizedDebtRatio() public payable
    function standardizedDebtRatio() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!bytes1(DAO >> 0xa0));
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: subtraction overflow");
        uint256 var_b = var_b + 0x40;
        var_c = var_c;
        require(!(!lastDecay > block.number), "SafeMath: subtraction overflow");
        require((block.number - lastDecay) > block.number, "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(!(((totalDebt * (block.number - lastDecay)) / totalDebt) == (block.number - lastDecay) | !totalDebt), "SafeMath: division by zero");
        require(!totalDebt, "SafeMath: division by zero");
        require(((totalDebt * (block.number - lastDecay)) / totalDebt) - (block.number - lastDecay), "SafeMath: division by zero");
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), "SafeMath: division by zero");
        var_b = var_b + 0x40;
        var_c = var_c;
        require(!store_g, "SafeMath: division by zero");
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(OHM >> 0x08).totalSupply(); // staticcall
        if (0x20 > ret0.length) {
        }
    }
}